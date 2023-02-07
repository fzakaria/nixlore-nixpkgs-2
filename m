From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] vips: Switch to Meson
Date: Tue, 07 Feb 2023 07:30:11 +0000
Message-ID: <215074.patch.3fb9672b71c6@nixpkgs.nixlore.dev>
In-Reply-To: <215074@nixpkgs.nixlore.dev>
References: <215074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215074/commits/3fb9672b71c61854fbdddfc8be9c7159d1c1ea55
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Meson is the preferred build system since 8.13.
---
 pkgs/tools/graphics/vips/default.nix | 20 ++++++++++++++------
 1 file changed, 14 insertions(+), 6 deletions(-)

diff --git a/pkgs/tools/graphics/vips/default.nix b/pkgs/tools/graphics/vips/default.nix
index 14831c70b047..35d00a97a84a 100644
--- a/pkgs/tools/graphics/vips/default.nix
+++ b/pkgs/tools/graphics/vips/default.nix
@@ -9,8 +9,10 @@
 , python3
 , fetchFromGitHub
 , fetchpatch
-, autoreconfHook
+, meson
+, ninja
 , gtk-doc
+, docbook-xsl-nons
 , gobject-introspection
   # Optional dependencies
 , libjpeg
@@ -40,7 +42,7 @@ stdenv.mkDerivation rec {
   pname = "vips";
   version = "8.13.3";
 
-  outputs = [ "bin" "out" "man" "dev" ];
+  outputs = [ "bin" "out" "man" "dev" "devdoc" ];
 
   src = fetchFromGitHub {
     owner = "libvips";
@@ -56,8 +58,10 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [
     pkg-config
-    autoreconfHook
+    meson
+    ninja
     gtk-doc
+    docbook-xsl-nons
     gobject-introspection
   ];
 
@@ -95,9 +99,13 @@ stdenv.mkDerivation rec {
     glib
   ];
 
-  autoreconfPhase = ''
-    NOCONFIGURE=1 ./autogen.sh
-  '';
+  mesonFlags = [
+    "-Dgtk_doc=true"
+    "-Dcgif=disabled"
+    "-Dspng=disabled"
+    "-Dpdfium=disabled"
+    "-Dnifti=disabled"
+  ];
 
   meta = with lib; {
     homepage = "https://libvips.github.io/libvips/";
