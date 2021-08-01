From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/19] WIP
Date: Sun, 01 Aug 2021 18:21:16 +0000
Message-ID: <132343.patch.c2b3b06a1975@nixpkgs.nixlore.dev>
In-Reply-To: <132343@nixpkgs.nixlore.dev>
References: <132343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132343/commits/c2b3b06a1975a532812275b84de7d35c2b24864b
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/gcc-ng/11/default.nix           | 27 ++++++++++---------
 pkgs/stdenv/cross/default.nix                 |  2 ++
 pkgs/test/cross/default.nix                   | 16 +++++++++--
 3 files changed, 30 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/compilers/gcc-ng/11/default.nix b/pkgs/development/compilers/gcc-ng/11/default.nix
index 615249415e29..569a088ddc16 100644
--- a/pkgs/development/compilers/gcc-ng/11/default.nix
+++ b/pkgs/development/compilers/gcc-ng/11/default.nix
@@ -1,4 +1,5 @@
-{ lowPrio, newScope, pkgs, lib, stdenv, cmake
+{ lowPrio, newScope, pkgs, lib, stdenv
+, fetchurl, wrapCCWith, overrideCC
 , preLibcCrossHeaders
 , buildGccTools # tools, but from the previous stage, for cross
 , targetGccLibraries # libraries, but from the next stage, for cross
@@ -31,7 +32,11 @@ let
   };
 
   tools = lib.makeExtensible (tools: let
-    callPackage = newScope (tools // { inherit stdenv cmake libxml2 python3 isl release_version version fetch buildGccTools; });
+    callPackage = newScope (tools // { inherit src buildGccTools; });
+
+  mkExtraBuildCommands0 = _: "";
+
+  mkExtraBuildCommands = _: "";
 
   in {
 
@@ -71,7 +76,6 @@ let
     gccUseLLVM = wrapCCWith rec {
       cc = tools.gcc-unwrapped;
       libcxx = targetGccLibraries.libcxx;
-      bintools = bintools';
       extraPackages = [
         targetGccLibraries.libcxxabi
         targetGccLibraries.compiler-rt
@@ -93,7 +97,6 @@ let
     gccNoLibstdcxx = wrapCCWith rec {
       cc = tools.gcc-unwrapped;
       libcxx = null;
-      bintools = bintools';
       extraPackages = [
         targetGccLibraries.compiler-rt
       ];
@@ -130,26 +133,24 @@ let
     gccNoCompilerRtWithLibc = wrapCCWith rec {
       cc = tools.gcc-unwrapped;
       libcxx = null;
-      bintools = bintools';
-      extraPackages = [ ];
       extraBuildCommands = mkExtraBuildCommands0 cc;
     };
 
   });
 
   libraries = lib.makeExtensible (libraries: let
-    callPackage = newScope (libraries // buildGccTools // { inherit stdenv cmake libxml2 python3 isl release_version version fetch; });
+    callPackage = newScope (libraries // buildGccTools // { inherit version src; });
   in {
 
     compiler-rt-libc = callPackage ./compiler-rt {
-      inherit llvm_meta;
+      inherit gcc_libs_meta;
       stdenv = if stdenv.hostPlatform.useLLVM or false
                then overrideCC stdenv buildGccTools.gccNoCompilerRtWithLibc
                else stdenv;
     };
 
     compiler-rt-no-libc = callPackage ./compiler-rt {
-      inherit llvm_meta;
+      inherit gcc_libs_meta;
       stdenv = if stdenv.hostPlatform.useLLVM or false
                then overrideCC stdenv buildGccTools.gccNoCompilerRt
                else stdenv;
@@ -165,21 +166,21 @@ let
     libcxxStdenv = overrideCC stdenv buildGccTools.libcxxGcc;
 
     libcxx = callPackage ./libcxx {
-      inherit llvm_meta;
+      inherit gcc_libs_meta;
       stdenv = if stdenv.hostPlatform.useLLVM or false
                then overrideCC stdenv buildGccTools.gccNoLibstdcxx
                else stdenv;
     };
 
     libcxxabi = callPackage ./libcxxabi {
-      inherit llvm_meta;
+      inherit gcc_libs_meta;
       stdenv = if stdenv.hostPlatform.useLLVM or false
                then overrideCC stdenv buildGccTools.gccNoLibstdcxx
                else stdenv;
     };
 
     libunwind = callPackage ./libunwind {
-      inherit llvm_meta;
+      inherit gcc_libs_meta;
       inherit (buildGccTools) llvm;
       stdenv = if stdenv.hostPlatform.useLLVM or false
                then overrideCC stdenv buildGccTools.gccNoLibstdcxx
@@ -187,7 +188,7 @@ let
     };
 
     openmp = callPackage ./openmp {
-      inherit llvm_meta;
+      inherit gcc_libs_meta;
     };
   });
 
diff --git a/pkgs/stdenv/cross/default.nix b/pkgs/stdenv/cross/default.nix
index 18a6e2a47372..9a0802e29c5c 100644
--- a/pkgs/stdenv/cross/default.nix
+++ b/pkgs/stdenv/cross/default.nix
@@ -69,6 +69,8 @@ in lib.init bootStages ++ [
              then buildPackages.llvmPackages.clang
            else if crossSystem.useLLVM or false
              then buildPackages.llvmPackages.clangUseLLVM
+           else if crossSystem.useGccNg or false
+             then buildPackages.gccNgPackages.gcc
            else buildPackages.gcc;
 
       extraNativeBuildInputs = old.extraNativeBuildInputs
diff --git a/pkgs/test/cross/default.nix b/pkgs/test/cross/default.nix
index c5a241437732..f4e11fb6c3da 100644
--- a/pkgs/test/cross/default.nix
+++ b/pkgs/test/cross/default.nix
@@ -107,7 +107,19 @@ let
     '';
   };
 
+  forEachTest = f: lib.mapAttrs (_: mapMultiPlatformTest f) tests;
+
 in {
-  gcc = (lib.mapAttrs (_: mapMultiPlatformTest (system: system // {useLLVM = false;})) tests);
-  llvm = (lib.mapAttrs (_: mapMultiPlatformTest (system: system // {useLLVM = true;})) tests);
+  gcc = forEachTest (system: system // {
+    useLLVM = false;
+    useGccNg = false;
+  });
+  gccNg = forEachTest (system: system // {
+    useLLVM = false;
+    useGccNg = true;
+  });
+  llvm = forEachTest (system: system // {
+    useLLVM = true;
+    useGccNg = false;
+  });
 }
