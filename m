From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] llvmPackages_{15,16,git}.clang.cc: Fix `canExecute == true` cross
Date: Mon, 21 Aug 2023 20:33:13 +0000
Message-ID: <250612.patch.45ee21ca30a7@nixpkgs.nixlore.dev>
In-Reply-To: <250612@nixpkgs.nixlore.dev>
References: <250612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250612/commits/45ee21ca30a76d2c703b30d030a3aa4c9ced4023
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes `pkgsCross.musl64.llvmPackages_16.clang.cc`.

buildLlvmTools shouldn't be needed at all when build canExecute host,
but i'll need more work to fix.

`build/build.ninja`

has lines like

```
build include/clang/AST/TypeNodes.inc | ${cmake_ninja_workdir}include/clang/AST/TypeNodes.inc: CUSTOM_COMMAND bin/clang-tblgen bin/clang-tblgen /build/clang-src-16.0.6/clang/include/clang/Basic/TypeNodes.td || bin/clang-tblgen lib/Support/obj.clangSupport
  COMMAND = cd /build/clang-src-16.0.6/clang/build && clang-tblgen -gen-clang-type-nodes ...
```

`&& clang-tblgen` should be `&& bin/clang-tblgen`

Maybe `"-DCLANG_TABLEGEN=bin/clang-tblgen"` would work

Reported here:

  https://github.com/NixOS/nixpkgs/pull/226551#discussion_r1300386564

Co-authored-by: Artturin <Artturin@artturin.com>
---
 pkgs/development/compilers/llvm/15/clang/default.nix  | 3 ++-
 pkgs/development/compilers/llvm/16/clang/default.nix  | 3 ++-
 pkgs/development/compilers/llvm/git/clang/default.nix | 3 ++-
 3 files changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/llvm/15/clang/default.nix b/pkgs/development/compilers/llvm/15/clang/default.nix
index 894db1a4975f6..2ccacb43ddd9d 100644
--- a/pkgs/development/compilers/llvm/15/clang/default.nix
+++ b/pkgs/development/compilers/llvm/15/clang/default.nix
@@ -36,7 +36,8 @@ let
       "-DSPHINX_OUTPUT_MAN=ON"
       "-DSPHINX_OUTPUT_HTML=OFF"
       "-DSPHINX_WARNINGS_AS_ERRORS=OFF"
-    ] ++ lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
+      # Should use canExecute but `pkgsCross.musl64.llvmPackages_XX.clang.cc` fails with `/bin/sh: clang-tblgen: not found`
+    ] ++ lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) [
       "-DLLVM_TABLEGEN_EXE=${buildLlvmTools.llvm}/bin/llvm-tblgen"
       "-DCLANG_TABLEGEN=${buildLlvmTools.libclang.dev}/bin/clang-tblgen"
       # Added in LLVM15:
diff --git a/pkgs/development/compilers/llvm/16/clang/default.nix b/pkgs/development/compilers/llvm/16/clang/default.nix
index 2a2656df5fe1c..5f32ef5e5aa00 100644
--- a/pkgs/development/compilers/llvm/16/clang/default.nix
+++ b/pkgs/development/compilers/llvm/16/clang/default.nix
@@ -36,7 +36,8 @@ let
       "-DSPHINX_OUTPUT_MAN=ON"
       "-DSPHINX_OUTPUT_HTML=OFF"
       "-DSPHINX_WARNINGS_AS_ERRORS=OFF"
-    ] ++ lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
+      # Should use canExecute but `pkgsCross.musl64.llvmPackages_XX.clang.cc` fails with `/bin/sh: clang-tblgen: not found`
+    ] ++ lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) [
       "-DLLVM_TABLEGEN_EXE=${buildLlvmTools.llvm}/bin/llvm-tblgen"
       "-DCLANG_TABLEGEN=${buildLlvmTools.libclang.dev}/bin/clang-tblgen"
       # Added in LLVM15:
diff --git a/pkgs/development/compilers/llvm/git/clang/default.nix b/pkgs/development/compilers/llvm/git/clang/default.nix
index 733f5462d320c..09f4840c69ca0 100644
--- a/pkgs/development/compilers/llvm/git/clang/default.nix
+++ b/pkgs/development/compilers/llvm/git/clang/default.nix
@@ -36,7 +36,8 @@ let
       "-DSPHINX_OUTPUT_MAN=ON"
       "-DSPHINX_OUTPUT_HTML=OFF"
       "-DSPHINX_WARNINGS_AS_ERRORS=OFF"
-    ] ++ lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
+      # Should use canExecute but `pkgsCross.musl64.llvmPackages_git.clang.cc` fails with `/bin/sh: clang-tblgen: not found`
+    ] ++ lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) [
       "-DLLVM_TABLEGEN_EXE=${buildLlvmTools.llvm}/bin/llvm-tblgen"
       "-DCLANG_TABLEGEN=${buildLlvmTools.libclang.dev}/bin/clang-tblgen"
       # Added in LLVM15:
