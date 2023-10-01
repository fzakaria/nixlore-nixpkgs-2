From: "Madoura" <madouura@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/30] rocmPackages.llvm.flang: mark broken due to error
Date: Sun, 01 Oct 2023 04:12:16 +0000
Message-ID: <258328.patch.6da31e558ad4@nixpkgs.nixlore.dev>
In-Reply-To: <258328@nixpkgs.nixlore.dev>
References: <258328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258328/commits/6da31e558ad4d02fa6412f3312e67d13a4003594
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/rocm-modules/5/llvm/stage-3/flang.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/rocm-modules/5/llvm/stage-3/flang.nix b/pkgs/development/rocm-modules/5/llvm/stage-3/flang.nix
index f5b4649e3f4b..421663dcb1b7 100644
--- a/pkgs/development/rocm-modules/5/llvm/stage-3/flang.nix
+++ b/pkgs/development/rocm-modules/5/llvm/stage-3/flang.nix
@@ -25,4 +25,7 @@ callPackage ../base.nix rec {
     "-DCLANG_TABLEGEN_EXE=${clang-unwrapped}/bin/clang-tblgen"
     "-DFLANG_INCLUDE_TESTS=OFF" # `The dependency target "Bye" of target ...`
   ];
+
+  # `flang/lib/Semantics/check-omp-structure.cpp:1905:1: error: no member named 'v' in 'Fortran::parser::OmpClause::OmpxDynCgroupMem'`
+  isBroken = true;
 }
