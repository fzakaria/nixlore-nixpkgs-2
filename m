From: "Linus Heckemann" <git@sphalerite.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] treewide: replace references to libgme with game-music-emu
Date: Wed, 20 Jul 2022 14:52:50 +0000
Message-ID: <182214.patch.698317297468@nixpkgs.nixlore.dev>
In-Reply-To: <182214@nixpkgs.nixlore.dev>
References: <182214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182214/commits/698317297468f59fb4d4d810ff9eb6d6d026e4e2
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gstreamer/bad/default.nix | 4 ++--
 pkgs/games/srb2/default.nix                          | 6 +++---
 pkgs/games/srb2kart/default.nix                      | 6 +++---
 pkgs/games/zandronum/default.nix                     | 4 ++--
 4 files changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/libraries/gstreamer/bad/default.nix b/pkgs/development/libraries/gstreamer/bad/default.nix
index 28bcbe9a74c4..4ec321c0a042 100644
--- a/pkgs/development/libraries/gstreamer/bad/default.nix
+++ b/pkgs/development/libraries/gstreamer/bad/default.nix
@@ -78,7 +78,7 @@
 , libGLU
 , libGL
 , libintl
-, libgme
+, game-music-emu
 , openssl
 , x265
 , libxml2
@@ -166,7 +166,7 @@ stdenv.mkDerivation rec {
     gnutls
     libGL
     libGLU
-    libgme
+    game-music-emu
     openssl
     libxml2
     libintl
diff --git a/pkgs/games/srb2/default.nix b/pkgs/games/srb2/default.nix
index 1a4862904abe..57488bdb8b16 100644
--- a/pkgs/games/srb2/default.nix
+++ b/pkgs/games/srb2/default.nix
@@ -8,7 +8,7 @@
 , nasm
 , libopenmpt
 , p7zip
-, libgme
+, game-music-emu
 , libpng
 , SDL2
 , SDL2_mixer
@@ -48,7 +48,7 @@ in stdenv.mkDerivation rec {
 
   buildInputs = [
     curl
-    libgme
+    game-music-emu
     libpng
     libopenmpt
     SDL2
@@ -58,7 +58,7 @@ in stdenv.mkDerivation rec {
 
   cmakeFlags = [
     "-DSRB2_ASSET_DIRECTORY=/build/source/assets"
-    "-DGME_INCLUDE_DIR=${libgme}/include"
+    "-DGME_INCLUDE_DIR=${game-music-emu}/include"
     "-DOPENMPT_INCLUDE_DIR=${libopenmpt.dev}/include"
     "-DSDL2_MIXER_INCLUDE_DIR=${SDL2_mixer}/include/SDL2"
     "-DSDL2_INCLUDE_DIR=${SDL2.dev}/include/SDL2"
diff --git a/pkgs/games/srb2kart/default.nix b/pkgs/games/srb2kart/default.nix
index 62f2915098de..e5a29aa56549 100644
--- a/pkgs/games/srb2kart/default.nix
+++ b/pkgs/games/srb2kart/default.nix
@@ -7,7 +7,7 @@
 , curl
 , nasm
 , unzip
-, libgme
+, game-music-emu
 , libpng
 , SDL2
 , SDL2_mixer
@@ -42,7 +42,7 @@ in stdenv.mkDerivation rec {
 
   buildInputs = [
     curl
-    libgme
+    game-music-emu
     libpng
     SDL2
     SDL2_mixer
@@ -51,7 +51,7 @@ in stdenv.mkDerivation rec {
 
   cmakeFlags = [
     #"-DSRB2_ASSET_DIRECTORY=/build/source/assets"
-    "-DGME_INCLUDE_DIR=${libgme}/include"
+    "-DGME_INCLUDE_DIR=${game-music-emu}/include"
     "-DSDL2_MIXER_INCLUDE_DIR=${SDL2_mixer}/include/SDL2"
     "-DSDL2_INCLUDE_DIR=${SDL2.dev}/include/SDL2"
   ];
diff --git a/pkgs/games/zandronum/default.nix b/pkgs/games/zandronum/default.nix
index 58aa6daeeceb..436a8738b5b1 100644
--- a/pkgs/games/zandronum/default.nix
+++ b/pkgs/games/zandronum/default.nix
@@ -1,5 +1,5 @@
 { stdenv, lib, fetchhg, cmake, pkg-config, makeWrapper, callPackage
-, soundfont-fluid, SDL, libGL, glew, bzip2, zlib, libjpeg, fluidsynth, openssl, gtk2, python3, libgme
+, soundfont-fluid, SDL, libGL, glew, bzip2, zlib, libjpeg, fluidsynth, openssl, gtk2, python3, game-music-emu
 , serverOnly ? false
 }:
 
@@ -29,7 +29,7 @@ in stdenv.mkDerivation rec {
 
   # I have no idea why would SDL and libjpeg be needed for the server part!
   # But they are.
-  buildInputs = [ openssl bzip2 zlib SDL libjpeg sqlite libgme ]
+  buildInputs = [ openssl bzip2 zlib SDL libjpeg sqlite game-music-emu ]
              ++ lib.optionals (!serverOnly) [ libGL glew fmod fluidsynth gtk2 ];
 
   nativeBuildInputs = [ cmake pkg-config makeWrapper python3 ];
