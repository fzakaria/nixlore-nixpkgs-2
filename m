From: "Edd Steel" <edd@eddsteel.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] wavebox: 4.11.3 -> 10.107.10
Date: Sat, 12 Nov 2022 20:47:06 +0000
Message-ID: <200938.patch.c02f57b1bebe@nixpkgs.nixlore.dev>
In-Reply-To: <200938@nixpkgs.nixlore.dev>
References: <200938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200938/commits/c02f57b1bebee554c48f562156cfd63f53d0900a
X-GitHub-Login: eddsteel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update to v10:
https://wavebox.io/blog/wavebox-is-evolving-electron-chromium/

Update to v10.107.10:
https://wavebox.io/blog/version-10-107-10-released/
---
 .../instant-messengers/wavebox/default.nix    | 27 ++++++++++---------
 pkgs/top-level/all-packages.nix               |  2 +-
 2 files changed, 15 insertions(+), 14 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/wavebox/default.nix b/pkgs/applications/networking/instant-messengers/wavebox/default.nix
index 1190a35c69a1..f0116461a6cd 100644
--- a/pkgs/applications/networking/instant-messengers/wavebox/default.nix
+++ b/pkgs/applications/networking/instant-messengers/wavebox/default.nix
@@ -1,12 +1,12 @@
 { alsa-lib, autoPatchelfHook, fetchurl, gtk3, libnotify
 , makeDesktopItem, makeWrapper, nss, lib, stdenv, udev, xdg-utils
-, xorg
+, xorg, qtbase, wrapQtAppsHook, mesa
 }:
 
 let
   bits = "x86_64";
 
-  version = "4.11.3";
+  version = "10.107.10";
 
   desktopItem = makeDesktopItem rec {
     name = "Wavebox";
@@ -17,25 +17,25 @@ let
     categories = [ "Network" ];
   };
 
-  tarball = "Wavebox_${lib.replaceStrings ["."] ["_"] (toString version)}_linux_${bits}.tar.gz";
+  tarball = "Wavebox_${version}-2.tar.gz";
 
 in stdenv.mkDerivation {
   pname = "wavebox";
   inherit version;
   src = fetchurl {
-    url = "https://github.com/wavebox/waveboxapp/releases/download/v${version}/${tarball}";
-    sha256 = "0z04071lq9bfyrlg034fmvd4346swgfhxbmsnl12m7c2m2b9z784";
+    url = "https://download.wavebox.app/stable/linux/tar/${tarball}";
+    sha256 = "17q72bmq461bh75dwawwfpc7pd73pahx6gm6rd89kb5xgad01dvi";
   };
 
   # don't remove runtime deps
   dontPatchELF = true;
 
-  nativeBuildInputs = [ autoPatchelfHook makeWrapper ];
+  nativeBuildInputs = [ autoPatchelfHook makeWrapper wrapQtAppsHook ];
 
   buildInputs = with xorg; [
-    libXdmcp libXScrnSaver libXtst
+    libXdmcp libXScrnSaver libXtst libXdamage libXrandr
   ] ++ [
-    alsa-lib gtk3 nss
+    alsa-lib qtbase nss stdenv.cc.cc.lib gtk3 mesa
   ];
 
   runtimeDependencies = [ (lib.getLib udev) libnotify ];
@@ -52,15 +52,16 @@ in stdenv.mkDerivation {
 
   postFixup = ''
     # make xdg-open overrideable at runtime
-    makeWrapper $out/opt/wavebox/Wavebox $out/bin/wavebox \
+    makeWrapper $out/opt/wavebox/wavebox $out/bin/wavebox \
       --suffix PATH : ${xdg-utils}/bin
   '';
 
   meta = with lib; {
-    description = "Wavebox messaging application";
-    homepage = "https://wavebox.io";
-    license = licenses.mpl20;
-    maintainers = with maintainers; [ rawkode ];
+    description = "Browser application for webapps";
+    homepage = https://wavebox.io;
+    changelog = https://wavebox.io/blog/tag/releases/;
+    license = licenses.unfree;
+    maintainers = with maintainers; [ rawkode eddsteel ];
     platforms = ["x86_64-linux"];
     hydraPlatforms = [];
   };
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 706e935d7d05..efc78f140b3e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -34433,7 +34433,7 @@ with pkgs;
 
   viber = callPackage ../applications/networking/instant-messengers/viber { };
 
-  wavebox = callPackage ../applications/networking/instant-messengers/wavebox { };
+  wavebox = libsForQt5.callPackage ../applications/networking/instant-messengers/wavebox { };
 
   sonic-pi = libsForQt5.callPackage ../applications/audio/sonic-pi { };
 
