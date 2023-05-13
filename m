From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gcc: fix cross build with different gcc version
Date: Sat, 13 May 2023 13:43:32 +0000
Message-ID: <231668.patch.41cbe48a4f2c@nixpkgs.nixlore.dev>
In-Reply-To: <231668@nixpkgs.nixlore.dev>
References: <231668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231668/commits/41cbe48a4f2cb8dee0a1746ac16421e959d9b0c4
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the change we pass --disable-bootstrap` and try to build runtime
libraries like `libgomp` or `libgcc` by non-local compiler for cases.

This causes build failures when host compiler does not support target's
required features added in target's gcc version. An example is:

  --host=x86_64 --{build,target}=aarch64:

    gcc-aarch64-unknown-linux-gnu> ../../../gcc-13.1.0/libgcc/soft-fp/brain.h:62:1: error: unable to emulate 'BF'
    gcc-aarch64-unknown-linux-gnu>    62 | typedef float BFtype __attribute__ ((mode (BF)));

The change flips back to more conservative setup: do not disable
bootstrap if it's not a native build. If we want to skip the bootstrap
here we will need to add precise compiler version checks in respective
toolchains.

This fixes an example build of aarch64-gcc-13 with x86_64-gcc-12.
---
 .../compilers/gcc/common/configure-flags.nix           | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/gcc/common/configure-flags.nix b/pkgs/development/compilers/gcc/common/configure-flags.nix
index aa8ecc62e55a..d9e78acb790b 100644
--- a/pkgs/development/compilers/gcc/common/configure-flags.nix
+++ b/pkgs/development/compilers/gcc/common/configure-flags.nix
@@ -24,7 +24,7 @@
 , langObjC
 , langObjCpp
 , langJit
-, disableBootstrap ? stdenv.targetPlatform != stdenv.hostPlatform
+, disableBootstrap ? true
 }:
 
 assert !enablePlugin -> disableGdbPlugin;
@@ -45,7 +45,13 @@ let
     buildPlatform hostPlatform targetPlatform;
 
   # See https://github.com/NixOS/nixpkgs/pull/209870#issuecomment-1500550903
-  disableBootstrap' = disableBootstrap && !langFortran && !langGo;
+  disableBootstrap' = disableBootstrap
+     # Local libraries always have to be built with inplace gcc.
+     # Otherwise we risk using wrong gcc version that does not support
+     # required features.
+     && (stdenv.buildPlatform == stdenv.hostPlatform && stdenv.hostPlatform == stdenv.targetPlatform)
+     && !langFortran
+     && !langGo;
 
   crossMingw = targetPlatform != hostPlatform && targetPlatform.libc == "msvcrt";
   crossDarwin = targetPlatform != hostPlatform && targetPlatform.libc == "libSystem";
