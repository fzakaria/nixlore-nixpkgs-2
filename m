From: "fortuneteller2k" <lythe1107@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] awesome: format file
Date: Fri, 30 Sep 2022 16:23:23 +0000
Message-ID: <193739.patch.fb8ad018b06b@nixpkgs.nixlore.dev>
In-Reply-To: <193739@nixpkgs.nixlore.dev>
References: <193739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193739/commits/fb8ad018b06bdeefd4c869a5ecd4b2921295833e
X-GitHub-Login: moni-dz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../window-managers/awesome/default.nix       | 93 ++++++++++++++-----
 1 file changed, 70 insertions(+), 23 deletions(-)

diff --git a/pkgs/applications/window-managers/awesome/default.nix b/pkgs/applications/window-managers/awesome/default.nix
index b19f17275ad6..ac7f366a6b6f 100644
--- a/pkgs/applications/window-managers/awesome/default.nix
+++ b/pkgs/applications/window-managers/awesome/default.nix
@@ -1,20 +1,45 @@
-{ lib, stdenv, fetchFromGitHub, fetchpatch
-, lua, cairo, librsvg, cmake, imagemagick, pkg-config, gdk-pixbuf
-, xorg, libstartup_notification, libxdg_basedir, libpthreadstubs
-, xcb-util-cursor, makeWrapper, pango, gobject-introspection
-, which, dbus, nettools, git, doxygen
-, xmlto, docbook_xml_dtd_45, docbook_xsl, findXMLCatalogs
-, libxkbcommon, xcbutilxrm, hicolor-icon-theme
+{ lib
+, stdenv
+, fetchFromGitHub
+, fetchpatch
+, lua
+, cairo
+, librsvg
+, cmake
+, imagemagick
+, pkg-config
+, gdk-pixbuf
+, xorg
+, libstartup_notification
+, libxdg_basedir
+, libpthreadstubs
+, xcb-util-cursor
+, makeWrapper
+, pango
+, gobject-introspection
+, which
+, dbus
+, nettools
+, git
+, doxygen
+, xmlto
+, docbook_xml_dtd_45
+, docbook_xsl
+, findXMLCatalogs
+, libxkbcommon
+, xcbutilxrm
+, hicolor-icon-theme
 , asciidoctor
 , fontsConf
-, gtk3Support ? false, gtk3 ? null
+, gtk3Support ? false
+, gtk3 ? null
 }:
 
 # needed for beautiful.gtk to work
 assert gtk3Support -> gtk3 != null;
 
 let
-  luaEnv = lua.withPackages(ps: [ ps.lgi ps.ldoc ]);
+  luaEnv = lua.withPackages (ps: [ ps.lgi ps.ldoc ]);
 in
 
 stdenv.mkDerivation rec {
@@ -49,8 +74,10 @@ stdenv.mkDerivation rec {
     imagemagick
     makeWrapper
     pkg-config
-    xmlto docbook_xml_dtd_45
-    docbook_xsl findXMLCatalogs
+    xmlto
+    docbook_xml_dtd_45
+    docbook_xsl
+    findXMLCatalogs
     asciidoctor
   ];
 
@@ -59,14 +86,34 @@ stdenv.mkDerivation rec {
   FONTCONFIG_FILE = toString fontsConf;
 
   propagatedUserEnvPkgs = [ hicolor-icon-theme ];
-  buildInputs = [ cairo librsvg dbus gdk-pixbuf gobject-introspection
-                  git luaEnv libpthreadstubs libstartup_notification
-                  libxdg_basedir lua nettools pango xcb-util-cursor
-                  xorg.libXau xorg.libXdmcp xorg.libxcb xorg.libxshmfence
-                  xorg.xcbutil xorg.xcbutilimage xorg.xcbutilkeysyms
-                  xorg.xcbutilrenderutil xorg.xcbutilwm libxkbcommon
-                  xcbutilxrm ]
-                  ++ lib.optional gtk3Support gtk3;
+  buildInputs = [
+    cairo
+    librsvg
+    dbus
+    gdk-pixbuf
+    gobject-introspection
+    git
+    luaEnv
+    libpthreadstubs
+    libstartup_notification
+    libxdg_basedir
+    lua
+    nettools
+    pango
+    xcb-util-cursor
+    xorg.libXau
+    xorg.libXdmcp
+    xorg.libxcb
+    xorg.libxshmfence
+    xorg.xcbutil
+    xorg.xcbutilimage
+    xorg.xcbutilkeysyms
+    xorg.xcbutilrenderutil
+    xorg.xcbutilwm
+    libxkbcommon
+    xcbutilxrm
+  ]
+  ++ lib.optional gtk3Support gtk3;
 
   cmakeFlags = [
     #"-DGENERATE_MANPAGES=ON"
@@ -78,7 +125,7 @@ stdenv.mkDerivation rec {
   # LUA_CPATH and LUA_PATH are used only for *building*, see the --search flags
   # below for how awesome finds the libraries it needs at runtime.
   LUA_CPATH = "${luaEnv}/lib/lua/${lua.luaversion}/?.so";
-  LUA_PATH  = "${luaEnv}/share/lua/${lua.luaversion}/?.lua;;";
+  LUA_PATH = "${luaEnv}/share/lua/${lua.luaversion}/?.lua;;";
 
   postInstall = ''
     # Don't use wrapProgram or the wrapper will duplicate the --search
@@ -100,9 +147,9 @@ stdenv.mkDerivation rec {
 
   meta = with lib; {
     description = "Highly configurable, dynamic window manager for X";
-    homepage    = "https://awesomewm.org/";
-    license     = licenses.gpl2Plus;
+    homepage = "https://awesomewm.org/";
+    license = licenses.gpl2Plus;
     maintainers = with maintainers; [ lovek323 rasendubi ];
-    platforms   = platforms.linux;
+    platforms = platforms.linux;
   };
 }
