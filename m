From: =?utf-8?q?Fabian_George_Dr=C3=B6ge?= <fabian.g.droege@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] hyper: Simpler fix for the desktopItem issue - Subsituting the erronous path for the executable name - Cleanup of the function args
Date: Mon, 02 Aug 2021 08:59:06 +0000
Message-ID: <132395.patch.1670ce389b07@nixpkgs.nixlore.dev>
In-Reply-To: <132395@nixpkgs.nixlore.dev>
References: <132395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132395/commits/1670ce389b07840e40b8bfe4987978ac1cec8850
X-GitHub-Login: FabianGD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../terminal-emulators/hyper/default.nix      | 29 +++++++------------
 1 file changed, 10 insertions(+), 19 deletions(-)

diff --git a/pkgs/applications/terminal-emulators/hyper/default.nix b/pkgs/applications/terminal-emulators/hyper/default.nix
index ac67073cd11d..f698df598ca6 100644
--- a/pkgs/applications/terminal-emulators/hyper/default.nix
+++ b/pkgs/applications/terminal-emulators/hyper/default.nix
@@ -1,8 +1,8 @@
-{ stdenv, lib, fetchurl, makeDesktopItem, copyDesktopItems, dpkg, atk, glib, pango
-, gdk-pixbuf, gnome2, gtk3, cairo, freetype, fontconfig, dbus, libXi, libXcursor
-, libXdamage, libXrandr, libXcomposite, libXext, libXfixes, libXrender, libX11, libXtst
-, libXScrnSaver, libxcb, nss, nspr, alsa-lib, cups, expat, udev, libpulseaudio
-, at-spi2-atk, at-spi2-core, libxshmfence, libdrm, libxkbcommon, mesa }:
+{ stdenv, lib, fetchurl, dpkg, atk, glib, pango, gdk-pixbuf, gnome2, gtk3, cairo
+, freetype, fontconfig, dbus, libXi, libXcursor, libXdamage, libXrandr, libXcomposite
+, libXext, libXfixes, libXrender, libX11, libXtst, libXScrnSaver, libxcb, nss, nspr
+, alsa-lib, cups, expat, udev, libpulseaudio, at-spi2-atk, at-spi2-core, libxshmfence
+, libdrm, libxkbcommon, mesa }:
 
 let
   libPath = lib.makeLibraryPath [
@@ -15,24 +15,14 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "hyper";
-  version = "3.1.1";
+  version = "3.1.2";
 
   src = fetchurl {
     url = "https://github.com/vercel/hyper/releases/download/v${version}/hyper_${version}_amd64.deb";
-    sha256 = "0j999z649k63rnr1lpbansaxnkrhrp73jdrdmslgnwbh7z1wsp9p";
+    sha256 = "1mixy9hlgdbbnwdgidady7q828dkf09lx1pacwxw386jj7kp4y5g";
   };
 
-  buildInputs = [ copyDesktopItems dpkg ];
-
-  desktopItems = makeDesktopItem {
-    type = "Application";
-    name = pname;
-    desktopName = "Hyper";
-    genericName = "Hyper Terminal";
-    exec = "hyper";
-    icon = "hyper";
-    categories = "System;TerminalEmulator;";
-  };
+  nativeBuildInputs = [ dpkg ];
 
   unpackPhase = ''
     mkdir pkg
@@ -49,7 +39,8 @@ stdenv.mkDerivation rec {
 
     mv usr/* "$out/"
 
-    copyDesktopItems ${desktopItems}/share/applications/* $out/share/applications/
+    substituteInPlace $out/share/applications/hyper.desktop \
+      --replace "/opt/Hyper/hyper" "hyper"
   '';
 
   dontPatchELF = true;
