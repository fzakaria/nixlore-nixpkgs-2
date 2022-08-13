From: "Daniel Nagy" <danielnagy@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] imlib2: Add Postscript support via libspectre
Date: Sat, 13 Aug 2022 20:29:53 +0000
Message-ID: <186492.patch.08430b2fe14d@nixpkgs.nixlore.dev>
In-Reply-To: <186492@nixpkgs.nixlore.dev>
References: <186492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186492/commits/08430b2fe14d8ebe014696723143b575b19a0e29
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/imlib2/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/imlib2/default.nix b/pkgs/development/libraries/imlib2/default.nix
index 1b760180a146..8455c06ba253 100644
--- a/pkgs/development/libraries/imlib2/default.nix
+++ b/pkgs/development/libraries/imlib2/default.nix
@@ -1,6 +1,7 @@
 { lib, stdenv, fetchurl
 # Image file formats
 , libjpeg, libtiff, giflib, libpng, libwebp, libjxl
+, libspectre
 # imlib2 can load images from ID3 tags.
 , libid3tag, librsvg, libheif
 , freetype , bzip2, pkg-config
@@ -10,6 +11,7 @@
 , svgSupport ? !stdenv.isDarwin
 , heifSupport ? !stdenv.isDarwin
 , jxlSupport ? true
+, psSupport ? true
 
 # for passthru.tests
 , libcaca
@@ -39,7 +41,8 @@ stdenv.mkDerivation rec {
   ] ++ optional x11Support xlibsWrapper
     ++ optional heifSupport libheif
     ++ optional svgSupport librsvg
-    ++ optional jxlSupport libjxl;
+    ++ optional jxlSupport libjxl
+    ++ optional psSupport libspectre;
 
   nativeBuildInputs = [ pkg-config ];
 
