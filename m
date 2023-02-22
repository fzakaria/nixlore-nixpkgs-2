From: "GenericNerdyUsername" <genericnerdyusername@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openscenegraph: switch from OCE to OCC
Date: Wed, 22 Feb 2023 16:04:45 +0000
Message-ID: <217709.patch.f46717a45d28@nixpkgs.nixlore.dev>
In-Reply-To: <217709@nixpkgs.nixlore.dev>
References: <217709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217709/commits/f46717a45d28c1457743f70e6c980aaf45e79205
X-GitHub-Login: GenericNerdyUsername
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/openscenegraph/default.nix      | 151 ++++++++++++------
 1 file changed, 101 insertions(+), 50 deletions(-)

diff --git a/pkgs/development/libraries/openscenegraph/default.nix b/pkgs/development/libraries/openscenegraph/default.nix
index 42bcf436b9a2..c892d7301704 100644
--- a/pkgs/development/libraries/openscenegraph/default.nix
+++ b/pkgs/development/libraries/openscenegraph/default.nix
@@ -1,29 +1,68 @@
-{ stdenv, lib, fetchFromGitHub, cmake, pkg-config, doxygen,
-  libX11, libXinerama, libXrandr, libGLU, libGL,
-  glib, ilmbase, libxml2, pcre, zlib,
-  AGL, Accelerate, Carbon, Cocoa, Foundation,
-  boost,
-  jpegSupport ? true, libjpeg,
-  exrSupport ? false, openexr,
-  gifSupport ? true, giflib,
-  pngSupport ? true, libpng,
-  tiffSupport ? true, libtiff,
-  gdalSupport ? false, gdal,
-  curlSupport ? true, curl,
-  colladaSupport ? false, collada-dom,
-  opencascadeSupport ? false, opencascade,
-  ffmpegSupport ? false, ffmpeg,
-  nvttSupport ? false, nvidia-texture-tools,
-  freetypeSupport ? true, freetype,
-  svgSupport ? false, librsvg,
-  pdfSupport ? false, poppler,
-  vncSupport ? false, libvncserver,
-  lasSupport ? false, libLAS,
-  luaSupport ? false, lua,
-  sdlSupport ? false, SDL2,
-  restSupport ? false, asio,
-  withApps ? false,
-  withExamples ? false, fltk,
+{ stdenv
+, lib
+, fetchFromGitHub
+, fetchpatch
+, cmake
+, pkg-config
+, doxygen
+, libX11
+, libXinerama
+, libXrandr
+, libGLU
+, libGL
+, glib
+, ilmbase
+, libxml2
+, pcre
+, zlib
+, AGL
+, Accelerate
+, Carbon
+, Cocoa
+, Foundation
+, boost
+, jpegSupport ? true
+, libjpeg
+, exrSupport ? false
+, openexr
+, gifSupport ? true
+, giflib
+, pngSupport ? true
+, libpng
+, tiffSupport ? true
+, libtiff
+, gdalSupport ? false
+, gdal
+, curlSupport ? true
+, curl
+, colladaSupport ? false
+, collada-dom
+, opencascadeSupport ? false
+, opencascade-occt
+, ffmpegSupport ? false
+, ffmpeg
+, nvttSupport ? false
+, nvidia-texture-tools
+, freetypeSupport ? true
+, freetype
+, svgSupport ? false
+, librsvg
+, pdfSupport ? false
+, poppler
+, vncSupport ? false
+, libvncserver
+, lasSupport ? false
+, libLAS
+, luaSupport ? false
+, lua
+, sdlSupport ? false
+, SDL2
+, restSupport ? false
+, asio
+, withApps ? false
+, withExamples ? false
+, fltk
+,
 }:
 
 stdenv.mkDerivation rec {
@@ -37,35 +76,47 @@ stdenv.mkDerivation rec {
     sha256 = "00i14h82qg3xzcyd8p02wrarnmby3aiwmz0z43l50byc9f8i05n1";
   };
 
+  patches = lib.optional opencascadeSupport (fetchpatch {
+    url = "https://github.com/openscenegraph/OpenSceneGraph/pull/1144.patch";
+    sha256 = "sha256-VR8YKOV/YihB5eEGZOGaIfJNrig1EPS/PJmpKsK284c=";
+  });
+
   nativeBuildInputs = [ pkg-config cmake doxygen ];
 
   buildInputs = lib.optionals (!stdenv.isDarwin) [
-    libX11 libXinerama libXrandr libGLU libGL
+    libX11
+    libXinerama
+    libXrandr
+    libGLU
+    libGL
   ] ++ [
-    glib ilmbase libxml2 pcre zlib
+    glib
+    ilmbase
+    libxml2
+    pcre
+    zlib
   ] ++ lib.optional jpegSupport libjpeg
-    ++ lib.optional exrSupport openexr
-    ++ lib.optional gifSupport giflib
-    ++ lib.optional pngSupport libpng
-    ++ lib.optional tiffSupport libtiff
-    ++ lib.optional gdalSupport gdal
-    ++ lib.optional curlSupport curl
-    ++ lib.optional colladaSupport collada-dom
-    ++ lib.optional opencascadeSupport opencascade
-    ++ lib.optional ffmpegSupport ffmpeg
-    ++ lib.optional nvttSupport nvidia-texture-tools
-    ++ lib.optional freetypeSupport freetype
-    ++ lib.optional svgSupport librsvg
-    ++ lib.optional pdfSupport poppler
-    ++ lib.optional vncSupport libvncserver
-    ++ lib.optional lasSupport libLAS
-    ++ lib.optional luaSupport lua
-    ++ lib.optional sdlSupport SDL2
-    ++ lib.optional restSupport asio
-    ++ lib.optionals withExamples [ fltk ]
-    ++ lib.optionals (!stdenv.isDarwin) [  ]
-    ++ lib.optionals stdenv.isDarwin [ AGL Accelerate Carbon Cocoa Foundation ]
-    ++ lib.optional (restSupport || colladaSupport) boost
+  ++ lib.optional exrSupport openexr
+  ++ lib.optional gifSupport giflib
+  ++ lib.optional pngSupport libpng
+  ++ lib.optional tiffSupport libtiff
+  ++ lib.optional gdalSupport gdal
+  ++ lib.optional curlSupport curl
+  ++ lib.optional colladaSupport collada-dom
+  ++ lib.optional opencascadeSupport opencascade-occt
+  ++ lib.optional ffmpegSupport ffmpeg
+  ++ lib.optional nvttSupport nvidia-texture-tools
+  ++ lib.optional freetypeSupport freetype
+  ++ lib.optional svgSupport librsvg
+  ++ lib.optional pdfSupport poppler
+  ++ lib.optional vncSupport libvncserver
+  ++ lib.optional lasSupport libLAS
+  ++ lib.optional luaSupport lua
+  ++ lib.optional sdlSupport SDL2
+  ++ lib.optional restSupport asio
+  ++ lib.optionals withExamples [ fltk ]
+  ++ lib.optionals stdenv.isDarwin [ AGL Accelerate Carbon Cocoa Foundation ]
+  ++ lib.optional (restSupport || colladaSupport) boost
   ;
 
   cmakeFlags = lib.optional (!withApps) "-DBUILD_OSG_APPLICATIONS=OFF" ++ lib.optional withExamples "-DBUILD_OSG_EXAMPLES=ON";
