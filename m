From: "MultisampledNight" <contact@multisamplednight.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] inkscape: 1.2.2 -> 1.3
Date: Mon, 21 Aug 2023 15:02:50 +0000
Message-ID: <250555.patch.8b16328096a3@nixpkgs.nixlore.dev>
In-Reply-To: <250555@nixpkgs.nixlore.dev>
References: <250555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250555/commits/8b16328096a36c58671f298a8f65a61a9b51c8d6
X-GitHub-Login: MultisampledNight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.com/inkscape/inkscape/-/releases/INKSCAPE_1_3
---
 pkgs/applications/graphics/inkscape/default.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/graphics/inkscape/default.nix b/pkgs/applications/graphics/inkscape/default.nix
index 3e1e482bb39c..836ba9193676 100644
--- a/pkgs/applications/graphics/inkscape/default.nix
+++ b/pkgs/applications/graphics/inkscape/default.nix
@@ -5,6 +5,7 @@
 , cairo
 , cmake
 , desktopToDarwinBundle
+, double-conversion
 , fetchurl
 , gettext
 , ghostscript
@@ -19,6 +20,7 @@
 , lcms
 , lib2geom
 , libcdr
+, libepoxy
 , libexif
 , libpng
 , librevenge
@@ -59,11 +61,11 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "inkscape";
-  version = "1.2.2";
+  version = "1.3";
 
   src = fetchurl {
-    url = "https://media.inkscape.org/dl/resources/file/inkscape-${version}.tar.xz";
-    sha256 = "oMf9DQPAohU15kjvMB3PgN18/B81ReUQZfvxuj7opcQ=";
+    url = "https://inkscape.org/release/inkscape-${version}/source/archive/xz/dl/inkscape-${version}.tar.xz";
+    sha256 = "sha256-v08oawJeAWm4lIzBTVGZqbTCBNdhyJTEtISWVx7HYwc=";
   };
 
   # Inkscape hits the ARGMAX when linking on macOS. It appears to be
@@ -114,6 +116,7 @@ stdenv.mkDerivation rec {
   buildInputs = [
     boehmgc
     boost
+    double-conversion
     gettext
     glib
     glibmm
@@ -123,6 +126,7 @@ stdenv.mkDerivation rec {
     lcms
     lib2geom
     libcdr
+    libepoxy
     libexif
     libpng
     librevenge
