From: "Sven Tennie" <sven.tennie@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] all-packages.nix: Use GCC 8 as default for MIPS targets
Date: Fri, 20 Nov 2020 13:36:35 +0000
Message-ID: <104382.patch.2828bdc3ab59@nixpkgs.nixlore.dev>
In-Reply-To: <104382@nixpkgs.nixlore.dev>
References: <104382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104382/commits/2828bdc3ab593f6b535ae6be74fdaad450d0deb5
X-GitHub-Login: supersven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GCC 9 of nixpkgs doesn't build as MIPS cross-compiler.
Partially reverts 8f729c0070ec3f78edadeaebcbd110257fe4577e .
---
 pkgs/top-level/all-packages.nix | 18 +++++++++++++-----
 1 file changed, 13 insertions(+), 5 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d79f1945c01c..17c5f742c41d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8861,11 +8861,19 @@ in
   gerbil-support = callPackage ../development/compilers/gerbil/gerbil-support.nix { };
   gerbilPackages-unstable = gerbil-support.gerbilPackages-unstable; # NB: don't recurseIntoAttrs for (unstable!) libraries
 
-  gccFun = callPackage (if (with stdenv.targetPlatform; isVc4 || libc == "relibc")
-    then ../development/compilers/gcc/6
-    else ../development/compilers/gcc/9);
-  gcc = if (with stdenv.targetPlatform; isVc4 || libc == "relibc")
-    then gcc6 else gcc9;
+  gccFun = callPackage (if (with stdenv.targetPlatform; isVc4 || libc == "relibc") then
+      ../development/compilers/gcc/6
+    else if (with stdenv.targetPlatform; isMips) then
+      ../development/compilers/gcc/8
+    else
+      ../development/compilers/gcc/9);
+
+  gcc = if (with stdenv.targetPlatform; isVc4 || libc == "relibc") then
+          gcc6
+        else if (with stdenv.targetPlatform; isMips) then
+          gcc8
+        else
+          gcc9;
 
   gcc-unwrapped = gcc.cc;
 
