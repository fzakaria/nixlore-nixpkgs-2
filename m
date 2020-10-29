From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] wrap z88dk
Date: Thu, 29 Oct 2020 05:07:02 +0000
Message-ID: <101993.patch.83f38589d98f@nixpkgs.nixlore.dev>
In-Reply-To: <101993@nixpkgs.nixlore.dev>
References: <101993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101993/commits/83f38589d98fff5dbf96ca1368eeb9ab57f3ca47
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/cross/default.nix   |  2 ++
 pkgs/top-level/all-packages.nix | 21 ++++++++++++++-------
 2 files changed, 16 insertions(+), 7 deletions(-)

diff --git a/pkgs/stdenv/cross/default.nix b/pkgs/stdenv/cross/default.nix
index 064e1836b17c..50fdef87f0b4 100644
--- a/pkgs/stdenv/cross/default.nix
+++ b/pkgs/stdenv/cross/default.nix
@@ -67,6 +67,8 @@ in lib.init bootStages ++ [
              then buildPackages.llvmPackages.clang
            else if crossSystem.useLLVM or false
              then buildPackages.llvmPackages_8.lldClang
+           else if crossSystem.isZ80
+             then buildPackages.z88dk
            else buildPackages.gcc;
 
       extraNativeBuildInputs = old.extraNativeBuildInputs
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ac7b707d6920..f8de59674829 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8694,12 +8694,11 @@ in
   gerbil-support = callPackage ../development/compilers/gerbil/gerbil-support.nix { };
   gerbilPackages-unstable = gerbil-support.gerbilPackages-unstable; # NB: don't recurseIntoAttrs for (unstable!) libraries
 
-  gccFun = callPackage (if stdenv.targetPlatform.isZ80
-                        then ../development/compilers/z88dk
-                        else (if (with stdenv.targetPlatform; isVc4 || libc == "relibc")
-                              then ../development/compilers/gcc/6
-                              else ../development/compilers/gcc/9));
-  gcc = if stdenv.targetPlatform.isZ80 then z88dk else if (with stdenv.targetPlatform; isVc4 || libc == "relibc") then gcc6 else gcc9;
+  gccFun = callPackage (if (with stdenv.targetPlatform; isVc4 || libc == "relibc")
+    then ../development/compilers/gcc/6
+    else ../development/compilers/gcc/9);
+  gcc = if (with stdenv.targetPlatform; isVc4 || libc == "relibc")
+    then gcc6 else gcc9;
 
   gcc-unwrapped = gcc.cc;
 
@@ -9976,7 +9975,15 @@ in
 
   yosys = callPackage ../development/compilers/yosys { };
 
-  z88dk = callPackage ../development/compilers/z88dk { };
+  z88dk = wrapCC {
+    cc = z88dk-unwrapped;
+    extraBuildCommands = ''
+      wrap zcc $wrapper $ccPath/zcc
+      export named_cc=zcc
+    '';
+  };
+
+  z88dk-unwrapped = callPackage ../development/compilers/z88dk { };
 
   zulip = callPackage ../applications/networking/instant-messengers/zulip {
     # Bubblewrap breaks zulip, see https://github.com/NixOS/nixpkgs/pull/97264#issuecomment-704454645
