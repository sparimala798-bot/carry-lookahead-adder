//====================================================
// 4-bit Carry Look-Ahead Adder
//====================================================
// Inputs  : A[3:0], B[3:0], Cin
// Outputs : Sum[3:0], Cout
//====================================================

module carry_lookahead_adder_4bit (
    input  [3:0] A,
    input  [3:0] B,
    input        Cin,
    output [3:0] Sum,
    output       Cout
);

wire [3:0] P;       // Propagate
wire [3:0] G;       // Generate
wire [4:0] C;       // Carry

// Propagate and Generate
assign P = A ^ B;
assign G = A & B;

// Initial carry
assign C[0] = Cin;

// Carry Look-Ahead Equations
assign C[1] = G[0] |
              (P[0] & C[0]);

assign C[2] = G[1] |
              (P[1] & G[0]) |
              (P[1] & P[0] & C[0]);

assign C[3] = G[2] |
              (P[2] & G[1]) |
              (P[2] & P[1] & G[0]) |
              (P[2] & P[1] & P[0] & C[0]);

assign C[4] = G[3] |
              (P[3] & G[2]) |
              (P[3] & P[2] & G[1]) |
              (P[3] & P[2] & P[1] & G[0]) |
              (P[3] & P[2] & P[1] & P[0] & C[0]);

// Sum
assign Sum[0] = P[0] ^ C[0];
assign Sum[1] = P[1] ^ C[1];
assign Sum[2] = P[2] ^ C[2];
assign Sum[3] = P[3] ^ C[3];

// Final Carry
assign Cout = C[4];

endmodule