From: "Louis Tim Larsen" <louis@louis.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] [WIP] xfce.xfce4-vala-panel-appmenu-plugin: 0.7.3.0 -> 0.7.3.2
Date: Fri, 07 Aug 2020 23:29:21 +0000
Message-ID: <94903.patch.82bc708fbe89@nixpkgs.nixlore.dev>
In-Reply-To: <94903@nixpkgs.nixlore.dev>
References: <94903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94903/commits/82bc708fbe89a4585d389dbbbc8544c0cf9298ff
X-GitHub-Login: LouisDK1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../appmenu-gtk-module.nix                          |  4 ++--
 .../xfce4-vala-panel-appmenu-plugin/default.nix     | 13 +++++++------
 2 files changed, 9 insertions(+), 8 deletions(-)

diff --git a/pkgs/desktops/xfce/panel-plugins/xfce4-vala-panel-appmenu-plugin/appmenu-gtk-module.nix b/pkgs/desktops/xfce/panel-plugins/xfce4-vala-panel-appmenu-plugin/appmenu-gtk-module.nix
index 39393dd39e9f..4fe692bdc455 100644
--- a/pkgs/desktops/xfce/panel-plugins/xfce4-vala-panel-appmenu-plugin/appmenu-gtk-module.nix
+++ b/pkgs/desktops/xfce/panel-plugins/xfce4-vala-panel-appmenu-plugin/appmenu-gtk-module.nix
@@ -1,7 +1,7 @@
 { stdenv, fetchFromGitHub, cmake, vala, glib, gtk2, gtk3 }:
 stdenv.mkDerivation rec {
   pname = "vala-panel-appmenu-xfce";
-  version = "0.6.94";
+  version = "0.7.3.2";
 
   src = "${fetchFromGitHub {
     owner = "rilian-la-te";
@@ -25,7 +25,7 @@ stdenv.mkDerivation rec {
 
   meta = with stdenv.lib; {
     description = "Port of the Unity GTK Module";
-    license = licenses.lgpl3;
+    license = licenses.lgpl3Only;
     maintainers = with maintainers; [ jD91mZM2 ];
   };
 }
diff --git a/pkgs/desktops/xfce/panel-plugins/xfce4-vala-panel-appmenu-plugin/default.nix b/pkgs/desktops/xfce/panel-plugins/xfce4-vala-panel-appmenu-plugin/default.nix
index 525bd6e5fd7d..1893ad36e97b 100644
--- a/pkgs/desktops/xfce/panel-plugins/xfce4-vala-panel-appmenu-plugin/default.nix
+++ b/pkgs/desktops/xfce/panel-plugins/xfce4-vala-panel-appmenu-plugin/default.nix
@@ -1,10 +1,10 @@
 { stdenv, fetchFromGitHub, substituteAll, callPackage, pkgconfig, cmake, vala, libxml2,
   glib, pcre, gtk2, gtk3, xorg, libxkbcommon, epoxy, at-spi2-core, dbus-glib, bamf,
-  xfce, libwnck3, libdbusmenu, gobject-introspection }:
+  xfce, libwnck3, libdbusmenu, gobject-introspection, harfbuzz }:
 
 stdenv.mkDerivation rec {
   pname = "xfce4-vala-panel-appmenu-plugin";
-  version = "0.7.3";
+  version = "0.7.3.2";
 
   src = fetchFromGitHub {
     owner = "rilian-la-te";
@@ -12,14 +12,14 @@ stdenv.mkDerivation rec {
     rev = version;
     fetchSubmodules = true;
 
-    sha256 = "06rykdr2c9rnzxwinwdynd73v9wf0gjkx6qfva7sx2n94ajsdnaw";
+    sha256 = "0xxn3zs60a9nfix8wrdp056wviq281cm1031hznzf1l38lp3wr5p";
   };
 
   nativeBuildInputs = [ pkgconfig cmake vala libxml2.bin ];
   buildInputs = [ (callPackage ./appmenu-gtk-module.nix {})
                   glib pcre gtk2 gtk3 xorg.libpthreadstubs xorg.libXdmcp libxkbcommon epoxy
                   at-spi2-core dbus-glib bamf xfce.xfce4panel_gtk3 xfce.libxfce4util xfce.xfconf
-                  libwnck3 libdbusmenu gobject-introspection ];
+                  libwnck3 libdbusmenu gobject-introspection harfbuzz ];
 
   patches = [
     (substituteAll {
@@ -28,6 +28,8 @@ stdenv.mkDerivation rec {
     })
   ];
 
+  configureFlags = [ "CPPFLAGS=-I${harfbuzz}/include/harfbuzz" ];
+
   cmakeFlags = [
       "-DENABLE_XFCE=ON"
       "-DENABLE_BUDGIE=OFF"
@@ -49,8 +51,7 @@ stdenv.mkDerivation rec {
 
   meta = with stdenv.lib; {
     description = "Global Menu applet for XFCE4";
-    license = licenses.lgpl3;
+    license = licenses.lgpl3Only;
     maintainers = with maintainers; [ jD91mZM2 ];
-    broken = true;
   };
 }
