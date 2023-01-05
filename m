From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] keybinder: disable python bindings
Date: Thu, 05 Jan 2023 21:58:39 +0000
Message-ID: <209231.patch.5da27ada7059@nixpkgs.nixlore.dev>
In-Reply-To: <209231@nixpkgs.nixlore.dev>
References: <209231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209231/commits/5da27ada70594617d401e36f72cb236b6f7650eb
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/keybinder/default.nix | 15 +++++++--------
 1 file changed, 7 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/libraries/keybinder/default.nix b/pkgs/development/libraries/keybinder/default.nix
index ce38c51a7788..e4318ebe6193 100644
--- a/pkgs/development/libraries/keybinder/default.nix
+++ b/pkgs/development/libraries/keybinder/default.nix
@@ -1,10 +1,8 @@
 { lib, stdenv, fetchFromGitHub, autoconf, automake, libtool, pkg-config, gnome
-, gtk-doc, gtk2, python2Packages, lua, gobject-introspection
+, gtk-doc, gtk2, lua, gobject-introspection
 }:
 
-let
-  inherit (python2Packages) python pygtk;
-in stdenv.mkDerivation rec {
+stdenv.mkDerivation rec {
   pname = "keybinder";
   version = "0.3.1";
 
@@ -16,13 +14,16 @@ in stdenv.mkDerivation rec {
   };
 
   nativeBuildInputs = [ pkg-config autoconf automake ];
+
   buildInputs = [
     libtool gnome.gnome-common gtk-doc gtk2
-    python pygtk lua gobject-introspection
+    lua gobject-introspection
   ];
 
+  configureFlags = [ "--disable-python" ];
+
   preConfigure = ''
-    ./autogen.sh --prefix="$out"
+    ./autogen.sh --prefix="$out" $configureFlags
   '';
 
   meta = with lib; {
@@ -36,8 +37,6 @@ in stdenv.mkDerivation rec {
       * A C library, ``libkeybinder``
       * Gobject-Introspection (gir)  generated bindings
       * Lua bindings, ``lua-keybinder``
-      * Python bindings, ``python-keybinder``
-      * An ``examples`` directory with programs in C, Lua, Python and Vala.
     '';
     homepage = "https://github.com/engla/keybinder/";
     license = licenses.gpl2Plus;
