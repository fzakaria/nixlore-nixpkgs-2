From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] Update libopenshot.nix
Date: Tue, 02 Nov 2021 16:03:58 +0000
Message-ID: <144257.patch.976ace86a2cd@nixpkgs.nixlore.dev>
In-Reply-To: <144257@nixpkgs.nixlore.dev>
References: <144257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144257/commits/976ace86a2cd09f47f30a94dc81f3fd328834b60
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../video/openshot-qt/libopenshot.nix          | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/applications/video/openshot-qt/libopenshot.nix b/pkgs/applications/video/openshot-qt/libopenshot.nix
index aa593dbd4a84..a1069d62df53 100644
--- a/pkgs/applications/video/openshot-qt/libopenshot.nix
+++ b/pkgs/applications/video/openshot-qt/libopenshot.nix
@@ -1,4 +1,6 @@
-{ lib, stdenv, fetchFromGitHub, fetchpatch
+{ lib
+, stdenv
+, fetchFromGitHub
 , alsa-lib
 , cmake
 , cppzmq
@@ -28,8 +30,6 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-aF8wrPxFIjCy5gw72e/WyL/Wcx9tUGDkrqHS+ZDVK0U=";
   };
 
-  patches = [ ];
-
   postPatch = ''
     sed -i 's/{UNITTEST++_INCLUDE_DIR}/ENV{UNITTEST++_INCLUDE_DIR}/g' tests/CMakeLists.txt
     sed -i 's/{_REL_PYTHON_MODULE_PATH}/ENV{_REL_PYTHON_MODULE_PATH}/g' bindings/python/CMakeLists.txt
@@ -54,7 +54,7 @@ stdenv.mkDerivation rec {
     qtbase
     qtmultimedia
     zeromq
-  ] ++ optionals stdenv.isDarwin [
+  ] ++ lib.optionals stdenv.isDarwin [
     llvmPackages.openmp
   ];
 
@@ -64,9 +64,7 @@ stdenv.mkDerivation rec {
 
   cmakeFlags = [ "-DENABLE_RUBY=OFF" ];
 
-  passthru = { inherit libopenshot-audio; };
-
-  meta = {
+  meta = with lib; {
     homepage = "http://openshot.org/";
     description = "Free, open-source video editor library";
     longDescription = ''
@@ -74,8 +72,10 @@ stdenv.mkDerivation rec {
       delivering high quality video editing, animation, and playback solutions
       to the world. API currently supports C++, Python, and Ruby.
     '';
-    license = with licenses; gpl3Plus;
+    license = licenses.gpl3Plus;
     maintainers = with maintainers; [ AndersonTorres ];
-    platforms = with platforms; unix;
+    platforms = platforms.unix;
   };
+
+  passthru = { inherit libopenshot-audio; };
 }
