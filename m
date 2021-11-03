From: =?utf-8?q?Paul_Lie=CC=81tar?= <paul@lietar.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Add support for cross compiling to ESP MCUs
Date: Wed, 03 Nov 2021 13:50:44 +0000
Message-ID: <144452.patch.07345f8757eb@nixpkgs.nixlore.dev>
In-Reply-To: <144452@nixpkgs.nixlore.dev>
References: <144452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144452/commits/07345f8757ebd6236cc9c439a83066fac9cfe0e3
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A xtensa-esp32-elf toolchain is provided by pkgsCross.esp32.buildPackages.gcc,
and similar for the esp32s2 and esp8266.

The toolchain can be used both with the ESP-IDF sdk or by itself.

This uses Espressif's GCC/binutils/newlib forks, as well as applies a
variant specific overlay.

Signed-off-by: Dmitry Kalinkin <dmitry.kalinkin@gmail.com>
---
 lib/systems/doubles.nix                       |  4 ++
 lib/systems/examples.nix                      | 13 ++++++
 lib/systems/inspect.nix                       |  1 +
 lib/systems/parse.nix                         |  7 +++
 .../bintools-wrapper/default.nix              |  1 +
 pkgs/build-support/cc-wrapper/default.nix     |  3 ++
 pkgs/development/compilers/gcc/8/default.nix  | 18 ++++++--
 .../gcc/common/extra-target-flags.nix         |  1 +
 .../misc/espressif/xtensa-overlays.nix        | 17 +++++++
 pkgs/development/misc/xtensa/newlib.nix       | 46 +++++++++++++++++++
 .../tools/misc/binutils/default.nix           | 44 ++++++++++++------
 pkgs/top-level/all-packages.nix               |  6 +++
 pkgs/top-level/release-cross.nix              |  3 ++
 13 files changed, 148 insertions(+), 16 deletions(-)
 create mode 100644 pkgs/development/misc/espressif/xtensa-overlays.nix
 create mode 100644 pkgs/development/misc/xtensa/newlib.nix

diff --git a/lib/systems/doubles.nix b/lib/systems/doubles.nix
index 00e57339a310..1e277c057467 100644
--- a/lib/systems/doubles.nix
+++ b/lib/systems/doubles.nix
@@ -55,6 +55,9 @@ let
 
     # Windows
     "x86_64-windows" "i686-windows"
+
+    # Xtensa
+    "xtensa-none"
   ];
 
   allParsed = map parse.mkSystemFromString all;
@@ -79,6 +82,7 @@ in {
   m68k          = filterDoubles predicates.isM68k;
   s390          = filterDoubles predicates.isS390;
   js            = filterDoubles predicates.isJavaScript;
+  xtensa        = filterDoubles predicates.isXtensa;
 
   bigEndian     = filterDoubles predicates.isBigEndian;
   littleEndian  = filterDoubles predicates.isLittleEndian;
diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
index 9c0c91617e8a..04a0dade69d0 100644
--- a/lib/systems/examples.nix
+++ b/lib/systems/examples.nix
@@ -156,6 +156,19 @@ rec {
     config = "s390x-unknown-linux-gnu";
   };
 
+  esp8266 = {
+    config = "xtensa-esp8266-elf";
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
index 718954e0839a..df02f94c90ae 100644
--- a/lib/systems/inspect.nix
+++ b/lib/systems/inspect.nix
@@ -28,6 +28,7 @@ rec {
     isOr1k         = { cpu = { family = "or1k"; }; };
     isM68k         = { cpu = { family = "m68k"; }; };
     isS390         = { cpu = { family = "s390"; }; };
+    isXtensa       = { cpu = { family = "xtensa"; }; };
     isJavaScript   = { cpu = cpuTypes.js; };
 
     is32bit        = { cpu = { bits = 32; }; };
diff --git a/lib/systems/parse.nix b/lib/systems/parse.nix
index 8a88d8cfbe87..9e1fe14eb763 100644
--- a/lib/systems/parse.nix
+++ b/lib/systems/parse.nix
@@ -124,6 +124,8 @@ rec {
     or1k     = { bits = 32; significantByte = bigEndian; family = "or1k"; };
 
     js       = { bits = 32; significantByte = littleEndian; family = "js"; };
+
+    xtensa   = { bits = 32; significantByte = littleEndian; family = "xtensa"; };
   };
 
   # GNU build systems assume that older NetBSD architectures are using a.out.
@@ -232,6 +234,9 @@ rec {
 
   vendors = setTypes types.openVendor {
     apple = {};
+    esp8266 = {};
+    esp32 = {};
+    esp32s2 = {};
     pc = {};
     # Actually matters, unlocking some MinGW-w64-specific options in GCC. See
     # bottom of https://sourceforge.net/p/mingw-w64/wiki2/Unicode%20apps/
@@ -421,6 +426,8 @@ rec {
         then { cpu = elemAt l 0; vendor = elemAt l 1; kernel = "mmixware";                   }
       else if hasPrefix "netbsd" (elemAt l 2)
         then { cpu = elemAt l 0; vendor = elemAt l 1;    kernel = elemAt l 2;                }
+      else if (elem (elemAt l 1) ["esp8266" "esp32" "esp32s2"])
+        then { cpu = elemAt l 0; vendor = elemAt l 1; kernel = "none"; abi = elemAt l 2; }
       else if (elem (elemAt l 2) ["eabi" "eabihf" "elf"])
         then { cpu = elemAt l 0; vendor = "unknown"; kernel = elemAt l 1; abi = elemAt l 2; }
       else if (elemAt l 2 == "ghcjs")
diff --git a/pkgs/build-support/bintools-wrapper/default.nix b/pkgs/build-support/bintools-wrapper/default.nix
index c2d67169c9ca..9a2697869a09 100644
--- a/pkgs/build-support/bintools-wrapper/default.nix
+++ b/pkgs/build-support/bintools-wrapper/default.nix
@@ -213,6 +213,7 @@ stdenv.mkDerivation {
       else if targetPlatform.isM68k then "m68k"
       else if targetPlatform.isS390 then "s390"
       else if targetPlatform.isRiscV then "lriscv"
+      else if targetPlatform.isXtensa then "xtensa"
       else throw "unknown emulation for platform: ${targetPlatform.config}";
     in if targetPlatform.useLLVM or false then ""
        else targetPlatform.bfdEmulation or (fmt + sep + arch);
diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
index 3738f628b187..e51bedb59b38 100644
--- a/pkgs/build-support/cc-wrapper/default.nix
+++ b/pkgs/build-support/cc-wrapper/default.nix
@@ -470,6 +470,9 @@ stdenv.mkDerivation {
                       isGccArchSupported targetPlatform.gcc.tune) ''
       echo "-mtune=${targetPlatform.gcc.tune}" >> $out/nix-support/cc-cflags-before
     ''
+    + optionalString targetPlatform.isXtensa ''
+      echo "-mlongcalls" >> $out/nix-support/cc-cflags-before
+    ''
 
     # TODO: categorize these and figure out a better place for them
     + optionalString hostPlatform.isCygwin ''
diff --git a/pkgs/development/compilers/gcc/8/default.nix b/pkgs/development/compilers/gcc/8/default.nix
index 01deb2727b85..2f8e74a7a8e9 100644
--- a/pkgs/development/compilers/gcc/8/default.nix
+++ b/pkgs/development/compilers/gcc/8/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, targetPackages, fetchurl, fetchpatch, noSysDirs
+{ lib, stdenv, targetPackages, fetchurl, fetchFromGitHub, fetchpatch, noSysDirs
 , langC ? true, langCC ? true, langFortran ? false
 , langObjC ? stdenv.targetPlatform.isDarwin
 , langObjCpp ? stdenv.targetPlatform.isDarwin
@@ -16,6 +16,7 @@
 , enableLTO ? true
 , texinfo ? null
 , perl ? null # optional, for texi2pod (then pod2man)
+, flex
 , gmp, mpfr, libmpc, gettext, which, patchelf
 , libelf                      # optional, for link-time optimizations (LTO)
 , isl ? null # optional, for the Graphite optimization framework.
@@ -32,6 +33,7 @@
 , gnused ? null
 , cloog # unused; just for compat with gcc4, as we override the parameter on some places
 , buildPackages
+, espressifXtensaOverlays
 }:
 
 # LTO needs libelf and zlib.
@@ -88,7 +90,12 @@ stdenv.mkDerivation ({
 
   builder = ../builder.sh;
 
-  src = fetchurl {
+  src = if stdenv.targetPlatform.isXtensa then fetchFromGitHub {
+    owner = "espressif";
+    repo = "gcc";
+    rev = "esp-2020r3";
+    sha256 = "0vq9qjqzi2mrvq3fkmrk6ipz628nnj091dbxqmd2ax860vyj4bmb";
+  } else fetchurl {
     url = "mirror://gcc/releases/gcc-${version}/gcc-${version}.tar.xz";
     sha256 = "0l7d4m9jx124xsk6xardchgy2k5j5l2b15q322k31f0va4d8826k";
   };
@@ -103,6 +110,10 @@ stdenv.mkDerivation ({
 
   hardeningDisable = [ "format" "pie" ];
 
+  ${if stdenv.targetPlatform.isXtensa then "prePatch" else null} = ''
+    cp -RT ${espressifXtensaOverlays targetPlatform}/gcc .
+  '';
+
   postPatch = ''
     configureScripts=$(find . -name configure)
     for configureScript in $configureScripts; do
@@ -156,7 +167,8 @@ stdenv.mkDerivation ({
 
   depsBuildBuild = [ buildPackages.stdenv.cc ];
   nativeBuildInputs = [ texinfo which gettext ]
-    ++ (optional (perl != null) perl);
+    ++ (optional (perl != null) perl)
+    ++ (optional targetPlatform.isXtensa flex);
 
   # For building runtime libs
   depsBuildTarget =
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
index 000000000000..a58f1e286af1
--- /dev/null
+++ b/pkgs/development/misc/espressif/xtensa-overlays.nix
@@ -0,0 +1,17 @@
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
+  variant =
+    if platform.parsed.vendor.name == "esp8266" then
+      "lx106"
+    else
+      platform.parsed.vendor.name;
+in
+  "${src}/xtensa_${variant}"
diff --git a/pkgs/development/misc/xtensa/newlib.nix b/pkgs/development/misc/xtensa/newlib.nix
new file mode 100644
index 000000000000..a9e857cbdee3
--- /dev/null
+++ b/pkgs/development/misc/xtensa/newlib.nix
@@ -0,0 +1,46 @@
+{ stdenv, texinfo, flex, bison, fetchFromGitHub, crossLibcStdenv, buildPackages, espressifXtensaOverlays }:
+
+crossLibcStdenv.mkDerivation {
+  pname = "newlib-esp32";
+  version = "unstable-2020-09-02";
+
+  src = fetchFromGitHub {
+    owner = "espressif";
+    repo = "newlib-esp32";
+    rev = "esp-2020r3";
+    sha256 = "1azk8wdx62xpf6jpbxnk21adryyf9airs1xrr0iyhnfm8lhbxir0";
+  };
+
+  depsBuildBuild = [ buildPackages.stdenv.cc ];
+
+  postPatch = ''
+    cp -RT ${espressifXtensaOverlays stdenv.targetPlatform}/newlib .
+  '';
+
+  # newlib expects CC to build for build platform, not host platform
+  preConfigure = ''
+    export CC=cc
+  '';
+
+  configurePlatforms = [ "build" "target" ];
+  configureFlags = [
+    "--host=${stdenv.buildPlatform.config}"
+
+    "--disable-newlib-supplied-syscalls"
+    "--disable-nls"
+    "--enable-newlib-io-long-long"
+    "--enable-newlib-register-fini"
+    "--enable-newlib-retargetable-locking"
+
+    "--disable-newlib-io-c99-formats"
+    "--enable-target-optspace"
+    "--enable-newlib-long-time_t"
+  ];
+
+  dontDisableStatic = true;
+
+  passthru = {
+    incdir = "/${stdenv.targetPlatform.config}/include";
+    libdir = "/${stdenv.targetPlatform.config}/lib";
+  };
+}
diff --git a/pkgs/development/tools/misc/binutils/default.nix b/pkgs/development/tools/misc/binutils/default.nix
index 0d7ff5a54656..e57b39ea7792 100644
--- a/pkgs/development/tools/misc/binutils/default.nix
+++ b/pkgs/development/tools/misc/binutils/default.nix
@@ -13,6 +13,7 @@ in
 , flex
 , texinfo
 , perl
+, espressifXtensaOverlays
 }:
 
 # configure silently disables ld.gold if it's unsupported,
@@ -27,7 +28,6 @@ assert gold -> execFormatIsELF stdenv.targetPlatform;
 let
   reuseLibs = enableShared && withAllTargets;
 
-  version = "2.35.2";
   basename = "binutils";
   # The targetPrefix prepended to binary names to allow multiple binuntils on the
   # PATH to both be usable.
@@ -39,6 +39,15 @@ let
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
+  version = "2.35.2";
   # HACK to ensure that we preserve source from bootstrap binutils to not rebuild LLVM
   normal-src = stdenv.__bootPackages.binutils-unwrapped.src or (fetchurl {
     url = "mirror://gnu/binutils/${basename}-${version}.tar.bz2";
@@ -46,11 +55,20 @@ let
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
+
+  ${if stdenv.targetPlatform.isXtensa then "prePatch" else null} = ''
+    cp -RT ${espressifXtensaOverlays stdenv.targetPlatform}/binutils .
+  '';
 
   patches = [
     # Make binutils output deterministic by default.
@@ -69,6 +87,7 @@ stdenv.mkDerivation {
     # cross-compiling.
     ./always-search-rpath.patch
 
+  ] ++ lib.optional (!(with stdenv.targetPlatform; isVc4 || isXtensa)) [
     # Fix quadratic slowdown in `strip` performance.
     # See #129467 and https://sourceware.org/bugzilla/show_bug.cgi?id=28058
     # Remove when we're on binutils > 2.36.1.
@@ -99,13 +118,9 @@ stdenv.mkDerivation {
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
+    ++ lib.optional stdenv.targetPlatform.isiOS autoreconfHook
+    ++ lib.optional (with stdenv.targetPlatform; isVc4 || isXtensa) flex;
   buildInputs = [ zlib gettext ];
 
   inherit noSysDirs;
@@ -161,7 +176,10 @@ stdenv.mkDerivation {
   ] ++ lib.optionals gold [
     "--enable-gold"
     "--enable-plugins"
-  ];
+  ]
+  # Git-based builds default to building both binutils and gdb at once. 
+  # TODO: enable unconditionally
+    ++ lib.optional stdenv.targetPlatform.isXtensa "--disable-gdb";
 
   doCheck = false; # fails
 
@@ -199,4 +217,4 @@ stdenv.mkDerivation {
        collision due to the ld/as wrappers/symlinks in the latter. */
     priority = 10;
   };
-}
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2189ee4ac55b..acfb84246b24 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11734,6 +11734,8 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) Security;
   });
 
+  espressifXtensaOverlays = callPackage ../development/misc/espressif/xtensa-overlays.nix { };
+
   apache-flex-sdk = callPackage ../development/compilers/apache-flex-sdk { };
 
   fasm = pkgsi686Linux.callPackage ../development/compilers/fasm {
@@ -11778,6 +11780,7 @@ with pkgs;
         if (with stdenv.targetPlatform; isVc4 || libc == "relibc") then 6
         else if (stdenv.targetPlatform.isAarch64 && stdenv.isDarwin) then 11
         else if stdenv.targetPlatform.isAarch64 then 9
+        else if stdenv.targetPlatform.isXtensa then 8
         else 10;
       numS = toString num;
     in {
@@ -13958,6 +13961,8 @@ with pkgs;
 
   or1k-newlib = callPackage ../development/misc/or1k/newlib.nix {};
 
+  xtensa-newlib = callPackage ../development/misc/xtensa/newlib.nix {};
+
   rappel = callPackage ../development/misc/rappel { };
 
   pharo-vms = callPackage ../development/pharo/vm { };
@@ -16662,6 +16667,7 @@ with pkgs;
     else if name == "newlib" && stdenv.targetPlatform.isMsp430 then targetPackages.msp430NewlibCross or msp430NewlibCross
     else if name == "newlib" && stdenv.targetPlatform.isVc4 then targetPackages.vc4-newlib or vc4-newlib
     else if name == "newlib" && stdenv.targetPlatform.isOr1k then targetPackages.or1k-newlib or or1k-newlib
+    else if name == "newlib" && stdenv.targetPlatform.isXtensa then targetPackages.xtensa-newlib or xtensa-newlib
     else if name == "newlib" then targetPackages.newlibCross or newlibCross
     else if name == "newlib-nano" then targetPackages.newlib-nanoCross or newlib-nanoCross
     else if name == "musl" then targetPackages.muslCross or muslCross
diff --git a/pkgs/top-level/release-cross.nix b/pkgs/top-level/release-cross.nix
index 205558d666a1..7958407c4ce4 100644
--- a/pkgs/top-level/release-cross.nix
+++ b/pkgs/top-level/release-cross.nix
@@ -191,6 +191,9 @@ in
   armhf-embedded = mapTestOnCross lib.systems.examples.armhf-embedded embedded;
   aarch64-embedded = mapTestOnCross lib.systems.examples.aarch64-embedded embedded;
   aarch64be-embedded = mapTestOnCross lib.systems.examples.aarch64be-embedded embedded;
+  esp8266 = mapTestOnCross lib.systems.examples.esp8266 embedded;
+  esp32 = mapTestOnCross lib.systems.examples.esp32 embedded;
+  esp32s2 = mapTestOnCross lib.systems.examples.esp32s2 embedded;
   powerpc-embedded = mapTestOnCross lib.systems.examples.ppc-embedded embedded;
   powerpcle-embedded = mapTestOnCross lib.systems.examples.ppcle-embedded embedded;
   i686-embedded = mapTestOnCross lib.systems.examples.i686-embedded embedded;
