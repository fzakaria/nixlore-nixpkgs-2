From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gccFun: use gcc9 for aarch64
Date: Thu, 15 Apr 2021 02:06:43 +0000
Message-ID: <119505.patch.bcdaf43b38ed@nixpkgs.nixlore.dev>
In-Reply-To: <119505@nixpkgs.nixlore.dev>
References: <119505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119505/commits/bcdaf43b38edd9c21afb11357d3d706f1d99e055
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm assuming this was accidentally omitted in 22f1c746dfb, because I
don't think it makes sense to use one version of gcc for gcc and another
for gccFun.

Fixes: 22f1c746dfb ("stdenv: use gcc9 for aarch64")
---
 pkgs/top-level/all-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2a8c0368d7bc..d3207473d97e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10176,8 +10176,8 @@ in
   gerbil-support = callPackage ../development/compilers/gerbil/gerbil-support.nix { };
   gerbilPackages-unstable = gerbil-support.gerbilPackages-unstable; # NB: don't recurseIntoAttrs for (unstable!) libraries
 
-  gccFun = callPackage (if (with stdenv.targetPlatform; isVc4 || libc == "relibc")
-    then ../development/compilers/gcc/6
+  gccFun = callPackage (if (with stdenv.targetPlatform; isVc4 || libc == "relibc") then ../development/compilers/gcc/6
+    else if stdenv.targetPlatform.isAarch64 then ../development/compilers/gcc/9
     else ../development/compilers/gcc/10);
   gcc = if (with stdenv.targetPlatform; isVc4 || libc == "relibc")
     then gcc6 else
