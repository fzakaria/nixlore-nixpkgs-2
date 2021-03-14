From: "Jakub Janczak" <jakub.janczak@scrive.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] imagemagick: adding ability to disable X11 support
Date: Sun, 14 Mar 2021 11:04:28 +0000
Message-ID: <116301.patch.326a589064be@nixpkgs.nixlore.dev>
In-Reply-To: <116301@nixpkgs.nixlore.dev>
References: <116301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116301/commits/326a589064be27ed03cd4407b47762ba0e29c743
X-GitHub-Login: kubek2k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/ImageMagick/7.0.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/graphics/ImageMagick/7.0.nix b/pkgs/applications/graphics/ImageMagick/7.0.nix
index 58c47721b6b1..da5c9510ea82 100644
--- a/pkgs/applications/graphics/ImageMagick/7.0.nix
+++ b/pkgs/applications/graphics/ImageMagick/7.0.nix
@@ -1,7 +1,7 @@
 { lib, stdenv, fetchFromGitHub, pkg-config, libtool
 , bzip2, zlib, libX11, libXext, libXt, fontconfig, freetype, ghostscript, libjpeg, djvulibre
 , lcms2, openexr, libpng, librsvg, libtiff, libxml2, openjpeg, libwebp, libheif
-, ApplicationServices
+, ApplicationServices, x11Support ? true
 }:
 
 let
@@ -48,6 +48,7 @@ stdenv.mkDerivation {
       ]
     ++ lib.optionals stdenv.hostPlatform.isMinGW
       [ "--enable-static" "--disable-shared" ] # due to libxml2 being without DLLs ATM
+    ++ lib.optionals (!x11Support) ["--without-x"]
     ;
 
   nativeBuildInputs = [ pkg-config libtool ];
@@ -62,7 +63,7 @@ stdenv.mkDerivation {
 
   propagatedBuildInputs =
     [ bzip2 freetype libjpeg lcms2 ]
-    ++ lib.optionals (!stdenv.hostPlatform.isMinGW)
+    ++ lib.optionals (x11Support && !stdenv.hostPlatform.isMinGW)
       [ libX11 libXext libXt libwebp ]
     ;
 
