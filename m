From: "huantian" <davidtianli@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treewide: replace manual unpacking code with dpkg (WIP)
Date: Thu, 25 May 2023 20:00:53 +0000
Message-ID: <234055.patch.009d9e0ed59d@nixpkgs.nixlore.dev>
In-Reply-To: <234055@nixpkgs.nixlore.dev>
References: <234055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234055/commits/009d9e0ed59d32e0fb2cbbe0c3baec9420277945
X-GitHub-Login: huantianad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/raid/hpsa.nix           |  2 --
 .../audio/bitwig-studio/bitwig-studio1.nix     |  2 --
 .../audio/bitwig-studio/bitwig-studio3.nix     |  5 -----
 .../audio/bitwig-studio/bitwig-studio4.nix     |  5 -----
 pkgs/applications/audio/headset/default.nix    |  2 --
 pkgs/applications/audio/tidal-hifi/default.nix |  2 --
 .../applications/audio/tonelib-gfx/default.nix |  2 --
 .../applications/audio/tonelib-jam/default.nix |  2 --
 .../audio/tonelib-metal/default.nix            |  2 --
 .../audio/tonelib-noisereducer/default.nix     |  2 --
 .../audio/tonelib-zoom/default.nix             |  2 --
 .../audio/yesplaymusic/default.nix             |  5 +----
 .../blockchains/bisq-desktop/default.nix       |  4 ----
 .../blockchains/terra-station/default.nix      |  6 +-----
 pkgs/applications/editors/atom/default.nix     |  7 ++-----
 pkgs/applications/editors/bluej/default.nix    | 18 ++----------------
 .../applications/editors/greenfoot/default.nix |  9 ++-------
 .../graphics/figma-linux/default.nix           |  4 ----
 .../graphics/odafileconverter/default.nix      |  5 -----
 pkgs/applications/graphics/pencil/default.nix  | 10 ++--------
 .../applications/graphics/pixeluvo/default.nix |  4 ----
 .../graphics/sane/backends/brscan4/default.nix |  9 ++-------
 .../sane/backends/brscan4/udev_rules_type1.nix |  7 ++-----
 .../graphics/sane/backends/brscan5/default.nix |  9 ++-------
 pkgs/applications/misc/binance/default.nix     |  4 ----
 .../misc/googleearth-pro/default.nix           |  6 ------
 .../misc/holochain-launcher/default.nix        |  2 --
 pkgs/applications/misc/ideamaker/default.nix   |  6 ------
 .../applications/misc/join-desktop/default.nix |  2 --
 pkgs/applications/misc/keeweb/default.nix      |  5 +----
 pkgs/applications/misc/koreader/default.nix    |  1 -
 pkgs/applications/misc/parsec/bin.nix          |  8 --------
 .../applications/misc/pdfsam-basic/default.nix |  9 ++-------
 pkgs/applications/misc/pdfstudio/common.nix    |  1 -
 .../misc/polar-bookshelf/default.nix           |  2 --
 .../misc/polar-bookshelf1/default.nix          |  4 ----
 pkgs/applications/misc/rescuetime/default.nix  |  5 -----
 .../applications/misc/signumone-ks/default.nix |  4 ----
 pkgs/applications/misc/simplenote/default.nix  |  2 --
 pkgs/applications/misc/thedesk/default.nix     |  4 ----
 pkgs/applications/misc/upwork/default.nix      |  4 ----
 .../networking/appgate-sdp/default.nix         |  7 ++-----
 .../networking/breitbandmessung/default.nix    |  2 --
 .../networking/browsers/brave/default.nix      |  2 --
 .../networking/browsers/opera/default.nix      |  2 --
 .../networking/browsers/vivaldi/default.nix    |  9 ++-------
 .../browsers/vivaldi/ffmpeg-codecs.nix         |  6 +-----
 .../browsers/yandex-browser/default.nix        | 16 +++++++---------
 48 files changed, 31 insertions(+), 207 deletions(-)

diff --git a/nixos/modules/hardware/raid/hpsa.nix b/nixos/modules/hardware/raid/hpsa.nix
index 2934cd19a8c1..b82f69102c77 100644
--- a/nixos/modules/hardware/raid/hpsa.nix
+++ b/nixos/modules/hardware/raid/hpsa.nix
@@ -17,8 +17,6 @@ let
 
     nativeBuildInputs = [ pkgs.dpkg ];
 
-    unpackPhase = "dpkg -x $src ./";
-
     installPhase = ''
       mkdir -p $out/bin $out/share/doc $out/share/man
       mv opt/hp/hpssacli/bld/{hpssascripting,hprmstr,hpssacli} $out/bin/
diff --git a/pkgs/applications/audio/bitwig-studio/bitwig-studio1.nix b/pkgs/applications/audio/bitwig-studio/bitwig-studio1.nix
index d803b09c198b..f9b6056ef86b 100644
--- a/pkgs/applications/audio/bitwig-studio/bitwig-studio1.nix
+++ b/pkgs/applications/audio/bitwig-studio/bitwig-studio1.nix
@@ -16,8 +16,6 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ dpkg makeWrapper autoPatchelfHook wrapGAppsHook ];
 
-  unpackCmd = "mkdir root ; dpkg-deb -x $curSrc root";
-
   dontBuild    = true;
   dontWrapGApps = true; # we only want $gappsWrapperArgs here
 
diff --git a/pkgs/applications/audio/bitwig-studio/bitwig-studio3.nix b/pkgs/applications/audio/bitwig-studio/bitwig-studio3.nix
index 5eb94f8445e0..2694daebf415 100644
--- a/pkgs/applications/audio/bitwig-studio/bitwig-studio3.nix
+++ b/pkgs/applications/audio/bitwig-studio/bitwig-studio3.nix
@@ -15,11 +15,6 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ dpkg makeWrapper wrapGAppsHook ];
 
-  unpackCmd = ''
-    mkdir -p root
-    dpkg-deb -x $curSrc root
-  '';
-
   dontBuild = true;
   dontWrapGApps = true; # we only want $gappsWrapperArgs here
 
diff --git a/pkgs/applications/audio/bitwig-studio/bitwig-studio4.nix b/pkgs/applications/audio/bitwig-studio/bitwig-studio4.nix
index 9d4da6407461..4a432fe582da 100644
--- a/pkgs/applications/audio/bitwig-studio/bitwig-studio4.nix
+++ b/pkgs/applications/audio/bitwig-studio/bitwig-studio4.nix
@@ -33,11 +33,6 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ dpkg makeWrapper wrapGAppsHook ];
 
-  unpackCmd = ''
-    mkdir -p root
-    dpkg-deb -x $curSrc root
-  '';
-
   dontBuild = true;
   dontWrapGApps = true; # we only want $gappsWrapperArgs here
 
diff --git a/pkgs/applications/audio/headset/default.nix b/pkgs/applications/audio/headset/default.nix
index 336d0d391a31..dc0a25cd06d7 100644
--- a/pkgs/applications/audio/headset/default.nix
+++ b/pkgs/applications/audio/headset/default.nix
@@ -20,8 +20,6 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ makeWrapper dpkg ];
 
-  unpackPhase = "dpkg-deb --fsys-tarfile $src | tar -x --no-same-permissions --no-same-owner";
-
   installPhase = ''
     runHook preInstall
 
diff --git a/pkgs/applications/audio/tidal-hifi/default.nix b/pkgs/applications/audio/tidal-hifi/default.nix
index f3a16e89df82..0df35e255f86 100644
--- a/pkgs/applications/audio/tidal-hifi/default.nix
+++ b/pkgs/applications/audio/tidal-hifi/default.nix
@@ -89,8 +89,6 @@ stdenv.mkDerivation rec {
   runtimeDependencies =
     [ (lib.getLib systemd) libnotify libdbusmenu xdg-utils ];
 
-  unpackPhase = "dpkg-deb -x $src .";
-
   installPhase = ''
     runHook preInstall
 
diff --git a/pkgs/applications/audio/tonelib-gfx/default.nix b/pkgs/applications/audio/tonelib-gfx/default.nix
index e875b8085534..6c9e55509437 100644
--- a/pkgs/applications/audio/tonelib-gfx/default.nix
+++ b/pkgs/applications/audio/tonelib-gfx/default.nix
@@ -41,8 +41,6 @@ stdenv.mkDerivation rec {
     libjack2
   ];
 
-  unpackCmd = "dpkg -x $curSrc source";
-
   installPhase = ''
     mv usr $out
     substituteInPlace $out/share/applications/ToneLib-GFX.desktop --replace /usr/ $out/
diff --git a/pkgs/applications/audio/tonelib-jam/default.nix b/pkgs/applications/audio/tonelib-jam/default.nix
index 3376ae8ca10f..e93dd05cd87c 100644
--- a/pkgs/applications/audio/tonelib-jam/default.nix
+++ b/pkgs/applications/audio/tonelib-jam/default.nix
@@ -44,8 +44,6 @@ stdenv.mkDerivation rec {
     libjack2
   ];
 
-  unpackCmd = "dpkg -x $curSrc source";
-
   installPhase = ''
     mv usr $out
     substituteInPlace $out/share/applications/ToneLib-Jam.desktop --replace /usr/ $out/
diff --git a/pkgs/applications/audio/tonelib-metal/default.nix b/pkgs/applications/audio/tonelib-metal/default.nix
index df6890d65da3..5f91eb694e81 100644
--- a/pkgs/applications/audio/tonelib-metal/default.nix
+++ b/pkgs/applications/audio/tonelib-metal/default.nix
@@ -43,8 +43,6 @@ stdenv.mkDerivation rec {
     libjack2
   ];
 
-  unpackCmd = "dpkg -x $curSrc source";
-
   installPhase = ''
     mv usr $out
     substituteInPlace $out/share/applications/ToneLib-Metal.desktop --replace /usr/ $out/
diff --git a/pkgs/applications/audio/tonelib-noisereducer/default.nix b/pkgs/applications/audio/tonelib-noisereducer/default.nix
index 20dbe8c19dff..343a1e3337af 100644
--- a/pkgs/applications/audio/tonelib-noisereducer/default.nix
+++ b/pkgs/applications/audio/tonelib-noisereducer/default.nix
@@ -43,8 +43,6 @@ stdenv.mkDerivation rec {
     libjack2
   ];
 
-  unpackCmd = "dpkg -x $curSrc source";
-
   installPhase = ''
     mv usr $out
  '';
diff --git a/pkgs/applications/audio/tonelib-zoom/default.nix b/pkgs/applications/audio/tonelib-zoom/default.nix
index 74fe8645acf3..39eb587a63e5 100644
--- a/pkgs/applications/audio/tonelib-zoom/default.nix
+++ b/pkgs/applications/audio/tonelib-zoom/default.nix
@@ -46,8 +46,6 @@ stdenv.mkDerivation rec {
     libjack2
   ];
 
-  unpackCmd = "dpkg -x $curSrc source";
-
   installPhase = ''
     mv usr $out
     substituteInPlace $out/share/applications/ToneLib-Zoom.desktop --replace /usr/ $out/
diff --git a/pkgs/applications/audio/yesplaymusic/default.nix b/pkgs/applications/audio/yesplaymusic/default.nix
index aee0d1d192fe..9b5733296b1d 100644
--- a/pkgs/applications/audio/yesplaymusic/default.nix
+++ b/pkgs/applications/audio/yesplaymusic/default.nix
@@ -91,6 +91,7 @@ else stdenv.mkDerivation {
     autoPatchelfHook
     wrapGAppsHook
     makeWrapper
+    dpkg
   ];
 
   buildInputs = libraries;
@@ -99,10 +100,6 @@ else stdenv.mkDerivation {
     (lib.getLib systemd)
   ];
 
-  unpackPhase = ''
-    ${dpkg}/bin/dpkg-deb -x $src .
-  '';
-
   installPhase = ''
     runHook preInstall
 
diff --git a/pkgs/applications/blockchains/bisq-desktop/default.nix b/pkgs/applications/blockchains/bisq-desktop/default.nix
index 36bc0ebfb883..4bbf5047e27e 100644
--- a/pkgs/applications/blockchains/bisq-desktop/default.nix
+++ b/pkgs/applications/blockchains/bisq-desktop/default.nix
@@ -54,10 +54,6 @@ stdenv.mkDerivation rec {
     })
   ];
 
-  unpackPhase = ''
-    dpkg -x $src .
-  '';
-
   buildPhase = ''
     # Replace the embedded Tor binary (which is in a Tar archive)
     # with one from Nixpkgs.
diff --git a/pkgs/applications/blockchains/terra-station/default.nix b/pkgs/applications/blockchains/terra-station/default.nix
index 7b82f2658a1c..c77754e29d26 100644
--- a/pkgs/applications/blockchains/terra-station/default.nix
+++ b/pkgs/applications/blockchains/terra-station/default.nix
@@ -32,15 +32,11 @@ stdenv.mkDerivation rec {
     inherit sha256;
   };
 
-  nativeBuildInputs = [ makeWrapper ];
+  nativeBuildInputs = [ makeWrapper dpkg ];
 
   dontConfigure = true;
   dontBuild = true;
 
-  unpackPhase = ''
-    ${dpkg}/bin/dpkg-deb -x $src .
-  '';
-
   installPhase = ''
     runHook preInstall
 
diff --git a/pkgs/applications/editors/atom/default.nix b/pkgs/applications/editors/atom/default.nix
index 29c4bb6c884c..d52303b30b7f 100644
--- a/pkgs/applications/editors/atom/default.nix
+++ b/pkgs/applications/editors/atom/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, pkgs, fetchurl, wrapGAppsHook, glib, gtk3, atomEnv }:
+{ lib, stdenv, pkgs, fetchurl, wrapGAppsHook, dpkg, glib, gtk3, atomEnv }:
 
 let
   versions = {
@@ -30,6 +30,7 @@ let
 
     nativeBuildInputs = [
       wrapGAppsHook  # Fix error: GLib-GIO-ERROR **: No GSettings schemas are installed on the system
+      dpkg
     ];
 
     buildInputs = [
@@ -39,10 +40,6 @@ let
     dontBuild = true;
     dontConfigure = true;
 
-    unpackPhase = ''
-      ar p $src data.tar.xz | tar xJ ./usr/
-    '';
-
     installPhase = ''
       runHook preInstall
 
diff --git a/pkgs/applications/editors/bluej/default.nix b/pkgs/applications/editors/bluej/default.nix
index 511928d14353..b50702b6d126 100644
--- a/pkgs/applications/editors/bluej/default.nix
+++ b/pkgs/applications/editors/bluej/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl, openjdk, glib, wrapGAppsHook }:
+{ lib, stdenv, fetchurl, openjdk, glib, wrapGAppsHook, dpkg }:
 
 stdenv.mkDerivation rec {
   pname = "bluej";
@@ -12,23 +12,9 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-tOb15wU9OjUt0D8l/JkaGYj84L7HV4FUnQQB5cRAxG0=";
   };
 
-  nativeBuildInputs = [ wrapGAppsHook ];
+  nativeBuildInputs = [ wrapGAppsHook dpkg ];
   buildInputs = [ glib ];
 
-  sourceRoot = ".";
-
-  preUnpack = ''
-    unpackCmdHooks+=(_tryDebData)
-    _tryDebData() {
-      if ! [[ "$1" =~ \.deb$ ]]; then return 1; fi
-      ar xf "$1"
-      if ! [[ -e data.tar.xz ]]; then return 1; fi
-      unpackFile data.tar.xz
-    }
-  '';
-
-  dontWrapGApps = true;
-
   installPhase = ''
     runHook preInstall
 
diff --git a/pkgs/applications/editors/greenfoot/default.nix b/pkgs/applications/editors/greenfoot/default.nix
index f7dc988de153..d8f23f10a801 100644
--- a/pkgs/applications/editors/greenfoot/default.nix
+++ b/pkgs/applications/editors/greenfoot/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl, makeWrapper, jdk }:
+{ lib, stdenv, fetchurl, makeWrapper, dpkg, jdk }:
 
 stdenv.mkDerivation rec {
   pname = "greenfoot";
@@ -11,12 +11,7 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-wGgKDsA/2luw+Nzs9dWb/HRHMx/0S0CFfoI53OCzxug=";
   };
 
-  nativeBuildInputs = [ makeWrapper ];
-
-  unpackPhase = ''
-    ar xf $src
-    tar xf data.tar.xz
-  '';
+  nativeBuildInputs = [ makeWrapper dpkg ];
 
   installPhase = ''
     mkdir -p $out
diff --git a/pkgs/applications/graphics/figma-linux/default.nix b/pkgs/applications/graphics/figma-linux/default.nix
index 1afc65ea0fc1..f05c5305d03e 100644
--- a/pkgs/applications/graphics/figma-linux/default.nix
+++ b/pkgs/applications/graphics/figma-linux/default.nix
@@ -47,10 +47,6 @@ stdenv.mkDerivation rec {
 
   runtimeDependencies = with pkgs; [ eudev ];
 
-  unpackCmd = "dpkg -x $src .";
-
-  sourceRoot = ".";
-
   installPhase = ''
     runHook preInstall
 
diff --git a/pkgs/applications/graphics/odafileconverter/default.nix b/pkgs/applications/graphics/odafileconverter/default.nix
index 3a089febc3df..9b5a6a1b0d08 100644
--- a/pkgs/applications/graphics/odafileconverter/default.nix
+++ b/pkgs/applications/graphics/odafileconverter/default.nix
@@ -18,11 +18,6 @@ in mkDerivation {
     sha256 = "10027a3ab18efd04ca75aa699ff550eca3bdfe6f7084460d3c00001bffb50070";
   };
 
-  unpackPhase = ''
-    dpkg -x $src oda_unpacked
-    sourceRoot=$PWD/oda_unpacked
-  '';
-
   installPhase = ''
     mkdir -p $out/bin $out/lib
     cp -vr $sourceRoot/usr/bin/ODAFileConverter_${version} $out/libexec
diff --git a/pkgs/applications/graphics/pencil/default.nix b/pkgs/applications/graphics/pencil/default.nix
index ffd31bf7325a..4eb7724fa150 100644
--- a/pkgs/applications/graphics/pencil/default.nix
+++ b/pkgs/applications/graphics/pencil/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, lib, makeWrapper, wrapGAppsHook,
+{ stdenv, fetchurl, lib, makeWrapper, wrapGAppsHook, dpkg,
   # build dependencies
   alsa-lib, atk, at-spi2-atk, at-spi2-core, cairo, cups, dbus, expat, fontconfig,
   freetype, gdk-pixbuf, glib, glibc, gtk3, libuuid, nspr, nss, pango,
@@ -50,15 +50,9 @@ in stdenv.mkDerivation rec {
     sha256 = "01ae54b1a1351b909eb2366c6ec00816e1deba370e58f35601cf7368f10aaba3";
   };
 
-  sourceRoot = ".";
-
-  unpackCmd = ''
-    ar p "$src" data.tar.gz | tar xz
-  '';
-
   dontBuild = true;
 
-  nativeBuildInputs = [ makeWrapper wrapGAppsHook ];
+  nativeBuildInputs = [ makeWrapper wrapGAppsHook dpkg ];
 
   buildInputs = deps;
 
diff --git a/pkgs/applications/graphics/pixeluvo/default.nix b/pkgs/applications/graphics/pixeluvo/default.nix
index f3b40b515183..d9d5aebadc82 100644
--- a/pkgs/applications/graphics/pixeluvo/default.nix
+++ b/pkgs/applications/graphics/pixeluvo/default.nix
@@ -26,10 +26,6 @@ stdenv.mkDerivation rec {
   dontBuild = true;
   dontConfigure = true;
 
-  unpackPhase = ''
-    dpkg-deb -x ${src} ./
-  '';
-
   installPhase = ''
     runHook preInstall
 
diff --git a/pkgs/applications/graphics/sane/backends/brscan4/default.nix b/pkgs/applications/graphics/sane/backends/brscan4/default.nix
index ec8efcc27c2a..a8bd4e689bbd 100644
--- a/pkgs/applications/graphics/sane/backends/brscan4/default.nix
+++ b/pkgs/applications/graphics/sane/backends/brscan4/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, fetchurl, callPackage, patchelf, makeWrapper, libusb-compat-0_1 }:
+{ stdenv, lib, fetchurl, callPackage, patchelf, makeWrapper, dpkg, libusb-compat-0_1 }:
 let
   myPatchElf = file: with lib; ''
     patchelf --set-interpreter \
@@ -23,12 +23,7 @@ stdenv.mkDerivation rec {
     };
   }."${stdenv.hostPlatform.system}";
 
-  unpackPhase = ''
-    ar x $src
-    tar xfvz data.tar.gz
-  '';
-
-  nativeBuildInputs = [ makeWrapper patchelf udevRules ];
+  nativeBuildInputs = [ makeWrapper patchelf dpkg.deb udevRules ];
   buildInputs = [ libusb-compat-0_1 ];
   dontBuild = true;
 
diff --git a/pkgs/applications/graphics/sane/backends/brscan4/udev_rules_type1.nix b/pkgs/applications/graphics/sane/backends/brscan4/udev_rules_type1.nix
index 05b018215bb1..3d6b7c61430e 100644
--- a/pkgs/applications/graphics/sane/backends/brscan4/udev_rules_type1.nix
+++ b/pkgs/applications/graphics/sane/backends/brscan4/udev_rules_type1.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl, libsaneUDevRuleNumber ? "49" }:
+{ lib, stdenv, fetchurl, dpkg, libsaneUDevRuleNumber ? "49" }:
 
 stdenv.mkDerivation rec {
   pname = "brother-udev-rule-type1";
@@ -11,10 +11,7 @@ stdenv.mkDerivation rec {
 
   dontBuild = true;
 
-  unpackPhase = ''
-    ar x $src
-    tar xfvz data.tar.gz
-  '';
+  nativeBuildInputs = [ dpkg ];
 
   /*
     Fix the following error:
diff --git a/pkgs/applications/graphics/sane/backends/brscan5/default.nix b/pkgs/applications/graphics/sane/backends/brscan5/default.nix
index 59daa9eb09ab..5aea6b38126e 100644
--- a/pkgs/applications/graphics/sane/backends/brscan5/default.nix
+++ b/pkgs/applications/graphics/sane/backends/brscan5/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, fetchurl, callPackage, patchelf, makeWrapper, libusb1, avahi-compat, glib, libredirect, nixosTests }:
+{ stdenv, lib, fetchurl, callPackage, patchelf, makeWrapper, dpkg, libusb1, avahi-compat, glib, libredirect, nixosTests }:
 let
   myPatchElf = file: with lib; ''
     patchelf --set-interpreter \
@@ -22,12 +22,7 @@ stdenv.mkDerivation rec {
     };
   }."${system}" or (throw "Unsupported system: ${system}");
 
-  unpackPhase = ''
-    ar x $src
-    tar xfv data.tar.xz
-  '';
-
-  nativeBuildInputs = [ makeWrapper patchelf ];
+  nativeBuildInputs = [ makeWrapper patchelf dpkg ];
   buildInputs = [ libusb1 avahi-compat stdenv.cc.cc glib ];
   dontBuild = true;
 
diff --git a/pkgs/applications/misc/binance/default.nix b/pkgs/applications/misc/binance/default.nix
index 4d7789f033b5..935cfb2de1fb 100644
--- a/pkgs/applications/misc/binance/default.nix
+++ b/pkgs/applications/misc/binance/default.nix
@@ -23,10 +23,6 @@ stdenv.mkDerivation rec {
   dontBuild = true;
   dontConfigure = true;
 
-  unpackPhase = ''
-    dpkg-deb -x ${src} ./
-  '';
-
   installPhase = ''
     runHook preInstall
 
diff --git a/pkgs/applications/misc/googleearth-pro/default.nix b/pkgs/applications/misc/googleearth-pro/default.nix
index 59912ef6b1ac..b4a3bec2bb74 100644
--- a/pkgs/applications/misc/googleearth-pro/default.nix
+++ b/pkgs/applications/misc/googleearth-pro/default.nix
@@ -69,12 +69,6 @@ mkDerivation rec {
 
   dontBuild = true;
 
-  unpackPhase = ''
-    # deb file contains a setuid binary, so 'dpkg -x' doesn't work here
-    mkdir deb
-    dpkg --fsys-tarfile ${src} | tar --extract -C deb
-  '';
-
   installPhase =''
     runHook preInstall
 
diff --git a/pkgs/applications/misc/holochain-launcher/default.nix b/pkgs/applications/misc/holochain-launcher/default.nix
index 38965da9db1e..e2ecc51d1a93 100644
--- a/pkgs/applications/misc/holochain-launcher/default.nix
+++ b/pkgs/applications/misc/holochain-launcher/default.nix
@@ -31,8 +31,6 @@ stdenv.mkDerivation rec {
     libappindicator
   ];
 
-  unpackCmd = "dpkg-deb -x $curSrc source";
-
   installPhase = ''
     mv usr $out
   '';
diff --git a/pkgs/applications/misc/ideamaker/default.nix b/pkgs/applications/misc/ideamaker/default.nix
index 619a821a32c6..8405ffff24a9 100644
--- a/pkgs/applications/misc/ideamaker/default.nix
+++ b/pkgs/applications/misc/ideamaker/default.nix
@@ -39,12 +39,6 @@ stdenv.mkDerivation rec {
     zlib
   ];
 
-  unpackPhase = ''
-    runHook preUnpack
-    dpkg-deb -x $src .
-    runHook postUnpack
-  '';
-
   installPhase = ''
     runHook preInstall
 
diff --git a/pkgs/applications/misc/join-desktop/default.nix b/pkgs/applications/misc/join-desktop/default.nix
index 369aae038633..996e7b178a9e 100644
--- a/pkgs/applications/misc/join-desktop/default.nix
+++ b/pkgs/applications/misc/join-desktop/default.nix
@@ -36,8 +36,6 @@ stdenv.mkDerivation rec {
     xorg.libXtst
   ];
 
-  unpackPhase = "dpkg-deb -x $src .";
-
   runtimeDependencies = [
     (lib.getLib systemd)
     # TODO: check if they are required
diff --git a/pkgs/applications/misc/keeweb/default.nix b/pkgs/applications/misc/keeweb/default.nix
index 7af5465ad9e0..aa33fc2e68ff 100644
--- a/pkgs/applications/misc/keeweb/default.nix
+++ b/pkgs/applications/misc/keeweb/default.nix
@@ -90,6 +90,7 @@ else stdenv.mkDerivation {
   inherit pname version src meta;
 
   nativeBuildInputs = [
+    dpkg
     autoPatchelfHook
     wrapGAppsHook
     makeWrapper
@@ -97,10 +98,6 @@ else stdenv.mkDerivation {
 
   buildInputs = libraries;
 
-  unpackPhase = ''
-    ${dpkg}/bin/dpkg-deb --fsys-tarfile $src | tar --extract
-  '';
-
   installPhase = ''
     runHook preInstall
 
diff --git a/pkgs/applications/misc/koreader/default.nix b/pkgs/applications/misc/koreader/default.nix
index b24ae5d06ad2..dda7b21795a2 100644
--- a/pkgs/applications/misc/koreader/default.nix
+++ b/pkgs/applications/misc/koreader/default.nix
@@ -43,7 +43,6 @@ stdenv.mkDerivation rec {
     sdcv
     SDL2
   ];
-  unpackCmd = "dpkg-deb -x ${src} .";
 
   dontConfigure = true;
   dontBuild = true;
diff --git a/pkgs/applications/misc/parsec/bin.nix b/pkgs/applications/misc/parsec/bin.nix
index 7aae31152f7f..9a226ec2a49d 100644
--- a/pkgs/applications/misc/parsec/bin.nix
+++ b/pkgs/applications/misc/parsec/bin.nix
@@ -19,14 +19,6 @@ stdenvNoCC.mkDerivation {
     sha256 = "sha256-wwBy86TdrHaH9ia40yh24yd5G84WTXREihR+9I6o6uU=";
   };
 
-  unpackPhase = ''
-    runHook preUnpack
-
-    dpkg-deb -x $src .
-
-    runHook postUnpack
-  '';
-
   nativeBuildInputs = [ dpkg autoPatchelfHook makeWrapper ];
 
   buildInputs = [
diff --git a/pkgs/applications/misc/pdfsam-basic/default.nix b/pkgs/applications/misc/pdfsam-basic/default.nix
index 917476023cf7..97ba0b8b2e8f 100644
--- a/pkgs/applications/misc/pdfsam-basic/default.nix
+++ b/pkgs/applications/misc/pdfsam-basic/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, makeDesktopItem, fetchurl, jdk19, wrapGAppsHook, glib }:
+{ lib, stdenv, makeDesktopItem, fetchurl, jdk19, dpkg, wrapGAppsHook, glib }:
 
 stdenv.mkDerivation rec {
   pname = "pdfsam-basic";
@@ -9,12 +9,7 @@ stdenv.mkDerivation rec {
     hash = "sha256-NST5d5dzO26ifKStbgD7qNbumUMQhfUFNE472LR1z5k=";
   };
 
-  unpackPhase = ''
-    ar vx ${src}
-    tar xvf data.tar.gz
-  '';
-
-  nativeBuildInputs = [ wrapGAppsHook ];
+  nativeBuildInputs = [ dpkg wrapGAppsHook ];
   buildInputs = [ glib ];
 
   preFixup = ''
diff --git a/pkgs/applications/misc/pdfstudio/common.nix b/pkgs/applications/misc/pdfstudio/common.nix
index f6ee41786950..d03361d60148 100644
--- a/pkgs/applications/misc/pdfstudio/common.nix
+++ b/pkgs/applications/misc/pdfstudio/common.nix
@@ -45,7 +45,6 @@ let
       })
     ];
 
-    unpackCmd = "dpkg-deb -x $src ./${program}-${version}";
     dontBuild = true;
 
     postPatch = ''
diff --git a/pkgs/applications/misc/polar-bookshelf/default.nix b/pkgs/applications/misc/polar-bookshelf/default.nix
index 1c286d611e6b..37dced33247c 100644
--- a/pkgs/applications/misc/polar-bookshelf/default.nix
+++ b/pkgs/applications/misc/polar-bookshelf/default.nix
@@ -93,8 +93,6 @@ stdenv.mkDerivation rec {
 
   runtimeLibs = lib.makeLibraryPath [ libudev0-shim glibc curl openssl libnghttp2 ];
 
-  unpackPhase = "dpkg-deb -x $src .";
-
   installPhase = ''
     runHook preInstall
 
diff --git a/pkgs/applications/misc/polar-bookshelf1/default.nix b/pkgs/applications/misc/polar-bookshelf1/default.nix
index 41b7fb786abd..a0bb041491a9 100644
--- a/pkgs/applications/misc/polar-bookshelf1/default.nix
+++ b/pkgs/applications/misc/polar-bookshelf1/default.nix
@@ -87,10 +87,6 @@ stdenv.mkDerivation rec {
 
   runtimeLibs = lib.makeLibraryPath [ libudev0-shim glibc curl openssl libnghttp2 ];
 
-  unpackPhase = ''
-    dpkg-deb -x $src .
-  '';
-
   installPhase = ''
     mkdir -p $out/share/polar-bookshelf $out/bin $out/lib
     mv opt/Polar\ Bookshelf/* $out/share/polar-bookshelf
diff --git a/pkgs/applications/misc/rescuetime/default.nix b/pkgs/applications/misc/rescuetime/default.nix
index ea97f8305fee..71384d0be01b 100644
--- a/pkgs/applications/misc/rescuetime/default.nix
+++ b/pkgs/applications/misc/rescuetime/default.nix
@@ -20,11 +20,6 @@ in mkDerivation rec {
   nativeBuildInputs = [ dpkg ];
   # avoid https://github.com/NixOS/patchelf/issues/99
   dontStrip = true;
-  unpackPhase = ''
-    mkdir pkg
-    dpkg-deb -x $src pkg
-    sourceRoot=pkg
-  '';
   installPhase = ''
     mkdir -p $out/bin
     cp usr/bin/rescuetime $out/bin
diff --git a/pkgs/applications/misc/signumone-ks/default.nix b/pkgs/applications/misc/signumone-ks/default.nix
index f183fbed3d2e..e3b477787a50 100644
--- a/pkgs/applications/misc/signumone-ks/default.nix
+++ b/pkgs/applications/misc/signumone-ks/default.nix
@@ -26,10 +26,6 @@ stdenv.mkDerivation rec {
 
   libPath = lib.makeLibraryPath buildInputs;
 
-  unpackPhase = ''
-    dpkg-deb -x ${src} ./
-  '';
-
   installPhase = ''
     DESKTOP_PATH=$out/share/applications/signumone-ks.desktop
 
diff --git a/pkgs/applications/misc/simplenote/default.nix b/pkgs/applications/misc/simplenote/default.nix
index 35f153393518..926f439f15af 100644
--- a/pkgs/applications/misc/simplenote/default.nix
+++ b/pkgs/applications/misc/simplenote/default.nix
@@ -70,8 +70,6 @@ let
 
     buildInputs = atomEnv.packages;
 
-    unpackPhase = "dpkg-deb -x $src .";
-
     installPhase = ''
       mkdir -p "$out/bin"
       cp -R "opt" "$out"
diff --git a/pkgs/applications/misc/thedesk/default.nix b/pkgs/applications/misc/thedesk/default.nix
index bfb20c5ccbdd..745ceadbe895 100644
--- a/pkgs/applications/misc/thedesk/default.nix
+++ b/pkgs/applications/misc/thedesk/default.nix
@@ -21,10 +21,6 @@ stdenv.mkDerivation rec {
   dontBuild = true;
   dontConfigure = true;
 
-  unpackPhase = ''
-    dpkg-deb -x ${src} ./
-  '';
-
   installPhase = ''
     runHook preInstall
 
diff --git a/pkgs/applications/misc/upwork/default.nix b/pkgs/applications/misc/upwork/default.nix
index 012285064d2d..8fc76f9a116c 100644
--- a/pkgs/applications/misc/upwork/default.nix
+++ b/pkgs/applications/misc/upwork/default.nix
@@ -34,10 +34,6 @@ stdenv.mkDerivation rec {
   dontBuild = true;
   dontConfigure = true;
 
-  unpackPhase = ''
-    dpkg-deb -x ${src} ./
-  '';
-
   installPhase = ''
     runHook preInstall
 
diff --git a/pkgs/applications/networking/appgate-sdp/default.nix b/pkgs/applications/networking/appgate-sdp/default.nix
index 3fa423e39297..5679ad1b4edb 100644
--- a/pkgs/applications/networking/appgate-sdp/default.nix
+++ b/pkgs/applications/networking/appgate-sdp/default.nix
@@ -109,12 +109,9 @@ stdenv.mkDerivation rec {
     dpkg
   ];
 
-  unpackPhase = ''
-    dpkg-deb -x $src $out
-  '';
-
   installPhase = ''
-    cp -r $out/usr/share $out/share
+    mkdir -p $out
+    cp -r opt/ usr/share/ $out
 
     substituteInPlace $out/lib/systemd/system/appgate-dumb-resolver.service \
         --replace "/opt/" "$out/opt/"
diff --git a/pkgs/applications/networking/breitbandmessung/default.nix b/pkgs/applications/networking/breitbandmessung/default.nix
index 6fab38f97360..f4a9e40e59c3 100644
--- a/pkgs/applications/networking/breitbandmessung/default.nix
+++ b/pkgs/applications/networking/breitbandmessung/default.nix
@@ -27,8 +27,6 @@ let
         nodePackages.asar
       ];
 
-      unpackPhase = "dpkg-deb -x $src .";
-
       installPhase = ''
         mkdir -p $out/bin
         mv usr/share $out/share
diff --git a/pkgs/applications/networking/browsers/brave/default.nix b/pkgs/applications/networking/browsers/brave/default.nix
index e1fc1a4f456a..fac7aa50e881 100644
--- a/pkgs/applications/networking/browsers/brave/default.nix
+++ b/pkgs/applications/networking/browsers/brave/default.nix
@@ -115,8 +115,6 @@ stdenv.mkDerivation rec {
     gnome.adwaita-icon-theme
   ];
 
-  unpackPhase = "dpkg-deb --fsys-tarfile $src | tar -x --no-same-permissions --no-same-owner";
-
   installPhase = ''
       runHook preInstall
 
diff --git a/pkgs/applications/networking/browsers/opera/default.nix b/pkgs/applications/networking/browsers/opera/default.nix
index aff843adb77c..e306327e47a3 100644
--- a/pkgs/applications/networking/browsers/opera/default.nix
+++ b/pkgs/applications/networking/browsers/opera/default.nix
@@ -58,8 +58,6 @@ stdenv.mkDerivation rec {
     hash = "sha256-3HVgEOscds+VBn9ajmkRnPdqNi9lLItJrb3uRH6L96Q=";
   };
 
-  unpackPhase = "dpkg-deb -x $src .";
-
   nativeBuildInputs = [
     dpkg
     autoPatchelfHook
diff --git a/pkgs/applications/networking/browsers/vivaldi/default.nix b/pkgs/applications/networking/browsers/vivaldi/default.nix
index 551f7472d911..f497b547b089 100644
--- a/pkgs/applications/networking/browsers/vivaldi/default.nix
+++ b/pkgs/applications/networking/browsers/vivaldi/default.nix
@@ -9,7 +9,7 @@
 , libdrm, mesa
 , vulkan-loader
 , nss, nspr
-, patchelf, makeWrapper
+, dpkg, patchelf, makeWrapper
 , wayland, pipewire
 , isSnapshot ? false
 , proprietaryCodecs ? false, vivaldi-ffmpeg-codecs ? null
@@ -38,12 +38,7 @@ in stdenv.mkDerivation rec {
     }.${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
   };
 
-  unpackPhase = ''
-    ar vx $src
-    tar -xvf data.tar.xz
-  '';
-
-  nativeBuildInputs = [ patchelf makeWrapper ];
+  nativeBuildInputs = [ dpkg patchelf makeWrapper ];
 
   dontWrapQtApps = true;
 
diff --git a/pkgs/applications/networking/browsers/vivaldi/ffmpeg-codecs.nix b/pkgs/applications/networking/browsers/vivaldi/ffmpeg-codecs.nix
index b5c9cd02e792..a583c9b1829f 100644
--- a/pkgs/applications/networking/browsers/vivaldi/ffmpeg-codecs.nix
+++ b/pkgs/applications/networking/browsers/vivaldi/ffmpeg-codecs.nix
@@ -9,11 +9,7 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-V+zqLhI8L/8ssxSR6S2v4gUAtoK3fB8Fi9bajBFEauU=";
   };
 
-  buildInputs = [ dpkg ];
-
-  unpackPhase = ''
-    dpkg-deb -x $src .
-  '';
+  nativeBuildInputs = [ dpkg ];
 
   installPhase = ''
     install -vD usr/lib/chromium-browser/libffmpeg.so $out/lib/libffmpeg.so
diff --git a/pkgs/applications/networking/browsers/yandex-browser/default.nix b/pkgs/applications/networking/browsers/yandex-browser/default.nix
index 828fbd5949bd..2919d9a30854 100644
--- a/pkgs/applications/networking/browsers/yandex-browser/default.nix
+++ b/pkgs/applications/networking/browsers/yandex-browser/default.nix
@@ -1,6 +1,7 @@
 { stdenv
 , lib
 , fetchurl
+, dpkg
 , autoPatchelfHook
 , wrapGAppsHook
 , flac
@@ -59,6 +60,7 @@ stdenv.mkDerivation rec {
   };
 
   nativeBuildInputs = [
+    dpkg
     autoPatchelfHook
     wrapGAppsHook
   ];
@@ -110,14 +112,10 @@ stdenv.mkDerivation rec {
     libqt5pas
   ];
 
-  unpackPhase = ''
-    mkdir $TMP/ya/ $out/bin/ -p
-    ar vx $src
-    tar --no-overwrite-dir -xvf data.tar.xz -C $TMP/ya/
-  '';
-
   installPhase = ''
-    cp $TMP/ya/{usr/share,opt} $out/ -R
+    mkdir -p $out
+    cp usr/share/ opt/ $out/ -R
+
     substituteInPlace $out/share/applications/yandex-browser-beta.desktop --replace /usr/ $out/
     ln -sf $out/opt/yandex/browser-beta/yandex_browser $out/bin/yandex-browser
     ln -sf $out/opt/yandex/browser-beta/yandex_browser $out/bin/yandex-browser-beta
@@ -139,8 +137,8 @@ stdenv.mkDerivation rec {
 
     knownVulnerabilities = [
       ''
-      Trusts a Russian government issued CA certificate for some websites.
-      See https://habr.com/en/company/yandex/blog/655185/ (Russian) for details.
+        Trusts a Russian government issued CA certificate for some websites.
+        See https://habr.com/en/company/yandex/blog/655185/ (Russian) for details.
       ''
     ];
   };
