From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] embree, embree2: switch from openimageio to openimageio2
Date: Sat, 14 Jan 2023 14:35:10 +0000
Message-ID: <210711.patch.c3b741860bfe@nixpkgs.nixlore.dev>
In-Reply-To: <210711@nixpkgs.nixlore.dev>
References: <210711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210711/commits/c3b741860bfe29e8f1f8cadee27dadb61494b9a8
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/embree/2.x.nix     | 4 ++--
 pkgs/development/libraries/embree/default.nix | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/embree/2.x.nix b/pkgs/development/libraries/embree/2.x.nix
index 12d4e2a87ccd..03f94c1009b4 100644
--- a/pkgs/development/libraries/embree/2.x.nix
+++ b/pkgs/development/libraries/embree/2.x.nix
@@ -1,5 +1,5 @@
 { lib, stdenv, fetchFromGitHub, cmake, pkg-config, ispc, tbb, glfw,
-openimageio, libjpeg, libpng, libpthreadstubs, libX11
+openimageio2, libjpeg, libpng, libpthreadstubs, libX11
 }:
 
 stdenv.mkDerivation {
@@ -16,7 +16,7 @@ stdenv.mkDerivation {
   cmakeFlags = [ "-DEMBREE_TUTORIALS=OFF" ];
 
   nativeBuildInputs = [ cmake pkg-config ];
-  buildInputs = [ ispc tbb glfw openimageio libjpeg libpng libX11 libpthreadstubs ];
+  buildInputs = [ ispc tbb glfw openimageio2 libjpeg libpng libX11 libpthreadstubs ];
   meta = with lib; {
     description = "High performance ray tracing kernels from Intel";
     homepage = "https://embree.github.io/";
diff --git a/pkgs/development/libraries/embree/default.nix b/pkgs/development/libraries/embree/default.nix
index fb8db3a218e6..c4d12c74ec73 100644
--- a/pkgs/development/libraries/embree/default.nix
+++ b/pkgs/development/libraries/embree/default.nix
@@ -1,5 +1,5 @@
 { stdenv, lib, fetchFromGitHub, cmake, pkg-config, ispc, tbb, glfw,
-  openimageio, libjpeg, libpng, libpthreadstubs, libX11, glib }:
+  openimageio2, libjpeg, libpng, libpthreadstubs, libX11, glib }:
 
 stdenv.mkDerivation rec {
   pname = "embree";
@@ -28,7 +28,7 @@ stdenv.mkDerivation rec {
 
 
   nativeBuildInputs = [ ispc pkg-config cmake ];
-  buildInputs = [ tbb glfw openimageio libjpeg libpng libX11 libpthreadstubs ]
+  buildInputs = [ tbb glfw openimageio2 libjpeg libpng libX11 libpthreadstubs ]
                 ++ lib.optionals stdenv.isDarwin [ glib ];
 
   meta = with lib; {
