From: "Remy Goldschmidt" <taktoa@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add basic support for the ESP32
Date: Mon, 24 Aug 2020 01:56:48 +0000
Message-ID: <96131.patch.e73a0fab9d45@nixpkgs.nixlore.dev>
In-Reply-To: <96131@nixpkgs.nixlore.dev>
References: <96131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96131/commits/e73a0fab9d45827578153d16a01291c1f5d6d85e
X-GitHub-Login: taktoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/systems/doubles.nix                       |  1 +
 lib/systems/examples.nix                      |  6 ++++
 lib/systems/inspect.nix                       |  1 +
 lib/systems/parse.nix                         |  3 ++
 .../bintools-wrapper/default.nix              |  1 +
 pkgs/development/compilers/gcc/8/default.nix  | 30 +++++++++++++++----
 pkgs/development/misc/newlib/default.nix      | 21 +++++++++++--
 .../tools/misc/binutils/default.nix           |  8 +++++
 pkgs/top-level/all-packages.nix               | 10 ++++---
 9 files changed, 69 insertions(+), 12 deletions(-)

diff --git a/lib/systems/doubles.nix b/lib/systems/doubles.nix
index fb7d722e737e..6d212880aac4 100644
--- a/lib/systems/doubles.nix
+++ b/lib/systems/doubles.nix
@@ -35,6 +35,7 @@ let
     "msp430-none"
     "riscv64-none" "riscv32-none"
     "vc4-none"
+    "xtensa-none"
 
     "js-ghcjs"
 
diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
index ca562d2e4565..a7de0ea73cad 100644
--- a/lib/systems/examples.nix
+++ b/lib/systems/examples.nix
@@ -124,6 +124,12 @@ rec {
     platform = {};
   };
 
+  esp32 = {
+    config = "xtensa-esp32-elf";
+    libc = "newlib";
+    platform = {};
+  };
+
   arm-embedded = {
     config = "arm-none-eabi";
     libc = "newlib";
diff --git a/lib/systems/inspect.nix b/lib/systems/inspect.nix
index 8fa630572509..4941e16c85c3 100644
--- a/lib/systems/inspect.nix
+++ b/lib/systems/inspect.nix
@@ -22,6 +22,7 @@ rec {
     isWasm         = { cpu = { family = "wasm"; }; };
     isMsp430       = { cpu = { family = "msp430"; }; };
     isVc4          = { cpu = { family = "vc4"; }; };
+    isXtensa       = { cpu = { family = "xtensa"; }; };
     isAvr          = { cpu = { family = "avr"; }; };
     isAlpha        = { cpu = { family = "alpha"; }; };
     isJavaScript   = { cpu = cpuTypes.js; };
diff --git a/lib/systems/parse.nix b/lib/systems/parse.nix
index 6bd44a007466..cd9c34cc03a7 100644
--- a/lib/systems/parse.nix
+++ b/lib/systems/parse.nix
@@ -114,6 +114,8 @@ rec {
 
     vc4      = { bits = 32; significantByte = littleEndian; family = "vc4"; };
 
+    xtensa   = { bits = 32; significantByte = littleEndian; family = "xtensa"; };
+
     js       = { bits = 32; significantByte = littleEndian; family = "js"; };
   };
 
@@ -287,6 +289,7 @@ rec {
     watchos = kernels.ios;
     tvos = kernels.ios;
     win32 = kernels.windows;
+    esp32 = kernels.none;
   };
 
   ################################################################################
diff --git a/pkgs/build-support/bintools-wrapper/default.nix b/pkgs/build-support/bintools-wrapper/default.nix
index 786f0f9c5983..547c78afb302 100644
--- a/pkgs/build-support/bintools-wrapper/default.nix
+++ b/pkgs/build-support/bintools-wrapper/default.nix
@@ -185,6 +185,7 @@ stdenv.mkDerivation {
       else if targetPlatform.isAvr then "avr"
       else if targetPlatform.isAlpha then "alpha"
       else if targetPlatform.isVc4 then "vc4"
+      else if targetPlatform.isXtensa then "xtensa"
       else throw "unknown emulation for platform: ${targetPlatform.config}";
     in if targetPlatform.useLLVM or false then ""
        else targetPlatform.platform.bfdEmulation or (fmt + sep + arch);
diff --git a/pkgs/development/compilers/gcc/8/default.nix b/pkgs/development/compilers/gcc/8/default.nix
index 5a6e20c0f412..55b1c4f5c3c8 100644
--- a/pkgs/development/compilers/gcc/8/default.nix
+++ b/pkgs/development/compilers/gcc/8/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, targetPackages, fetchurl, fetchpatch, noSysDirs
+{ stdenv, targetPackages, fetchurl, fetchFromGitHub, fetchpatch, noSysDirs
 , langC ? true, langCC ? true, langFortran ? false
 , langObjC ? stdenv.targetPlatform.isDarwin
 , langObjCpp ? stdenv.targetPlatform.isDarwin
@@ -9,6 +9,7 @@
 , enableShared ? true
 , enableLTO ? true
 , texinfo ? null
+, flex
 , perl ? null # optional, for texi2pod (then pod2man)
 , gmp, mpfr, libmpc, gettext, which
 , libelf                      # optional, for link-time optimizations (LTO)
@@ -44,7 +45,9 @@ with stdenv.lib;
 with builtins;
 
 let majorVersion = "8";
-    version = "${majorVersion}.4.0";
+    version = if targetPlatform.isXtensa
+              then "${majorVersion}.2.0"
+              else "${majorVersion}.4.0";
 
     inherit (stdenv) buildPlatform hostPlatform targetPlatform;
 
@@ -63,6 +66,13 @@ let majorVersion = "8";
         sha256 = "1in5kvcknlpi9z1vvjw6jfmwy8k12zvbqlqfnq84qpm99r0rh00a";
       });
 
+    xtensa-overlays = fetchFromGitHub {
+      owner = "espressif";
+      repo = "xtensa-overlays";
+      rev = "e9af7626c8a550eb6a422fa5e7903ee912c90539";
+      sha256 = "14s3jrngj15xdryg6gggrbl1826x6j86ckmnf447ixzmnf39b404";
+    };
+
     /* Cross-gcc settings (build == host != target) */
     crossMingw = targetPlatform != hostPlatform && targetPlatform.libc == "msvcrt";
     stageNameAddon = if crossStageStatic then "stage-static" else "stage-final";
@@ -76,7 +86,12 @@ stdenv.mkDerivation ({
 
   builder = ../builder.sh;
 
-  src = fetchurl {
+  src = if stdenv.targetPlatform.isXtensa then fetchFromGitHub {
+    owner = "espressif";
+    repo = "gcc";
+    rev = "b7c6240f76bcc1ec56ecab3d2a085f49acbbbe01";
+    sha256 = "1jz8gfq6kgsa9xql5aqlcwkhdhyi2g5mw8hyvrs8b772r2vbnx44";
+  } else fetchurl {
     url = "mirror://gcc/releases/gcc-${version}/gcc-${version}.tar.xz";
     sha256 = "1m1d3gfix56w4aq8myazzfffkl8bqcrx4jhhapnjf7qfs596w2p3";
   };
@@ -137,14 +152,19 @@ stdenv.mkDerivation ({
 	        makeFlagsArray+=(
 	           'LIMITS_H_TEST=false'
 	        )
-	      '';
+	      ''
+      + stdenv.lib.optionalString targetPlatform.isXtensa ''
+          cp -r ${xtensa-overlays}/xtensa_esp32/gcc/* .
+        '';
 
   inherit noSysDirs staticCompiler crossStageStatic
     libcCross crossMingw;
 
   depsBuildBuild = [ buildPackages.stdenv.cc ];
   nativeBuildInputs = [ texinfo which gettext ]
-    ++ (optional (perl != null) perl);
+    ++ (optional (perl != null) perl)
+    ++ (optional (stdenv.targetPlatform.isXtensa) flex)
+    ;
 
   # For building runtime libs
   depsBuildTarget =
diff --git a/pkgs/development/misc/newlib/default.nix b/pkgs/development/misc/newlib/default.nix
index 193ec53d5add..8134874a14cd 100644
--- a/pkgs/development/misc/newlib/default.nix
+++ b/pkgs/development/misc/newlib/default.nix
@@ -1,10 +1,23 @@
-{ stdenv, fetchurl, buildPackages }:
+{ stdenv, fetchurl, fetchFromGitHub, buildPackages }:
 
-let version = "3.3.0";
+let
+  xtensa-overlays = fetchFromGitHub {
+    owner = "espressif";
+    repo = "xtensa-overlays";
+    rev = "e9af7626c8a550eb6a422fa5e7903ee912c90539";
+    sha256 = "14s3jrngj15xdryg6gggrbl1826x6j86ckmnf447ixzmnf39b404";
+  };
+
+  version = if stdenv.targetPlatform.isXtensa then "3.0.0" else "3.3.0";
 in stdenv.mkDerivation {
   pname = "newlib";
   inherit version;
-  src = fetchurl {
+  src = if stdenv.targetPlatform.isXtensa then fetchFromGitHub {
+    owner = "espressif";
+    repo = "newlib-esp32";
+    rev = "1590f7fa92e899e86df4774a7f743af19fe077e7";
+    sha256 = "0pcs2y81i99niic2i78h0xk2fapmyklpwkxzswmg9dbwyyzpkfrk";
+  } else fetchurl {
     url = "ftp://sourceware.org/pub/newlib/newlib-${version}.tar.gz";
     sha256 = "0ricyx792ig2cb2x31b653yb7w7f7mf2111dv5h96lfzmqz9xpaq";
   };
@@ -14,6 +27,8 @@ in stdenv.mkDerivation {
   # newlib expects CC to build for build platform, not host platform
   preConfigure = ''
     export CC=cc
+
+    cp -r ${xtensa-overlays}/xtensa_esp32/newlib/* .
   '';
 
   configurePlatforms = [ "build" "target" ];
diff --git a/pkgs/development/tools/misc/binutils/default.nix b/pkgs/development/tools/misc/binutils/default.nix
index b352e63a27cc..4d921b01aabc 100644
--- a/pkgs/development/tools/misc/binutils/default.nix
+++ b/pkgs/development/tools/misc/binutils/default.nix
@@ -33,6 +33,12 @@ let
     rev = "708acc851880dbeda1dd18aca4fd0a95b2573b36";
     sha256 = "1kdrz6fki55lm15rwwamn74fnqpy0zlafsida2zymk76n3656c63";
   };
+  xtensa-overlays = fetchFromGitHub {
+    owner = "espressif";
+    repo = "xtensa-overlays";
+    rev = "e9af7626c8a550eb6a422fa5e7903ee912c90539";
+    sha256 = "14s3jrngj15xdryg6gggrbl1826x6j86ckmnf447ixzmnf39b404";
+  };
   # HACK to ensure that we preserve source from bootstrap binutils to not rebuild LLVM
   normal-src = stdenv.__bootPackages.binutils-unwrapped.src or (fetchurl {
     url = "mirror://gnu/binutils/${basename}-${version}.tar.bz2";
@@ -104,6 +110,8 @@ stdenv.mkDerivation {
     for i in binutils/Makefile.in gas/Makefile.in ld/Makefile.in gold/Makefile.in; do
         sed -i "$i" -e 's|ln |ln -s |'
     done
+  '' + lib.optionalString stdenv.targetPlatform.isXtensa ''
+    cp -r ${xtensa-overlays}/xtensa_esp32/binutils/* .
   '';
 
   # As binutils takes part in the stdenv building, we don't want references
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e4a091d967dd..9460b3712c0f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8519,11 +8519,13 @@ in
   gerbil-support = callPackage ../development/compilers/gerbil/gerbil-support.nix { };
   gerbilPackages-unstable = gerbil-support.gerbilPackages-unstable; # NB: don't recurseIntoAttrs for (unstable!) libraries
 
-  gccFun = callPackage (if (with stdenv.targetPlatform; isVc4 || libc == "relibc")
-    then ../development/compilers/gcc/6
+  gccFun = callPackage (
+    if (with stdenv.targetPlatform; isVc4 || libc == "relibc") then ../development/compilers/gcc/6
+    else if (with stdenv.targetPlatform; isXtensa) then ../development/compilers/gcc/8
     else ../development/compilers/gcc/9);
-  gcc = if (with stdenv.targetPlatform; isVc4 || libc == "relibc")
-    then gcc6 else gcc9;
+  gcc = if (with stdenv.targetPlatform; isVc4 || libc == "relibc") then gcc6
+        else if (with stdenv.targetPlatform; isXtensa) then gcc8
+        else gcc9;
 
   gcc-unwrapped = gcc.cc;
 
