From: "Pavel Sobolev" <paveloom@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] codon: don't use the `lld` linker anymore
Date: Wed, 05 Jul 2023 17:34:18 +0000
Message-ID: <241723.patch.8f32d7e84bf4@nixpkgs.nixlore.dev>
In-Reply-To: <241723@nixpkgs.nixlore.dev>
References: <241723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241723/commits/8f32d7e84bf4b9e5a0bfdade4099830c4e6885d2
X-GitHub-Login: paveloom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/codon/default.nix | 12 ++++--------
 pkgs/top-level/all-packages.nix              |  2 +-
 2 files changed, 5 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/compilers/codon/default.nix b/pkgs/development/compilers/codon/default.nix
index 70cd16327299..a7d8c25308cd 100644
--- a/pkgs/development/compilers/codon/default.nix
+++ b/pkgs/development/compilers/codon/default.nix
@@ -1,14 +1,14 @@
-{ cacert
+{ lib
+, stdenv
+
+, cacert
 , cmake
 , fetchFromGitHub
 , git
-, lib
-, lld
 , ninja
 , nix-update-script
 , perl
 , python3
-, stdenv
 }:
 
 let
@@ -37,7 +37,6 @@ let
     nativeBuildInputs = [
       cmake
       git
-      lld
       ninja
       python3
     ];
@@ -48,7 +47,6 @@ let
       "-DLLVM_ENABLE_ZLIB=OFF"
       "-DLLVM_INCLUDE_TESTS=OFF"
       "-DLLVM_TARGETS_TO_BUILD=all"
-      "-DLLVM_USE_LINKER=lld"
       "-S ../llvm"
     ];
   };
@@ -108,7 +106,6 @@ stdenv.mkDerivation {
   nativeBuildInputs = [
     cmake
     git
-    lld
     ninja
     perl
     python3
@@ -122,7 +119,6 @@ stdenv.mkDerivation {
   cmakeFlags = [
     "-DCPM_SOURCE_CACHE=${depsDir}"
     "-DLLVM_DIR=${codon-llvm}/lib/cmake/llvm"
-    "-DLLVM_USE_LINKER=lld"
   ];
 
   postInstall = lib.optionalString stdenv.isDarwin ''
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c6b724ee1e4d..99597c7a0773 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15330,7 +15330,7 @@ with pkgs;
   ciao = callPackage ../development/compilers/ciao { };
 
   codon = callPackage ../development/compilers/codon {
-    inherit (llvmPackages_14) lld stdenv;
+    inherit (llvmPackages_14) stdenv;
   };
 
   colm = callPackage ../development/compilers/colm { };
