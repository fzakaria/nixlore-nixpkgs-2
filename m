From: =?utf-8?q?Fabian_George_Dr=C3=B6ge?= <fabian.g.droege@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] hyper: fix deb hash Fixes ownload of old cached deb package and addition of "new" dependencies.
Date: Mon, 02 Aug 2021 08:59:04 +0000
Message-ID: <132395.patch.001b6fcf7381@nixpkgs.nixlore.dev>
In-Reply-To: <132395@nixpkgs.nixlore.dev>
References: <132395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132395/commits/001b6fcf7381e4476aa1ece1c74c13f2d4105ff5
X-GitHub-Login: FabianGD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/terminal-emulators/hyper/default.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/terminal-emulators/hyper/default.nix b/pkgs/applications/terminal-emulators/hyper/default.nix
index 60f92612cef2..1e9016ffdc5e 100644
--- a/pkgs/applications/terminal-emulators/hyper/default.nix
+++ b/pkgs/applications/terminal-emulators/hyper/default.nix
@@ -2,15 +2,16 @@
 , gdk-pixbuf, gnome2, gtk3, cairo, freetype, fontconfig, dbus, libXi, libXcursor
 , libXdamage, libXrandr, libXcomposite, libXext, libXfixes, libXrender, libX11, libXtst
 , libXScrnSaver, libxcb, nss, nspr, alsa-lib, cups, expat, udev, libpulseaudio
-, at-spi2-atk }:
+, at-spi2-atk, at-spi2-core, libxshmfence, libdrm, libxkbcommon, mesa }:
 
 let
   libPath = lib.makeLibraryPath [
     stdenv.cc.cc gtk3 gnome2.GConf atk glib pango gdk-pixbuf cairo freetype fontconfig dbus
     libXi libXcursor libXdamage libXrandr libXcomposite libXext libXfixes libxcb
     libXrender libX11 libXtst libXScrnSaver nss nspr alsa-lib cups expat udev libpulseaudio
-    at-spi2-atk
+    at-spi2-atk at-spi2-core libxshmfence libdrm libxkbcommon mesa
   ];
+
   name = "hyper";
   desktopItem = makeDesktopItem {
     type = "Application";
@@ -28,8 +29,8 @@ stdenv.mkDerivation rec {
   version = "3.1.1";
 
   src = fetchurl {
-    url = "https://github.com/zeit/hyper/releases/download/${version}/hyper_${version}_amd64.deb";
-    sha256 = "0fv4wv5f8nc739bna83qxmgrvvbyq4w9ch764q2f12wjygrz336p";
+    url = "https://github.com/vercel/hyper/releases/download/v${version}/hyper_${version}_amd64.deb";
+    sha256 = "0j999z649k63rnr1lpbansaxnkrhrp73jdrdmslgnwbh7z1wsp9p";
   };
   nativeBuildInputs = [ copyDesktopItems ];
 
