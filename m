From: "Milan Hauth" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 45/61] fftw: build with cmake to generate FFTW3LibraryDepends.cmake
Date: Mon, 30 Jan 2023 10:02:29 +0000
Message-ID: <213532.patch.f9c6056ba0f8@nixpkgs.nixlore.dev>
In-Reply-To: <213532@nixpkgs.nixlore.dev>
References: <213532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213532/commits/f9c6056ba0f8757991e5676e041f93a084a2543e
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/fftw/default.nix | 31 ++++-----------------
 1 file changed, 6 insertions(+), 25 deletions(-)

diff --git a/pkgs/development/libraries/fftw/default.nix b/pkgs/development/libraries/fftw/default.nix
index 2e4bb5f26aff..ae91e8ad9663 100644
--- a/pkgs/development/libraries/fftw/default.nix
+++ b/pkgs/development/libraries/fftw/default.nix
@@ -1,6 +1,7 @@
 { fetchurl
 , stdenv
 , lib
+, cmake
 , gfortran
 , perl
 , llvmPackages
@@ -34,7 +35,11 @@ stdenv.mkDerivation rec {
     ++ optional withDoc "info"; # it's dev-doc only
   outputBin = "dev"; # fftw-wisdom
 
-  nativeBuildInputs = [ gfortran ];
+  nativeBuildInputs = [
+    gfortran
+    # build with cmake to generate FFTW3LibraryDepends.cmake https://github.com/FFTW/fftw3/issues/130
+    cmake
+  ];
 
   buildInputs = optionals stdenv.cc.isClang [
     # TODO: This may mismatch the LLVM version sin the stdenv, see #79818.
@@ -58,30 +63,6 @@ stdenv.mkDerivation rec {
     # doc generation causes Fortran wrapper generation which hard-codes gcc
     ++ optional (!withDoc) "--disable-doc";
 
-  # fix $out/lib/cmake/fftw3/FFTW3Config.cmake
-  # include ("${CMAKE_CURRENT_LIST_DIR}/FFTW3LibraryDepends.cmake")
-/*
-FIXME this is probably wrong, FFTW3LibraryDepends.cmake should have some content
-CMake Error at flashlight/lib/audio/feature/CMakeLists.txt:72 (target_link_libraries):
-  Target "fl_lib_audio" links to:
-
-    FFTW3::fftw3
-
-  but the target was not found.  Possible reasons include:
-
-    * There is a typo in the target name.
-    * A find_package call is missing for an IMPORTED target.
-    * An ALIAS target is missing.
-
-Call Stack (most recent call first):
-  flashlight/lib/audio/CMakeLists.txt:16 (include)
-  flashlight/lib/CMakeLists.txt:37 (include)
-  CMakeLists.txt:125 (include)
-*/
-  postInstall = ''
-    touch $out/lib/cmake/fftw3/FFTW3LibraryDepends.cmake
-  '';
-
   enableParallelBuilding = true;
 
   nativeCheckInputs = [ perl ];
