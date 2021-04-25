From: =?utf-8?q?Robert_Sch=C3=BCtz?= <dev@schuetz-co.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] libsForQt5.libopenshot: unvendor jsoncpp
Date: Sun, 25 Apr 2021 14:04:21 +0000
Message-ID: <120600.patch.3af3db2024a6@nixpkgs.nixlore.dev>
In-Reply-To: <120600@nixpkgs.nixlore.dev>
References: <120600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120600/commits/3af3db2024a645c1188f5509e66c50cc5bcf7c9e
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/openshot-qt/libopenshot.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/video/openshot-qt/libopenshot.nix b/pkgs/applications/video/openshot-qt/libopenshot.nix
index 30845faccd7d..d635d6052cf7 100644
--- a/pkgs/applications/video/openshot-qt/libopenshot.nix
+++ b/pkgs/applications/video/openshot-qt/libopenshot.nix
@@ -1,7 +1,7 @@
 { lib, stdenv, fetchFromGitHub, fetchpatch
 , pkg-config, cmake, doxygen
 , libopenshot-audio, imagemagick, ffmpeg
-, swig, python3
+, swig, python3, jsoncpp
 , unittest-cpp, cppzmq, zeromq
 , qtbase, qtmultimedia
 , llvmPackages
@@ -36,7 +36,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ pkg-config cmake doxygen ];
 
   buildInputs =
-  [ imagemagick ffmpeg swig python3
+  [ imagemagick ffmpeg swig python3 jsoncpp
     cppzmq zeromq qtbase qtmultimedia ]
     ++ optional stdenv.isDarwin llvmPackages.openmp
   ;
