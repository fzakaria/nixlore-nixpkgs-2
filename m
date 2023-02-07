From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] vips: don't build gtk_doc on Darwin
Date: Tue, 07 Feb 2023 07:30:13 +0000
Message-ID: <215074.patch.b872c2ad6ada@nixpkgs.nixlore.dev>
In-Reply-To: <215074@nixpkgs.nixlore.dev>
References: <215074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215074/commits/b872c2ad6ada8a23e4814fc26fab9f2de3243bfd
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise the build hangs.
---
 pkgs/tools/graphics/vips/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/graphics/vips/default.nix b/pkgs/tools/graphics/vips/default.nix
index 2f5ed8aad935..db44108112f3 100644
--- a/pkgs/tools/graphics/vips/default.nix
+++ b/pkgs/tools/graphics/vips/default.nix
@@ -41,7 +41,7 @@ stdenv.mkDerivation rec {
   pname = "vips";
   version = "8.14.1";
 
-  outputs = [ "bin" "out" "man" "dev" "devdoc" ];
+  outputs = [ "bin" "out" "man" "dev" ] ++ lib.optionals (!stdenv.isDarwin) [ "devdoc" ];
 
   src = fetchFromGitHub {
     owner = "libvips";
@@ -59,9 +59,10 @@ stdenv.mkDerivation rec {
     pkg-config
     meson
     ninja
-    gtk-doc
     docbook-xsl-nons
     gobject-introspection
+  ] ++ lib.optionals (!stdenv.isDarwin) [
+    gtk-doc
   ];
 
   buildInputs = [
@@ -99,11 +100,12 @@ stdenv.mkDerivation rec {
   ];
 
   mesonFlags = [
-    "-Dgtk_doc=true"
     "-Dcgif=disabled"
     "-Dspng=disabled"
     "-Dpdfium=disabled"
     "-Dnifti=disabled"
+  ] ++ lib.optionals (!stdenv.isDarwin) [
+    "-Dgtk_doc=true"
   ];
 
   meta = with lib; {
