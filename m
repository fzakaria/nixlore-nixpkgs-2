From: "Guanpeng Xu" <herberteuler@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/13] mathematica: resolve review comments in #172136
Date: Mon, 09 May 2022 06:41:55 +0000
Message-ID: <172136.patch.dc3573d134b6@nixpkgs.nixlore.dev>
In-Reply-To: <172136@nixpkgs.nixlore.dev>
References: <172136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172136/commits/dc3573d134b640c5f6d94444b06cccfbfb6ef6de
X-GitHub-Login: herberteuler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/math/mathematica/10.nix           |  11 +-
 .../science/math/mathematica/11.nix           |   1 -
 .../science/math/mathematica/9.nix            |  10 +-
 .../science/math/mathematica/default.nix      | 118 ++----------------
 .../science/math/mathematica/generic.nix      |   1 -
 .../science/math/mathematica/versions.nix     |   3 +-
 pkgs/top-level/all-packages.nix               |   7 +-
 7 files changed, 24 insertions(+), 127 deletions(-)

diff --git a/pkgs/applications/science/math/mathematica/10.nix b/pkgs/applications/science/math/mathematica/10.nix
index 52867a8ee4dd..940d842b1c02 100644
--- a/pkgs/applications/science/math/mathematica/10.nix
+++ b/pkgs/applications/science/math/mathematica/10.nix
@@ -2,7 +2,7 @@
 , coreutils
 , patchelf
 , requireFile
-, src, version
+, meta, src, version
 , alsa-lib
 , fontconfig
 , freetype
@@ -15,7 +15,6 @@
 , xorg
 , libxml2
 , libuuid
-, ...
 }:
 
 let
@@ -26,7 +25,7 @@ let
       throw "Mathematica requires i686-linux or x86_64 linux";
 in
 stdenv.mkDerivation rec {
-  inherit src version;
+  inherit meta src version;
 
   pname = "mathematica";
 
@@ -119,10 +118,4 @@ stdenv.mkDerivation rec {
 
   # we did this in prefixup already
   dontPatchELF = true;
-
-  meta = {
-    description = "Wolfram Mathematica computational software system";
-    homepage = "http://www.wolfram.com/mathematica/";
-    license = lib.licenses.unfree;
-  };
 }
diff --git a/pkgs/applications/science/math/mathematica/11.nix b/pkgs/applications/science/math/mathematica/11.nix
index 02bb49902d4a..ee232743276e 100644
--- a/pkgs/applications/science/math/mathematica/11.nix
+++ b/pkgs/applications/science/math/mathematica/11.nix
@@ -25,7 +25,6 @@
 , lang ? "en"
 , libGL
 , libGLU
-, ...
 }:
 
 stdenv.mkDerivation rec {
diff --git a/pkgs/applications/science/math/mathematica/9.nix b/pkgs/applications/science/math/mathematica/9.nix
index c8e2fd2573be..227e55d99b76 100644
--- a/pkgs/applications/science/math/mathematica/9.nix
+++ b/pkgs/applications/science/math/mathematica/9.nix
@@ -1,5 +1,6 @@
 { lib
 , stdenv
+, meta
 , src
 , version
 , coreutils
@@ -15,7 +16,6 @@
 , openssl
 , unixODBC
 , xorg
-, ...
 }:
 
 let
@@ -26,7 +26,7 @@ let
       throw "Mathematica requires i686-linux or x86_64 linux";
 in
 stdenv.mkDerivation rec {
-  inherit src version;
+  inherit meta src version;
   pname = "mathematica";
 
   buildInputs = [
@@ -107,10 +107,4 @@ stdenv.mkDerivation rec {
 
   # we did this in prefixup already
   dontPatchELF = true;
-
-  meta = {
-    description = "Wolfram Mathematica computational software system";
-    homepage = "http://www.wolfram.com/mathematica/";
-    license = lib.licenses.unfree;
-  };
 }
diff --git a/pkgs/applications/science/math/mathematica/default.nix b/pkgs/applications/science/math/mathematica/default.nix
index c5eb6b06a514..8496b1ce068e 100644
--- a/pkgs/applications/science/math/mathematica/default.nix
+++ b/pkgs/applications/science/math/mathematica/default.nix
@@ -1,58 +1,15 @@
-{ addOpenGLRunpath
-, autoPatchelfHook
-, callPackage
+{ callPackage
 , lib
-, lndir
-, makeWrapper
-, patchelf
-, requireFile
-, runCommand
-, stdenv
-# required packages
-, alsa-lib
-, coreutils
-, cups
-, dbus
-, flite
-, fontconfig
-, freetype
-, gcc
-, gcc-unwrapped
-, glib
-, gmpxx
-, keyutils
-, libGL
-, libGLU
-, libpcap
-, libtins
-, libuuid
-, libxkbcommon
-, libxml2
-, llvmPackages_12
-, matio
-, mpfr
-, ncurses
-, opencv2
-, opencv4
-, openjdk11
-, openssl
-, pciutils
-, tre
-, unixODBC
-, xkeyboard_config
-, xorg
-, zlib
-# settings and optional packages
 , cudaSupport ? false
 , cudaPackages ? null
 , lang ? "en"
 , version ? null
 }:
 
-let versions = import ./versions.nix { inherit lib requireFile; };
+let versions = callPackage ./versions.nix { };
 
     matching-versions =
-      with lib; sort compareVersions (filter
+      lib.sort compareVersions (lib.filter
         (v: v.lang == lang
             && (if version == null then true else isMatching v.version version))
         versions);
@@ -63,9 +20,16 @@ let versions = import ./versions.nix { inherit lib requireFile; };
                   + " version=${version} and language=${lang}")
       else lib.head matching-versions;
 
-    drv-name = ./. + "/${lib.versions.major found-version.version}.nix";
+    specific-drv = ./. + "/(lib.versions.major found-version.version).nix";
 
-    real-drv = if lib.pathExists drv-name then drv-name else ./generic.nix;
+    real-drv = if lib.pathExists specific-drv
+               then specific-drv
+               else ./generic.nix;
+
+    compareVersions = v1: v2:
+      let a = lib.versions.major v1.version;
+          b = lib.versions.major v2.version;
+      in lib.toInt a > lib.toInt b;
 
     isMatching = v1: v2:
       let as = lib.versions.splitVersion v1;
@@ -73,71 +37,15 @@ let versions = import ./versions.nix { inherit lib requireFile; };
           n  = lib.min (lib.length as) (lib.length bs);
       in lib.take n as == lib.take n bs;
 
-    compareVersions = v1: v2:
-      let a = lib.versions.major v1.version;
-          b = lib.versions.major v2.version;
-      in lib.toInt a > lib.toInt b;
-
 in
 
-import real-drv {
-
-  inherit
-    addOpenGLRunpath
-    autoPatchelfHook
-    callPackage
-    lib
-    lndir
-    makeWrapper
-    patchelf
-    requireFile
-    runCommand
-    stdenv;
-
-  inherit
-    alsa-lib
-    coreutils
-    cups
-    dbus
-    flite
-    fontconfig
-    freetype
-    gcc
-    gcc-unwrapped
-    glib
-    gmpxx
-    keyutils
-    libGL
-    libGLU
-    libpcap
-    libtins
-    libuuid
-    libxkbcommon
-    libxml2
-    llvmPackages_12
-    matio
-    mpfr
-    ncurses
-    opencv2
-    opencv4
-    openjdk11
-    openssl
-    pciutils
-    tre
-    unixODBC
-    xkeyboard_config
-    xorg
-    zlib;
-
+callPackage real-drv {
   inherit cudaSupport cudaPackages;
-
   inherit (found-version) version lang src;
-
   name = ("mathematica"
           + lib.optionalString cudaSupport "-cuda"
           + "-${found-version.version}"
           + lib.optionalString (lang != "en") "-${lang}");
-
   meta = with lib; {
     description = "Wolfram Mathematica computational software system";
     homepage = "http://www.wolfram.com/mathematica/";
diff --git a/pkgs/applications/science/math/mathematica/generic.nix b/pkgs/applications/science/math/mathematica/generic.nix
index 510cbb9d31e2..361ad582e038 100644
--- a/pkgs/applications/science/math/mathematica/generic.nix
+++ b/pkgs/applications/science/math/mathematica/generic.nix
@@ -43,7 +43,6 @@
 , lang ? "en"
 , cudaSupport ? false
 , cudaPackages ? null
-, ...
 }:
 
 let cudatoolkit = cudaPackages.cudatoolkit;
diff --git a/pkgs/applications/science/math/mathematica/versions.nix b/pkgs/applications/science/math/mathematica/versions.nix
index 7995d33e6980..61b0f82133d0 100644
--- a/pkgs/applications/science/math/mathematica/versions.nix
+++ b/pkgs/applications/science/math/mathematica/versions.nix
@@ -1,6 +1,5 @@
 { lib, requireFile }:
 
-with lib;
 let versions = [
   {
     version = "13.0.1";
@@ -90,7 +89,7 @@ let versions = [
 
 in
 
-flip map versions ({ version, lang, language, sha256, installer }: {
+lib.flip map versions ({ version, lang, language, sha256, installer }: {
   inherit version lang;
   src = requireFile {
     name = installer;
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 96ac776b17d8..063ec27cee66 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -32926,18 +32926,23 @@ with pkgs;
   magma = callPackage ../development/libraries/science/math/magma { };
   clmagma = callPackage ../development/libraries/science/math/clmagma { };
 
-  mathematica = callPackage ../applications/science/math/mathematica { };
+  mathematica = callPackage ../applications/science/math/mathematica {
+    inherit callPackage;
+  };
 
   mathematica-cuda = callPackage ../applications/science/math/mathematica {
+    inherit callPackage;
     cudaSupport = true;
     cudaPackages = cudaPackages;
   };
 
   mathematica9 = callPackage ../applications/science/math/mathematica {
+    inherit callPackage;
     version = "9";
   };
 
   mathematica10 = callPackage ../applications/science/math/mathematica {
+    inherit callPackage;
     version = "10";
   };
 
