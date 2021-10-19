From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] clutter: enable experimental Wayland compositor
Date: Tue, 19 Oct 2021 14:05:57 +0000
Message-ID: <142214.patch.c0aa96d07775@nixpkgs.nixlore.dev>
In-Reply-To: <142214@nixpkgs.nixlore.dev>
References: <142214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142214/commits/c0aa96d07775250ae2634f54e6f10682c9480595
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also reformat the expression for easier future diffs.
---
 .../development/libraries/clutter/default.nix | 96 +++++++++++++------
 1 file changed, 67 insertions(+), 29 deletions(-)

diff --git a/pkgs/development/libraries/clutter/default.nix b/pkgs/development/libraries/clutter/default.nix
index aacb8581c8fc..56a28b80e246 100644
--- a/pkgs/development/libraries/clutter/default.nix
+++ b/pkgs/development/libraries/clutter/default.nix
@@ -1,30 +1,69 @@
-{ lib, stdenv, fetchurl, pkg-config, libGLU, libGL, libX11, libXext, libXfixes
-, libXdamage, libXcomposite, libXi, libxcb, cogl, pango, atk, json-glib
-, gobject-introspection, gtk3, gnome, libinput, libgudev, libxkbcommon
+{ lib
+, stdenv
+, fetchurl
+, pkg-config
+, libGLU
+, libGL
+, libX11
+, libXext
+, libXfixes
+, libXdamage
+, libXcomposite
+, libXi
+, libxcb
+, cogl
+, pango
+, atk
+, json-glib
+, gobject-introspection
+, gtk3
+, gnome
+, libinput
+, libgudev
+, libxkbcommon
 }:
 
-let
+stdenv.mkDerivation rec {
   pname = "clutter";
   version = "1.26.4";
-in
-stdenv.mkDerivation rec {
-  name = "${pname}-${version}";
 
   src = fetchurl {
-    url = "mirror://gnome/sources/${pname}/${lib.versions.majorMinor version}/${name}.tar.xz";
+    url = "mirror://gnome/sources/${pname}/${lib.versions.majorMinor version}/${pname}-${version}.tar.xz";
     sha256 = "1rn4cd1an6a9dfda884aqpcwcgq8dgydpqvb19nmagw4b70zlj4b";
   };
 
   outputs = [ "out" "dev" ];
 
-  buildInputs = [ gtk3 ];
-  nativeBuildInputs = [ pkg-config ];
-  propagatedBuildInputs =
-    [ libX11 libGL libGLU libXext libXfixes libXdamage libXcomposite libXi cogl pango
-      atk json-glib gobject-introspection libxcb libinput libgudev libxkbcommon
-    ];
+  buildInputs = [
+    gtk3
+  ];
+  nativeBuildInputs = [
+    pkg-config
+  ];
+  propagatedBuildInputs = [
+    libX11
+    libGL
+    libGLU
+    libXext
+    libXfixes
+    libXdamage
+    libXcomposite
+    libXi
+    cogl
+    pango
+    atk
+    json-glib
+    gobject-introspection
+    libxcb
+    libinput
+    libgudev
+    libxkbcommon
+  ];
 
-  configureFlags = [ "--enable-introspection" ]; # needed by muffin AFAIK
+  configureFlags = [
+    "--enable-introspection" # needed by muffin AFAIK
+    "--enable-wayland-compositor"
+  ];
 
   #doCheck = true; # no tests possible without a display
 
@@ -38,25 +77,24 @@ stdenv.mkDerivation rec {
   meta = {
     description = "Library for creating fast, dynamic graphical user interfaces";
 
-    longDescription =
-      '' Clutter is free software library for creating fast, compelling,
-         portable, and dynamic graphical user interfaces.  It is a core part
-         of MeeGo, and is supported by the open source community.  Its
-         development is sponsored by Intel.
+    longDescription = ''
+      Clutter is free software library for creating fast, compelling,
+       portable, and dynamic graphical user interfaces.  It is a core part
+       of MeeGo, and is supported by the open source community.  Its
+       development is sponsored by Intel.
 
-         Clutter uses OpenGL for rendering (and optionally OpenGL|ES for use
-         on mobile and embedded platforms), but wraps an easy to use,
-         efficient, flexible API around GL's complexity.
+       Clutter uses OpenGL for rendering (and optionally OpenGL|ES for use
+       on mobile and embedded platforms), but wraps an easy to use,
+       efficient, flexible API around GL's complexity.
 
-         Clutter enforces no particular user interface style, but provides a
-         rich, generic foundation for higher-level toolkits tailored to
-         specific needs.
-      '';
+       Clutter enforces no particular user interface style, but provides a
+       rich, generic foundation for higher-level toolkits tailored to
+       specific needs.
+    '';
 
     license = lib.licenses.lgpl2Plus;
     homepage = "http://www.clutter-project.org/";
-
-    maintainers = with lib.maintainers; [ ];
+    maintainers = with lib.maintainers; [ doronbehar ];
     platforms = lib.platforms.mesaPlatforms;
   };
 }
