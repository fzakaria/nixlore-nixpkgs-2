From: "Zoltan Szabo" <kukkerem@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] wavebox: 4.11.3 -> 10.108.19-2
Date: Sat, 12 Nov 2022 20:47:07 +0000
Message-ID: <200938.patch.46c4bbdf7584@nixpkgs.nixlore.dev>
In-Reply-To: <200938@nixpkgs.nixlore.dev>
References: <200938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200938/commits/46c4bbdf7584e848151f3fbf3b881e24c90c756a
X-GitHub-Login: eddsteel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../instant-messengers/wavebox/default.nix    | 73 ++++++++++++-------
 1 file changed, 47 insertions(+), 26 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/wavebox/default.nix b/pkgs/applications/networking/instant-messengers/wavebox/default.nix
index f0116461a6cd..c67e2e114e18 100644
--- a/pkgs/applications/networking/instant-messengers/wavebox/default.nix
+++ b/pkgs/applications/networking/instant-messengers/wavebox/default.nix
@@ -1,12 +1,24 @@
-{ alsa-lib, autoPatchelfHook, fetchurl, gtk3, libnotify
-, makeDesktopItem, makeWrapper, nss, lib, stdenv, udev, xdg-utils
-, xorg, qtbase, wrapQtAppsHook, mesa
+{ alsa-lib
+, autoPatchelfHook
+, fetchurl
+, gtk3
+, gtk4
+, libnotify
+, makeDesktopItem
+, makeWrapper
+, mesa
+, nss
+, lib
+, libdrm
+, qt5
+, stdenv
+, udev
+, xdg-utils
+, xorg
 }:
 
 let
-  bits = "x86_64";
-
-  version = "10.107.10";
+  version = "10.108.19-2";
 
   desktopItem = makeDesktopItem rec {
     name = "Wavebox";
@@ -14,55 +26,64 @@ let
     icon = "wavebox";
     desktopName = name;
     genericName = name;
-    categories = [ "Network" ];
+    categories = [ "Network" "WebBrowser" ];
   };
 
-  tarball = "Wavebox_${version}-2.tar.gz";
+  tarball = "Wavebox_${version}.tar.gz";
 
-in stdenv.mkDerivation {
+in
+stdenv.mkDerivation {
   pname = "wavebox";
   inherit version;
   src = fetchurl {
     url = "https://download.wavebox.app/stable/linux/tar/${tarball}";
-    sha256 = "17q72bmq461bh75dwawwfpc7pd73pahx6gm6rd89kb5xgad01dvi";
+    sha256 = "sha256-VI2/qhD5EK3e00lexcsGXt72Vm6ncVNqMkUmGbDATWc=";
   };
 
   # don't remove runtime deps
   dontPatchELF = true;
 
-  nativeBuildInputs = [ autoPatchelfHook makeWrapper wrapQtAppsHook ];
+  nativeBuildInputs = [ autoPatchelfHook makeWrapper qt5.wrapQtAppsHook ];
 
   buildInputs = with xorg; [
-    libXdmcp libXScrnSaver libXtst libXdamage libXrandr
+    libXdmcp
+    libXScrnSaver
+    libXtst
+    libxshmfence
+    libXdamage
   ] ++ [
-    alsa-lib qtbase nss stdenv.cc.cc.lib gtk3 mesa
+    alsa-lib
+    gtk3
+    nss
+    libdrm
+    mesa
+    gtk4
+    qt5.qtbase
   ];
 
-  runtimeDependencies = [ (lib.getLib udev) libnotify ];
+  runtimeDependencies = [ (lib.getLib udev) libnotify gtk4 ];
 
   installPhase = ''
     mkdir -p $out/bin $out/opt/wavebox
     cp -r * $out/opt/wavebox
 
     # provide desktop item and icon
-    mkdir -p $out/share/applications $out/share/pixmaps
+    mkdir -p $out/share/applications $out/share/icons/hicolor/128x128/apps
     ln -s ${desktopItem}/share/applications/* $out/share/applications
-    ln -s $out/opt/wavebox/Wavebox-linux-x64/wavebox_icon.png $out/share/pixmaps/wavebox.png
+    ln -s $out/opt/wavebox/product_logo_128.png $out/share/icons/hicolor/128x128/apps/wavebox.png
   '';
 
   postFixup = ''
-    # make xdg-open overrideable at runtime
-    makeWrapper $out/opt/wavebox/wavebox $out/bin/wavebox \
-      --suffix PATH : ${xdg-utils}/bin
+    makeWrapper $out/opt/wavebox/wavebox-launcher $out/bin/wavebox \
+    --prefix PATH : ${xdg-utils}/bin
   '';
 
   meta = with lib; {
-    description = "Browser application for webapps";
-    homepage = https://wavebox.io;
-    changelog = https://wavebox.io/blog/tag/releases/;
-    license = licenses.unfree;
-    maintainers = with maintainers; [ rawkode eddsteel ];
-    platforms = ["x86_64-linux"];
-    hydraPlatforms = [];
+    description = "Wavebox messaging application";
+    homepage = "https://wavebox.io";
+    license = licenses.mpl20;
+    maintainers = with maintainers; [ rawkode ];
+    platforms = [ "x86_64-linux" ];
+    hydraPlatforms = [ ];
   };
 }
