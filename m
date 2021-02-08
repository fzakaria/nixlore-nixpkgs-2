From: =?utf-8?q?Paul_Lie=CC=81tar?= <paul@lietar.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Add support for cross compiling to ESP MCUs
Date: Mon, 08 Feb 2021 13:59:04 +0000
Message-ID: <112401.patch.76e3852f3dbb@nixpkgs.nixlore.dev>
In-Reply-To: <112401@nixpkgs.nixlore.dev>
References: <112401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112401/commits/76e3852f3dbbdccb1f86dd99e0b45c0b1b83c971
X-GitHub-Login: plietar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A xtensa-esp32-elf toolchain is provided by pkgsCross.esp32.buildPackages.gcc,
and similar for the esp32s2 and esp8266.

The toolchain can be used both with the ESP-IDF sdk or by itself.

This uses Espressif's GCC/binutils/newlib forks, as well as applies a
variant specific overlay.
---
 lib/systems/doubles.nix                       |  4 ++
 lib/systems/examples.nix                      | 13 +++++
 lib/systems/inspect.nix                       |  1 +
 lib/systems/parse.nix                         |  6 +++
 .../bintools-wrapper/default.nix              |  1 +
 pkgs/build-support/cc-wrapper/default.nix     |  3 ++
 pkgs/development/compilers/gcc/8/default.nix  | 20 ++++++--
 .../gcc/common/extra-target-flags.nix         |  1 +
 .../misc/espressif/xtensa-overlays.nix        | 12 +++++
 pkgs/development/misc/newlib/default.nix      | 47 +++++++++++++++----
 .../tools/misc/binutils/default.nix           | 43 ++++++++++++-----
 pkgs/top-level/all-packages.nix               | 16 +++++--
 12 files changed, 137 insertions(+), 30 deletions(-)
 create mode 100644 pkgs/development/misc/espressif/xtensa-overlays.nix

diff --git a/lib/systems/doubles.nix b/lib/systems/doubles.nix
index 07327fa22736..74babacddf89 100644
--- a/lib/systems/doubles.nix
+++ b/lib/systems/doubles.nix
@@ -38,6 +38,10 @@ let
     "vc4-none"
     "or1k-none"
 
+    "esp32-none"
+    "esp32s2-none"
+    "lx106-none"
+
     "mmix-mmixware"
 
     "js-ghcjs"
diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
index 8a43b86db701..edc92a30a50a 100644
--- a/lib/systems/examples.nix
+++ b/lib/systems/examples.nix
@@ -137,6 +137,19 @@ rec {
     libc = "newlib";
   };
 
+  esp8266 = {
+    config = "xtensa-lx106-elf";
+    libc = "newlib";
+  };
+  esp32 = {
+    config = "xtensa-esp32-elf";
+    libc = "newlib";
+  };
+  esp32s2 = {
+    config = "xtensa-esp32s2-elf";
+    libc = "newlib";
+  };
+
   arm-embedded = {
     config = "arm-none-eabi";
     libc = "newlib";
diff --git a/lib/systems/inspect.nix b/lib/systems/inspect.nix
index d2b7271210cd..1b2ce19eb933 100644
--- a/lib/systems/inspect.nix
+++ b/lib/systems/inspect.nix
@@ -26,6 +26,7 @@ rec {
     isAvr          = { cpu = { family = "avr"; }; };
     isAlpha        = { cpu = { family = "alpha"; }; };
     isOr1k         = { cpu = { family = "or1k"; }; };
+    isXtensa       = { cpu = { family = "xtensa"; }; };
     isJavaScript   = { cpu = cpuTypes.js; };
 
     is32bit        = { cpu = { bits = 32; }; };
diff --git a/lib/systems/parse.nix b/lib/systems/parse.nix
index 8e012622ccd0..76c06c8c0cb1 100644
--- a/lib/systems/parse.nix
+++ b/lib/systems/parse.nix
@@ -118,6 +118,10 @@ rec {
 
     or1k     = { bits = 32; significantByte = bigEndian; family = "or1k"; };
 
+    lx106    = { bits = 32; significantByte = littleEndian; family = "xtensa"; arch = "lx106"; };
+    esp32    = { bits = 32; significantByte = littleEndian; family = "xtensa"; arch = "esp32"; };
+    esp32s2  = { bits = 32; significantByte = littleEndian; family = "xtensa"; arch = "esp32s2"; };
+
     js       = { bits = 32; significantByte = littleEndian; family = "js"; };
   };
 
@@ -410,6 +414,8 @@ rec {
         then { cpu = elemAt l 0; vendor = elemAt l 1; kernel = "mmixware";                   }
       else if hasPrefix "netbsd" (elemAt l 2)
         then { cpu = elemAt l 0; vendor = elemAt l 1;    kernel = elemAt l 2;                }
+      else if (elem (elemAt l 1) ["lx106" "esp32" "esp32s2"])
+        then { cpu = elemAt l 1; vendor = "unknown"; kernel = "none"; abi = elemAt l 2; }
       else if (elem (elemAt l 2) ["eabi" "eabihf" "elf"])
         then { cpu = elemAt l 0; vendor = "unknown"; kernel = elemAt l 1; abi = elemAt l 2; }
       else if (elemAt l 2 == "ghcjs")
diff --git a/pkgs/build-support/bintools-wrapper/default.nix b/pkgs/build-support/bintools-wrapper/default.nix
index 8fef2ca6624c..1fa061b5c799 100644
--- a/pkgs/build-support/bintools-wrapper/default.nix
+++ b/pkgs/build-support/bintools-wrapper/default.nix
@@ -191,6 +191,7 @@ stdenv.mkDerivation {
       else if targetPlatform.isVc4 then "vc4"
       else if targetPlatform.isOr1k then "or1k"
       else if targetPlatform.isRiscV then "lriscv"
+      else if targetPlatform.isXtensa then "xtensa"
       else throw "unknown emulation for platform: ${targetPlatform.config}";
     in if targetPlatform.useLLVM or false then ""
        else targetPlatform.bfdEmulation or (fmt + sep + arch);
diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
index 341e2850437c..1971bb8abcd1 100644
--- a/pkgs/build-support/cc-wrapper/default.nix
+++ b/pkgs/build-support/cc-wrapper/default.nix
@@ -441,6 +441,9 @@ stdenv.mkDerivation {
                       isGccArchSupported targetPlatform.gcc.tune) ''
       echo "-mtune=${targetPlatform.gcc.tune}" >> $out/nix-support/cc-cflags-before
     ''
+    + optionalString targetPlatform.isXtensa ''
+      echo "-mlongcalls" >> $out/nix-support/cc-cflags-before
+    ''
 
     # TODO: categorize these and figure out a better place for them
     + optionalString hostPlatform.isCygwin ''
diff --git a/pkgs/development/compilers/gcc/8/default.nix b/pkgs/development/compilers/gcc/8/default.nix
index 6ecf462d54d9..f4bc82090f05 100644
--- a/pkgs/development/compilers/gcc/8/default.nix
+++ b/pkgs/development/compilers/gcc/8/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, targetPackages, fetchurl, fetchpatch, noSysDirs
+{ lib, stdenv, targetPackages, fetchurl, fetchFromGitHub, fetchpatch, noSysDirs
 , langC ? true, langCC ? true, langFortran ? false
 , langObjC ? stdenv.targetPlatform.isDarwin
 , langObjCpp ? stdenv.targetPlatform.isDarwin
@@ -15,6 +15,7 @@
 , enableLTO ? true
 , texinfo ? null
 , perl ? null # optional, for texi2pod (then pod2man)
+, flex
 , gmp, mpfr, libmpc, gettext, which, patchelf
 , libelf                      # optional, for link-time optimizations (LTO)
 , isl ? null # optional, for the Graphite optimization framework.
@@ -31,6 +32,7 @@
 , gnused ? null
 , cloog # unused; just for compat with gcc4, as we override the parameter on some places
 , buildPackages
+, espressifXtensaOverlays
 }:
 
 # LTO needs libelf and zlib.
@@ -80,7 +82,12 @@ stdenv.mkDerivation ({
 
   builder = ../builder.sh;
 
-  src = fetchurl {
+  src = if stdenv.targetPlatform.isXtensa then fetchFromGitHub {
+    owner = "espressif";
+    repo = "gcc";
+    rev = "esp-2020r3";
+    sha256 = "0vq9qjqzi2mrvq3fkmrk6ipz628nnj091dbxqmd2ax860vyj4bmb";
+  } else fetchurl {
     url = "mirror://gcc/releases/gcc-${version}/gcc-${version}.tar.xz";
     sha256 = "1m1d3gfix56w4aq8myazzfffkl8bqcrx4jhhapnjf7qfs596w2p3";
   };
@@ -148,7 +155,8 @@ stdenv.mkDerivation ({
 
   depsBuildBuild = [ buildPackages.stdenv.cc ];
   nativeBuildInputs = [ texinfo which gettext ]
-    ++ (optional (perl != null) perl);
+    ++ (optional (perl != null) perl)
+    ++ (optional targetPlatform.isXtensa flex);
 
   # For building runtime libs
   depsBuildTarget =
@@ -287,4 +295,10 @@ stdenv.mkDerivation ({
 }
 
 // optionalAttrs (enableMultilib) { dontMoveLib64 = true; }
+
+// optionalAttrs stdenv.targetPlatform.isXtensa {
+  postPatch = ''
+    cp -RT ${espressifXtensaOverlays targetPlatform}/gcc .
+  '';
+}
 )
diff --git a/pkgs/development/compilers/gcc/common/extra-target-flags.nix b/pkgs/development/compilers/gcc/common/extra-target-flags.nix
index ad4ab6bcb4bd..db886c71b922 100644
--- a/pkgs/development/compilers/gcc/common/extra-target-flags.nix
+++ b/pkgs/development/compilers/gcc/common/extra-target-flags.nix
@@ -16,6 +16,7 @@ in
       ]);
     in mkFlags libcCross langD
     ++ lib.optionals (!crossStageStatic) (mkFlags threadsCross langD)
+    ++ lib.optional targetPlatform.isXtensa "-mlongcalls"
     ;
 
   EXTRA_LDFLAGS_FOR_TARGET = let
diff --git a/pkgs/development/misc/espressif/xtensa-overlays.nix b/pkgs/development/misc/espressif/xtensa-overlays.nix
new file mode 100644
index 000000000000..80f680db8e70
--- /dev/null
+++ b/pkgs/development/misc/espressif/xtensa-overlays.nix
@@ -0,0 +1,12 @@
+{ stdenv, fetchFromGitHub }:
+platform:
+assert platform.isXtensa;
+let
+  src = fetchFromGitHub {
+    owner = "espressif";
+    repo = "xtensa-overlays";
+    rev = "eb39108196b775b0544c65697e63899df2cf1bfd";
+    sha256 = "06335yf4z1j9vlmhkz1jf7np1rbfzinlzr5y1rsqagpa52a4kmfg";
+  };
+in
+  "${src}/xtensa_${platform.parsed.cpu.name}"
diff --git a/pkgs/development/misc/newlib/default.nix b/pkgs/development/misc/newlib/default.nix
index 193ec53d5add..85a8e728cd5f 100644
--- a/pkgs/development/misc/newlib/default.nix
+++ b/pkgs/development/misc/newlib/default.nix
@@ -1,14 +1,28 @@
-{ stdenv, fetchurl, buildPackages }:
-
-let version = "3.3.0";
-in stdenv.mkDerivation {
-  pname = "newlib";
-  inherit version;
-  src = fetchurl {
-    url = "ftp://sourceware.org/pub/newlib/newlib-${version}.tar.gz";
+{ stdenv, lib, fetchurl, fetchFromGitHub, buildPackages, espressifXtensaOverlays }:
+let
+  normal-version = "3.3.0";
+  normal-src = fetchurl {
+    url = "ftp://sourceware.org/pub/newlib/newlib-${normal-version}.tar.gz";
     sha256 = "0ricyx792ig2cb2x31b653yb7w7f7mf2111dv5h96lfzmqz9xpaq";
   };
 
+  xtensa-src = fetchFromGitHub {
+    owner = "espressif";
+    repo = "newlib-esp32";
+    rev = "esp-2020r3";
+    sha256 = "1azk8wdx62xpf6jpbxnk21adryyf9airs1xrr0iyhnfm8lhbxir0";
+  };
+
+in
+stdenv.mkDerivation ((if (with stdenv.targetPlatform; isOr1k || isVc4 || isXtensa) then {
+  name = "newlib";
+} else {
+  pname = "newlib";
+  version = normal-version;
+}) // {
+  src = with stdenv.targetPlatform;
+    if isXtensa then xtensa-src
+    else default-src;
   depsBuildBuild = [ buildPackages.stdenv.cc ];
 
   # newlib expects CC to build for build platform, not host platform
@@ -25,7 +39,15 @@ in stdenv.mkDerivation {
     "--enable-newlib-io-long-long"
     "--enable-newlib-register-fini"
     "--enable-newlib-retargetable-locking"
-  ];
+  ] ++ (lib.optional stdenv.targetPlatform.isXtensa [
+    "--disable-newlib-io-c99-formats"
+    "--disable-newlib-supplied-syscalls"
+    "--enable-newlib-nano-formatted-io"
+    "--enable-newlib-reent-small"
+    "--enable-target-optspace"
+    "--enable-newlib-long-time_t"
+    "--enable-newlib-nano-malloc"
+  ]);
 
   dontDisableStatic = true;
 
@@ -34,3 +56,10 @@ in stdenv.mkDerivation {
     libdir = "/${stdenv.targetPlatform.config}/lib";
   };
 }
+
+// lib.optionalAttrs stdenv.targetPlatform.isXtensa {
+  postPatch = ''
+    cp -RT ${espressifXtensaOverlays stdenv.targetPlatform}/newlib .
+  '';
+}
+)
diff --git a/pkgs/development/tools/misc/binutils/default.nix b/pkgs/development/tools/misc/binutils/default.nix
index 5022f8a7f8cc..cc7ffd10705a 100644
--- a/pkgs/development/tools/misc/binutils/default.nix
+++ b/pkgs/development/tools/misc/binutils/default.nix
@@ -9,6 +9,7 @@
 , flex
 , texinfo
 , perl
+, espressifXtensaOverlays
 }:
 
 # Note: this package is used for bootstrapping fetchurl, and thus
@@ -19,7 +20,6 @@
 let
   reuseLibs = enableShared && withAllTargets;
 
-  version = "2.35.1";
   basename = "binutils";
   # The targetPrefix prepended to binary names to allow multiple binuntils on the
   # PATH to both be usable.
@@ -31,6 +31,15 @@ let
     rev = "708acc851880dbeda1dd18aca4fd0a95b2573b36";
     sha256 = "1kdrz6fki55lm15rwwamn74fnqpy0zlafsida2zymk76n3656c63";
   };
+
+  xtensa-binutils-src = fetchFromGitHub {
+    owner = "espressif";
+    repo = "binutils-gdb";
+    rev = "esp-2020r3-binutils";
+    sha256 = "0az64lv5n52x2hkx43y0d82llfk61cxkblm32zzlk2a26lw4916b";
+  };
+
+  version = "2.35.1";
   # HACK to ensure that we preserve source from bootstrap binutils to not rebuild LLVM
   normal-src = stdenv.__bootPackages.binutils-unwrapped.src or (fetchurl {
     url = "mirror://gnu/binutils/${basename}-${version}.tar.bz2";
@@ -38,11 +47,16 @@ let
   });
 in
 
-stdenv.mkDerivation {
+stdenv.mkDerivation ((if (with stdenv.targetPlatform; isVc4 || isXtensa) then {
+  name = targetPrefix + basename;
+} else {
   pname = targetPrefix + basename;
   inherit version;
-
-  src = if stdenv.targetPlatform.isVc4 then vc4-binutils-src else normal-src;
+}) // {
+  src = with stdenv.targetPlatform;
+    if isVc4 then vc4-binutils-src
+    else if isXtensa then xtensa-binutils-src
+    else normal-src;
 
   patches = [
     # Make binutils output deterministic by default.
@@ -74,13 +88,9 @@ stdenv.mkDerivation {
   outputs = [ "out" "info" "man" ];
 
   depsBuildBuild = [ buildPackages.stdenv.cc ];
-  nativeBuildInputs = [
-    bison
-    perl
-    texinfo
-  ] ++ (lib.optionals stdenv.targetPlatform.isiOS [
-    autoreconfHook
-  ]) ++ lib.optionals stdenv.targetPlatform.isVc4 [ flex ];
+  nativeBuildInputs = [ bison perl texinfo ]
+    ++ (lib.optional stdenv.targetPlatform.isiOS autoreconfHook)
+    ++ (lib.optional (with stdenv.targetPlatform; isVc4 || isXtensa) flex);
   buildInputs = [ zlib gettext ];
 
   inherit noSysDirs;
@@ -125,7 +135,10 @@ stdenv.mkDerivation {
     # RUNPATH instead of RPATH on binaries.  This is important because
     # RUNPATH can be overriden using LD_LIBRARY_PATH at runtime.
     "--enable-new-dtags"
-  ] ++ lib.optionals gold [ "--enable-gold" "--enable-plugins" ];
+  ] ++ (lib.optionals gold [ "--enable-gold" "--enable-plugins" ])
+
+  # Git-based builds default to building both binutils and gdb at once. 
+  ++ (lib.optional stdenv.targetPlatform.isXtensa "--disable-gdb");
 
   doCheck = false; # fails
 
@@ -161,4 +174,8 @@ stdenv.mkDerivation {
        collision due to the ld/as wrappers/symlinks in the latter. */
     priority = 10;
   };
-}
+} // lib.optionalAttrs stdenv.targetPlatform.isXtensa {
+  postPatch = ''
+    cp -RT ${espressifXtensaOverlays stdenv.targetPlatform}/binutils .
+  '';
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 74536a5f27c4..a68bd31e0995 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9647,6 +9647,8 @@ in
     inherit (darwin.apple_sdk.frameworks) Security;
   });
 
+  espressifXtensaOverlays = callPackage ../development/misc/espressif/xtensa-overlays.nix { };
+
   apache-flex-sdk = callPackage ../development/compilers/apache-flex-sdk { };
 
   fasm = pkgsi686Linux.callPackage ../development/compilers/fasm {
@@ -9674,12 +9676,16 @@ in
   gerbil-support = callPackage ../development/compilers/gerbil/gerbil-support.nix { };
   gerbilPackages-unstable = gerbil-support.gerbilPackages-unstable; # NB: don't recurseIntoAttrs for (unstable!) libraries
 
-  gccFun = callPackage (if (with stdenv.targetPlatform; isVc4 || libc == "relibc")
-    then ../development/compilers/gcc/6
+  gccFun = callPackage (with stdenv.targetPlatform; 
+    if (isVc4 || libc == "relibc") then ../development/compilers/gcc/6
+    else if isXtensa then ../development/compilers/gcc/8
     else ../development/compilers/gcc/10);
-  gcc = if (with stdenv.targetPlatform; isVc4 || libc == "relibc")
-    then gcc6 else
-      if stdenv.targetPlatform.isAarch64 then gcc9 else gcc10;
+
+  gcc = with stdenv.targetPlatform;
+    if isVc4 || libc == "relibc" then gcc6
+    else if isXtensa then gcc8
+    else if isAarch64 then gcc9
+    else gcc10;
   gcc-unwrapped = gcc.cc;
 
   gccStdenv = if stdenv.cc.isGNU then stdenv else stdenv.override {
