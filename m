From: "Guangqing Chen" <hi@goushi.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tesseract: fix missing utilities
Date: Sun, 05 Mar 2023 12:32:34 +0000
Message-ID: <219680.patch.f5bf957d0cad@nixpkgs.nixlore.dev>
In-Reply-To: <219680@nixpkgs.nixlore.dev>
References: <219680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219680/commits/f5bf957d0cadba6800825d3246b1a3f1c9c5e983
X-GitHub-Login: gou4shi1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/tesseract/tesseract5.nix | 9 ++++++---
 pkgs/applications/graphics/tesseract/wrapper.nix    | 2 ++
 2 files changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/graphics/tesseract/tesseract5.nix b/pkgs/applications/graphics/tesseract/tesseract5.nix
index a1b92e6f542d..bf204e092e2c 100644
--- a/pkgs/applications/graphics/tesseract/tesseract5.nix
+++ b/pkgs/applications/graphics/tesseract/tesseract5.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchFromGitHub, autoreconfHook, autoconf-archive, pkg-config
+{ lib, stdenv, fetchFromGitHub, cmake, pkg-config
 , leptonica, libpng, libtiff, icu, pango, opencl-headers, fetchpatch
 , Accelerate, CoreGraphics, CoreVideo
 }:
@@ -18,8 +18,11 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [
     pkg-config
-    autoreconfHook
-    autoconf-archive
+    cmake
+  ];
+
+  cmakeFlags = [
+    "-DBUILD_SHARED_LIBS=1"
   ];
 
   buildInputs = [
diff --git a/pkgs/applications/graphics/tesseract/wrapper.nix b/pkgs/applications/graphics/tesseract/wrapper.nix
index 59686e3251f2..6eaa603dc1c8 100644
--- a/pkgs/applications/graphics/tesseract/wrapper.nix
+++ b/pkgs/applications/graphics/tesseract/wrapper.nix
@@ -21,6 +21,8 @@ let
     buildCommand = ''
       makeWrapper {$tesseractBase,$out}/bin/tesseract --set-default TESSDATA_PREFIX $out/share/tessdata
 
+      cp -n $tesseractBase/bin/* $out/bin/
+
       # Recursively link include, share
       cp -rs --no-preserve=mode $tesseractBase/{include,share} $out
 
