From: "Leon Schuermann" <leon@is.currently.online>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib/systems: make riscv{32,64}-embedded soft-float by default
Date: Sat, 18 Jun 2022 12:15:06 +0000
Message-ID: <178140.patch.7d8aaf0d40a6@nixpkgs.nixlore.dev>
In-Reply-To: <178140@nixpkgs.nixlore.dev>
References: <178140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178140/commits/7d8aaf0d40a6aa677a5400782d12588bc20117e7
X-GitHub-Login: lschuermann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By default, the target configuration `riscv{32,64}-none-elf` builds a
GCC with a hard-float `libgcc.a`. Many RISC-V embedded implementations
do not feature hard-float support, so using the compiler shipped
through pkgCross.riscv{32,64}-embedded.buildPackages.gcc will not work
for them. Building a new target with the proper options requires two
compilations of GCC, due to the way Nix builds the compiler (target
GCC -> libc with target GCC -> target GCC with built libc), which is
not exactly a cheap operation.

Instead, it appears to make more sense to follow the approach of
other architectures (e.g. arm-embedded) and default to soft-float,
and eventually provide an explicit hard-float target.

What makes this issue worse with RISC-V is that a given compiler
theoretically supports multiple different target architectures
specified through the `-march` flag. The compiler with hard-float
intrinsics will happily compile a soft-float target, and is able to
link long as no hard-float objects (e.g. intrinsics) are
included. However, changing from a target with multiplication
support (`rv32imc`) to one without (`rv32i`) now requires linking
against `muldi3.o` and `div.o` of `libgcc.a`, which are hard-float
modules, despite this change not introducing any floating point
instructions.

I'm currently facing this issue within
https://github.com/tock/libtock-c. I would prefer to avoid having
users build GCC twice before they can produce binaries.

Alternatively we could look into shipping a multilib-GCC by default
for this target, which would then support soft-/hard-float and
intrinsics optimized for multiple different `-march` (e.g. `rv32i`,
`rv32imc`, `rv32imac`, ...).

Signed-off-by: Leon Schuermann <leon@is.currently.online>
---
 lib/systems/examples.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
index b26407117c85..2b1c75f2269f 100644
--- a/lib/systems/examples.nix
+++ b/lib/systems/examples.nix
@@ -131,11 +131,25 @@ rec {
   riscv64-embedded = {
     config = "riscv64-none-elf";
     libc = "newlib";
+    # Compile a soft-float libgcc.a (intrinsics). This does not
+    # restrict the buildPackages.gcc to rv32i targets, but defines the
+    # default target arch and ABI.
+    gcc = {
+      arch = "rv32i";
+      abi = "ilp32";
+    };
   };
 
   riscv32-embedded = {
     config = "riscv32-none-elf";
     libc = "newlib";
+    # Compile a soft-float libgcc.a (intrinsics). This does not
+    # restrict the buildPackages.gcc to rv32i targets, but defines the
+    # default target arch and ABI.
+    gcc = {
+      arch = "rv32i";
+      abi = "ilp32";
+    };
   };
 
   mmix = {
