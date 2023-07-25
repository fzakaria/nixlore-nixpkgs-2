From: "Baud" <git@sbaudlr.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] k40-whisperer: Add desktop item
Date: Tue, 25 Jul 2023 20:26:58 +0000
Message-ID: <245437.patch.4ec52ba71f9a@nixpkgs.nixlore.dev>
In-Reply-To: <245437@nixpkgs.nixlore.dev>
References: <245437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245437/commits/4ec52ba71f9abec153868aada84caecb5bf8a181
X-GitHub-Login: sbaudlr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Pol Dellaiera <pol.dellaiera@protonmail.com>
---
 .../misc/k40-whisperer/default.nix            | 66 +++++++++++++------
 1 file changed, 46 insertions(+), 20 deletions(-)

diff --git a/pkgs/applications/misc/k40-whisperer/default.nix b/pkgs/applications/misc/k40-whisperer/default.nix
index 720536b18e51..9d6b22ca73ea 100644
--- a/pkgs/applications/misc/k40-whisperer/default.nix
+++ b/pkgs/applications/misc/k40-whisperer/default.nix
@@ -1,10 +1,13 @@
 { stdenv
-, makeWrapper
+, makeBinaryWrapper
 , writeText
 , python3
 , fetchzip
+, graphicsmagick
 , inkscape
 , lib
+, copyDesktopItems
+, makeDesktopItem
 , udevGroup ? "k40"
 }:
 
@@ -20,55 +23,78 @@ let
   udevRule = writeText "k40-whisperer.rules" ''
     SUBSYSTEM=="usb", ATTRS{idVendor}=="1a86", ATTRS{idProduct}=="5512", ENV{DEVTYPE}=="usb_device", MODE="0664", GROUP="${udevGroup}"
   '';
-
-in stdenv.mkDerivation rec {
+in stdenv.mkDerivation (finalAttrs: {
   pname = "k40-whisperer";
   version = "0.62";
 
   src = fetchzip {
-    url = "https://www.scorchworks.com/K40whisperer/K40_Whisperer-${version}_src.zip";
+    url = "https://www.scorchworks.com/K40whisperer/K40_Whisperer-${finalAttrs.version}_src.zip";
     stripRoot = true;
-    sha256 = "sha256-3O+lCpmsCCu61REuxhrV8Uy01AgEGq/1DlMhjo45URM=";
+    hash = "sha256-3O+lCpmsCCu61REuxhrV8Uy01AgEGq/1DlMhjo45URM=";
   };
 
-  nativeBuildInputs = [ makeWrapper ];
+  dontBuild = true;
+
+  nativeBuildInputs = [
+    copyDesktopItems
+    graphicsmagick
+    makeBinaryWrapper
+  ];
 
   patchPhase = ''
+    runHook prePatch
+
     substituteInPlace svg_reader.py \
       --replace '"/usr/bin/inkscape"' '"${inkscape}/bin/inkscape"'
-  '';
 
-  buildPhase = "";
+    runHook postPatch
+  '';
 
   installPhase = ''
+    runHook preInstall
+
     mkdir -p $out
     cp -p * $out
 
     mkdir -p $out/bin
     mkdir -p $out/lib/udev/rules.d
+    mkdir -p $out/share/icons/hicolor/128x128/apps
 
     ln -s ${udevRule} $out/lib/udev/rules.d/97-k40-whisperer.rules
 
+    gm convert "$out/scorchworks.ico" "$out/share/icons/hicolor/128x128/apps/k40-whisperer.png"
+
     makeWrapper '${pythonEnv.interpreter}' $out/bin/k40-whisperer \
       --add-flags $out/k40_whisperer.py \
       --prefix PYTHONPATH : $out
+
+    runHook postInstall
   '';
 
-  meta = with lib; {
-    description = ''
-      Control software for the stock K40 Laser controller
-    '';
-    mainProgram = "k40-whisperer";
+  desktopItems = [
+    (makeDesktopItem {
+      name = "k40-whisperer";
+      desktopName = "K40 Whisperer";
+      genericName = "Laser cutter control software";
+      exec = "k40-whisperer %F";
+      icon = "k40-whisperer";
+      categories = [ "Utility" ];
+      keywords = [ "k40 whisperer" "k40" "laser" ];
+    })
+  ];
+
+  meta = {
+    description = "Control software for the stock K40 Laser controller";
+    downloadPage = "https://www.scorchworks.com/K40whisperer/k40whisperer.html#download";
+    homepage = "https://www.scorchworks.com/K40whisperer/k40whisperer.html";
+    license = lib.licenses.gpl3;
     longDescription = ''
       K40 Whisperer is an alternative to the the Laser Draw (LaserDRW) program that comes with the cheap Chinese laser cutters available on E-Bay and Amazon.
       K40 Whisperer reads SVG and DXF files, interprets the data and sends commands to the K40 controller to move the laser head and control the laser accordingly.
       K40 Whisperer does not require a USB key (dongle) to function.
     '';
-    homepage = "https://www.scorchworks.com/K40whisperer/k40whisperer.html";
-    downloadPage = "https://www.scorchworks.com/K40whisperer/k40whisperer.html#download";
-    license = licenses.gpl3;
-    maintainers = with maintainers; [ fooker ];
-    platforms = platforms.all;
+    mainProgram = "k40-whisperer";
+    maintainers = with lib.maintainers; [ fooker ];
+    platforms = lib.platforms.all;
   };
-}
-
+})
