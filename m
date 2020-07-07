From: =?utf-8?q?Jos=C3=A9_Romildo_Malaquias?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/47] deepin.dde-daemon: sort dependence list
Date: Tue, 07 Jul 2020 19:35:51 +0000
Message-ID: <92625.patch.963ddb04d1de@nixpkgs.nixlore.dev>
In-Reply-To: <92625@nixpkgs.nixlore.dev>
References: <92625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92625/commits/963ddb04d1deee9126452cee66e0beef39ad6b38
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/deepin/dde-daemon/default.nix | 45 ++++++++++-----------
 1 file changed, 22 insertions(+), 23 deletions(-)

diff --git a/pkgs/desktops/deepin/dde-daemon/default.nix b/pkgs/desktops/deepin/dde-daemon/default.nix
index c4edcef15af3..586b0235ad1a 100644
--- a/pkgs/desktops/deepin/dde-daemon/default.nix
+++ b/pkgs/desktops/deepin/dde-daemon/default.nix
@@ -2,35 +2,35 @@
 , buildGoPackage
 , fetchFromGitHub
 , fetchpatch
-, pkgconfig
-, go-dbus-factory
-, go-gir-generator
-, go-lib
-, deepin-gettext-tools
-, gettext
+, alsaLib
 , dde-api
+, deepin
+, deepin-desktop-base
 , deepin-desktop-schemas
+, deepin-gettext-tools
 , deepin-wallpapers
-, deepin-desktop-base
-, alsaLib
+, gettext
 , glib
+, glibc
+, go
+, go-dbus-factory
+, go-gir-generator
+, go-lib
 , gtk3
+, hicolor-icon-theme
 , libgudev
 , libinput
 , libnl
 , librsvg
 , linux-pam
+, makeWrapper
 , networkmanager
+, pkg-config
 , pulseaudio
 , python3
-, hicolor-icon-theme
-, glibc
 , tzdata
-, go
-, deepin
-, makeWrapper
-, xkeyboard_config
 , wrapGAppsHook
+, xkeyboard_config
 }:
 
 buildGoPackage rec {
@@ -57,35 +57,34 @@ buildGoPackage rec {
   goDeps = ./deps.nix;
 
   nativeBuildInputs = [
-    pkgconfig
     deepin-gettext-tools
+    deepin.setupHook
     gettext
+    makeWrapper
     networkmanager
     networkmanager.dev
+    pkg-config
     python3
-    makeWrapper
     wrapGAppsHook
-    deepin.setupHook
   ];
 
   buildInputs = [
-    go-dbus-factory
-    go-gir-generator
-    go-lib
-    linux-pam
-
     alsaLib
     dde-api
     deepin-desktop-base
     deepin-desktop-schemas
     deepin-wallpapers
     glib
-    libgudev
+    go-dbus-factory
+    go-gir-generator
+    go-lib
     gtk3
     hicolor-icon-theme
+    libgudev
     libinput
     libnl
     librsvg
+    linux-pam
     pulseaudio
     tzdata
     xkeyboard_config
