From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cr16: add cross-compile support
Date: Thu, 29 Oct 2020 13:58:12 +0000
Message-ID: <102049.patch.d6d9fa7e059b@nixpkgs.nixlore.dev>
In-Reply-To: <102049@nixpkgs.nixlore.dev>
References: <102049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102049/commits/d6d9fa7e059bd47a7cb31c559399673a06db9422
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/systems/doubles.nix                       |  3 +-
 lib/systems/examples.nix                      |  5 +++
 lib/systems/inspect.nix                       |  1 +
 lib/systems/parse.nix                         |  1 +
 .../bintools-wrapper/default.nix              |  1 +
 pkgs/development/misc/cr16/newlib.nix         | 36 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  6 +++-
 7 files changed, 51 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/development/misc/cr16/newlib.nix

diff --git a/lib/systems/doubles.nix b/lib/systems/doubles.nix
index 61ba7dad7cc7..07727d91583b 100644
--- a/lib/systems/doubles.nix
+++ b/lib/systems/doubles.nix
@@ -39,7 +39,7 @@ let
 
     # none
     "aarch64-none" "arm-none" "armv6l-none" "avr-none" "i686-none" "msp430-none"
-    "or1k-none" "powerpc-none" "riscv32-none" "riscv64-none" "vc4-none"
+    "or1k-none" "powerpc-none" "riscv32-none" "riscv64-none" "vc4-none" "cr16-none"
     "x86_64-none"
 
     # OpenBSD
@@ -74,6 +74,7 @@ in {
   riscv         = filterDoubles predicates.isRiscV;
   vc4           = filterDoubles predicates.isVc4;
   or1k          = filterDoubles predicates.isOr1k;
+  cr16          = filterDoubles predicates.isCr16;
   js            = filterDoubles predicates.isJavaScript;
 
   bigEndian     = filterDoubles predicates.isBigEndian;
diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
index 6a8f4e091aae..9264886fb6ef 100644
--- a/lib/systems/examples.nix
+++ b/lib/systems/examples.nix
@@ -134,6 +134,11 @@ rec {
     config = "avr";
   };
 
+  cr16 = {
+    config = "cr16-elf";
+    libc = "newlib";
+  };
+
   vc4 = {
     config = "vc4-elf";
     libc = "newlib";
diff --git a/lib/systems/inspect.nix b/lib/systems/inspect.nix
index d2b7271210cd..79c9feae7711 100644
--- a/lib/systems/inspect.nix
+++ b/lib/systems/inspect.nix
@@ -23,6 +23,7 @@ rec {
     isWasm         = { cpu = { family = "wasm"; }; };
     isMsp430       = { cpu = { family = "msp430"; }; };
     isVc4          = { cpu = { family = "vc4"; }; };
+    isCr16         = { cpu = { family = "cr16"; }; };
     isAvr          = { cpu = { family = "avr"; }; };
     isAlpha        = { cpu = { family = "alpha"; }; };
     isOr1k         = { cpu = { family = "or1k"; }; };
diff --git a/lib/systems/parse.nix b/lib/systems/parse.nix
index 2b789fd8ecb3..fc715caca072 100644
--- a/lib/systems/parse.nix
+++ b/lib/systems/parse.nix
@@ -115,6 +115,7 @@ rec {
     avr      = { bits = 8; family = "avr"; };
 
     vc4      = { bits = 32; significantByte = littleEndian; family = "vc4"; };
+    cr16     = { bits = 16; significantByte = littleEndian; family = "cr16"; };
 
     or1k     = { bits = 32; significantByte = bigEndian; family = "or1k"; };
 
diff --git a/pkgs/build-support/bintools-wrapper/default.nix b/pkgs/build-support/bintools-wrapper/default.nix
index 5d2f2f977a70..f0dc1cfaec86 100644
--- a/pkgs/build-support/bintools-wrapper/default.nix
+++ b/pkgs/build-support/bintools-wrapper/default.nix
@@ -209,6 +209,7 @@ stdenv.mkDerivation {
       else if targetPlatform.isVc4 then "vc4"
       else if targetPlatform.isOr1k then "or1k"
       else if targetPlatform.isRiscV then "lriscv"
+      else if targetPlatform.isCr16 then "cr16"
       else throw "unknown emulation for platform: ${targetPlatform.config}";
     in if targetPlatform.useLLVM or false then ""
        else targetPlatform.bfdEmulation or (fmt + sep + arch);
diff --git a/pkgs/development/misc/cr16/newlib.nix b/pkgs/development/misc/cr16/newlib.nix
new file mode 100644
index 000000000000..d98fd310e533
--- /dev/null
+++ b/pkgs/development/misc/cr16/newlib.nix
@@ -0,0 +1,36 @@
+{ stdenv, fetchurl, texinfo, flex, bison, crossLibcStdenv, buildPackages }:
+
+let version = "2.0.0";
+in
+
+crossLibcStdenv.mkDerivation {
+  pname = "newlib";
+  inherit version;
+  src = fetchurl {
+    url = "ftp://sourceware.org/pub/newlib/newlib-${version}.tar.gz";
+    sha256 = "12idyyd7dmn01z44f3j44k89dmyw7ms2ka0s48xpqpij568rxhj9";
+  };
+
+  nativeBuildInputs = [ texinfo flex bison ];
+  depsBuildBuild = [ buildPackages.stdenv.cc ];
+
+  # newlib expects CC to build for build platform, not host platform
+  preConfigure = ''
+    export CC=cc
+  '';
+
+  configurePlatforms = [ "target" ];
+  configureFlags = [
+    "--host=${stdenv.buildPlatform.config}"
+    "--disable-multilib"
+    "--disable-shared"
+  ];
+
+  enableParallelBuilding = true;
+  dontStrip = true;
+
+  passthru = {
+    incdir = "/${stdenv.targetPlatform.config}/include";
+    libdir = "/${stdenv.targetPlatform.config}/lib";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 066abf31ea47..d89bbac48bce 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10853,7 +10853,7 @@ in
 
   inherit (let
       num =
-        if (with stdenv.targetPlatform; isVc4 || libc == "relibc") then 6
+        if (with stdenv.targetPlatform; isVc4 || isCr16 || libc == "relibc") then 6
         else if (stdenv.targetPlatform.isAarch64 && stdenv.isDarwin) then 11
         else if stdenv.targetPlatform.isAarch64 then 9
         else 10;
@@ -12926,6 +12926,9 @@ in
   mspdebug = callPackage ../development/misc/msp430/mspdebug.nix { };
 
   vc4-newlib = callPackage ../development/misc/vc4/newlib.nix {};
+
+  cr16-newlib = callPackage ../development/misc/cr16/newlib.nix { };
+
   resim = callPackage ../misc/emulators/resim {};
 
   or1k-newlib = callPackage ../development/misc/or1k/newlib.nix {};
@@ -15428,6 +15431,7 @@ in
     else if name == "newlib" && stdenv.targetPlatform.isMsp430 then targetPackages.msp430NewlibCross or msp430NewlibCross
     else if name == "newlib" && stdenv.targetPlatform.isVc4 then targetPackages.vc4-newlib or vc4-newlib
     else if name == "newlib" && stdenv.targetPlatform.isOr1k then targetPackages.or1k-newlib or or1k-newlib
+    else if name == "newlib" && stdenv.targetPlatform.isCr16 then targetPackages.cr16-newlib or cr16-newlib
     else if name == "newlib" then targetPackages.newlibCross or newlibCross
     else if name == "musl" then targetPackages.muslCross or muslCross
     else if name == "msvcrt" then targetPackages.windows.mingw_w64 or windows.mingw_w64
