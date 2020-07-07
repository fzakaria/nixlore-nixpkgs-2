From: =?utf-8?q?Jos=C3=A9_Romildo_Malaquias?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/47] deepin.dde-dock: 5.0.0 -> 5.1.0.11
Date: Tue, 07 Jul 2020 19:35:59 +0000
Message-ID: <92625.patch.53f0a292ef45@nixpkgs.nixlore.dev>
In-Reply-To: <92625@nixpkgs.nixlore.dev>
References: <92625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92625/commits/53f0a292ef4528bb08e602d2009e9c158a8743e1
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/deepin/dde-dock/default.nix | 45 ++++++++++++-----------
 1 file changed, 24 insertions(+), 21 deletions(-)

diff --git a/pkgs/desktops/deepin/dde-dock/default.nix b/pkgs/desktops/deepin/dde-dock/default.nix
index 68f2caa63191..d1ca13c544e7 100644
--- a/pkgs/desktops/deepin/dde-dock/default.nix
+++ b/pkgs/desktops/deepin/dde-dock/default.nix
@@ -2,43 +2,44 @@
 , mkDerivation
 , fetchFromGitHub
 , cmake
-, pkgconfig
-, qttools
-, qtx11extras
-, qtsvg
-, polkit
-, gsettings-qt
-, dtkcore
-, dtkwidget
-, dde-qt-dbus-factory
-, dde-network-utils
+, pkg-config
 , dde-daemon
+, dde-network-utils
+, dde-qt-dbus-factory
+, deepin
 , deepin-desktop-schemas
-, xorg
+, dtkcore
+, dtkgui
+, dtkwidget
 , glib
-, wrapGAppsHook
-, deepin
+, gsettings-qt
+, libdbusmenu
+, makeWrapper
 , plugins ? [ ]
+, polkit
+, qtsvg
+, qttools
+, qtx11extras
 , symlinkJoin
-, makeWrapper
-, libdbusmenu
+, wrapGAppsHook
+, xorg
 }:
 
 let
   unwrapped = mkDerivation rec {
     pname = "dde-dock";
-    version = "5.0.0";
+    version = "5.1.0.11";
 
     src = fetchFromGitHub {
       owner = "linuxdeepin";
       repo = pname;
       rev = version;
-      sha256 = "12dshsqhzajnxm7r53qg0c84b6xlj313qnssnx2m25z4jdp5i7pr";
+      sha256 = "0ksrilmjypm5b069ra51i0dwr818h6ddsnhp9h5h47mpwg74kx7c";
     };
 
     nativeBuildInputs = [
       cmake
-      pkgconfig
+      pkg-config
       qttools
       wrapGAppsHook
       deepin.setupHook
@@ -50,6 +51,7 @@ let
       dde-qt-dbus-factory
       deepin-desktop-schemas
       dtkcore
+      dtkgui
       dtkwidget
       glib
       gsettings-qt
@@ -57,9 +59,7 @@ let
       polkit
       qtsvg
       qtx11extras
-      xorg.libXdmcp
       xorg.libXtst
-      xorg.libpthreadstubs
     ];
 
     patches = [
@@ -74,7 +74,8 @@ let
       fixPath $out                 /usr                         dde-dock.pc
       fixPath $out                 /usr/bin/dde-dock            frame/com.deepin.dde.Dock.service
       fixPath $out                 /usr/share/dbus-1            CMakeLists.txt
-      fixPath ${dde-daemon}        /usr/lib/deepin-daemon       frame/item/showdesktopitem.cpp
+      fixPath ${dde-daemon}        /usr/lib/deepin-daemon       plugins/show-desktop/showdesktopplugin.cpp
+      fixPath ${dde-daemon}        /usr/lib/deepin-daemon       frame/panel/mainpanelcontrol.cpp
       fixPath ${dde-network-utils} /usr/share/dde-network-utils frame/main.cpp
       fixPath ${polkit}            /usr/bin/pkexec              plugins/overlay-warning/overlay-warning-plugin.cpp
 
@@ -87,6 +88,8 @@ let
     dontWrapQtApps = true;
 
     preFixup = ''
+      glib-compile-schemas ${glib.makeSchemaPath "$out" "${pname}-${version}"}
+
       gappsWrapperArgs+=(
         "''${qtWrapperArgs[@]}"
       )
