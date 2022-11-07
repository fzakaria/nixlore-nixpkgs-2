From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] lasem: Clean up the expression
Date: Mon, 07 Nov 2022 19:05:01 +0000
Message-ID: <200071.patch.45a18c5c6a15@nixpkgs.nixlore.dev>
In-Reply-To: <200071@nixpkgs.nixlore.dev>
References: <200071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200071/commits/45a18c5c6a15b3c6b0187cfbeb289f32ebf1859d
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Format with nixpkgs-fmt.
- Add flex & bison to rebuild the parser code from tarball.
- Add GNOME to maintainers.
---
 pkgs/development/libraries/lasem/default.nix | 40 +++++++++++++++-----
 1 file changed, 31 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/libraries/lasem/default.nix b/pkgs/development/libraries/lasem/default.nix
index 9c49429ece45..2905dad0d86e 100644
--- a/pkgs/development/libraries/lasem/default.nix
+++ b/pkgs/development/libraries/lasem/default.nix
@@ -1,5 +1,18 @@
-{ fetchurl, lib, stdenv, pkg-config, intltool, gobject-introspection, glib, gdk-pixbuf
-, libxml2, cairo, pango, gnome }:
+{ stdenv
+, lib
+, fetchurl
+, pkg-config
+, intltool
+, bison
+, flex
+, gobject-introspection
+, glib
+, gdk-pixbuf
+, libxml2
+, cairo
+, pango
+, gnome
+}:
 
 stdenv.mkDerivation rec {
   pname = "lasem";
@@ -12,10 +25,20 @@ stdenv.mkDerivation rec {
     sha256 = "0fds3fsx84ylsfvf55zp65y8xqjj5n8gbhcsk02vqglivk7izw4v";
   };
 
-  nativeBuildInputs = [ pkg-config intltool gobject-introspection ];
+  nativeBuildInputs = [
+    pkg-config
+    intltool
+    bison
+    flex
+    gobject-introspection
+  ];
 
   propagatedBuildInputs = [
-    glib gdk-pixbuf libxml2 cairo pango
+    glib
+    gdk-pixbuf
+    libxml2
+    cairo
+    pango
   ];
 
   enableParallelBuilding = true;
@@ -28,12 +51,11 @@ stdenv.mkDerivation rec {
     };
   };
 
-  meta = {
+  meta = with lib; {
     description = "SVG and MathML rendering library";
-
     homepage = "https://wiki.gnome.org/Projects/Lasem";
-    license = lib.licenses.gpl2Plus;
-
-    platforms = lib.platforms.unix;
+    license = licenses.gpl2Plus;
+    maintainers = teams.gnome.members;
+    platforms = platforms.unix;
   };
 }
