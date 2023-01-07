From: "Et7f3" <cadeaudeelie@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] llvmPackages_15.compiler-rt: fix asan need crypt_r
Date: Sat, 07 Jan 2023 18:42:54 +0000
Message-ID: <209536.patch.1ac2bcb9f9e8@nixpkgs.nixlore.dev>
In-Reply-To: <209536@nixpkgs.nixlore.dev>
References: <209536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209536/commits/1ac2bcb9f9e8187341ac9e598f78b86f02d02bfa
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/llvm/15/compiler-rt/default.nix | 3 ++-
 pkgs/development/compilers/llvm/15/default.nix             | 3 ++-
 2 files changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/llvm/15/compiler-rt/default.nix b/pkgs/development/compilers/llvm/15/compiler-rt/default.nix
index 6dd8c3e7250a..bd4b7ca00110 100644
--- a/pkgs/development/compilers/llvm/15/compiler-rt/default.nix
+++ b/pkgs/development/compilers/llvm/15/compiler-rt/default.nix
@@ -2,6 +2,7 @@
 , monorepoSrc, runCommand
 , cmake, python3, xcbuild, libllvm, libcxxabi
 , doFakeLibgcc ? stdenv.hostPlatform.isFreeBSD
+, libxcrypt
 }:
 
 let
@@ -29,7 +30,7 @@ stdenv.mkDerivation {
 
   nativeBuildInputs = [ cmake python3 libllvm.dev ]
     ++ lib.optional stdenv.isDarwin xcbuild.xcrun;
-  buildInputs = lib.optional stdenv.hostPlatform.isDarwin libcxxabi;
+  buildInputs = lib.optional stdenv.hostPlatform.isDarwin libcxxabi ++ lib.optional stdenv.hostPlatform.isLinux libxcrypt;
 
   NIX_CFLAGS_COMPILE = [
     "-DSCUDO_DEFAULT_OPTIONS=DeleteSizeMismatch=0:DeallocationTypeMismatch=0"
diff --git a/pkgs/development/compilers/llvm/15/default.nix b/pkgs/development/compilers/llvm/15/default.nix
index e425776c0de9..46e3397facee 100644
--- a/pkgs/development/compilers/llvm/15/default.nix
+++ b/pkgs/development/compilers/llvm/15/default.nix
@@ -15,6 +15,7 @@
     then null
     else pkgs.bintools
 , darwin
+, libxcrypt
 }:
 
 let
@@ -231,7 +232,7 @@ let
     };
 
     compiler-rt-no-libc = callPackage ./compiler-rt {
-      inherit llvm_meta;
+      inherit llvm_meta libxcrypt;
       stdenv = if stdenv.hostPlatform.useLLVM or false
                then overrideCC stdenv buildLlvmTools.clangNoCompilerRt
                else stdenv;
