From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/11] game-music-emu: replace with libgme
Date: Wed, 15 Sep 2021 01:54:49 +0000
Message-ID: <137942.patch.8e1c4a568c57@nixpkgs.nixlore.dev>
In-Reply-To: <137942@nixpkgs.nixlore.dev>
References: <137942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137942/commits/8e1c4a568c57bd25c1e81c18978b372f9afab27f
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These appear to be two independent packages of exactly the same piece of
software! Replace the one that's broken on aarch64-darwin with the one
that isn't.
---
 .../audio/game-music-emu/default.nix          | 21 -------------------
 pkgs/applications/misc/lutris/fhsenv.nix      |  2 +-
 .../libraries/ffmpeg-full/default.nix         |  6 +++---
 pkgs/games/gzdoom/default.nix                 |  4 ++--
 pkgs/games/zdoom/default.nix                  |  8 +++----
 pkgs/servers/mpd/default.nix                  |  4 ++--
 pkgs/top-level/aliases.nix                    |  1 +
 pkgs/top-level/all-packages.nix               |  2 --
 8 files changed, 13 insertions(+), 35 deletions(-)
 delete mode 100644 pkgs/applications/audio/game-music-emu/default.nix

diff --git a/pkgs/applications/audio/game-music-emu/default.nix b/pkgs/applications/audio/game-music-emu/default.nix
deleted file mode 100644
index a2aebc58a825..000000000000
--- a/pkgs/applications/audio/game-music-emu/default.nix
+++ /dev/null
@@ -1,21 +0,0 @@
-{ lib, stdenv, fetchurl, cmake }:
-
-stdenv.mkDerivation rec {
-  version = "0.6.3";
-  pname = "game-music-emu";
-
-  src = fetchurl {
-    url = "https://bitbucket.org/mpyne/game-music-emu/downloads/${pname}-${version}.tar.xz";
-    sha256 = "07857vdkak306d9s5g6fhmjyxk7vijzjhkmqb15s7ihfxx9lx8xb";
-  };
-
-  nativeBuildInputs = [ cmake ];
-
-  meta = with lib; {
-    homepage = "https://bitbucket.org/mpyne/game-music-emu/wiki/Home";
-    description = "A collection of video game music file emulators";
-    license = licenses.lgpl21Plus;
-    platforms = platforms.all;
-    maintainers = with maintainers; [ luc65r ];
-  };
-}
diff --git a/pkgs/applications/misc/lutris/fhsenv.nix b/pkgs/applications/misc/lutris/fhsenv.nix
index 38513937d01f..fbd483845e18 100644
--- a/pkgs/applications/misc/lutris/fhsenv.nix
+++ b/pkgs/applications/misc/lutris/fhsenv.nix
@@ -86,7 +86,7 @@ in buildFHSUserEnv {
     xorg.xrandr perl which p7zip gnused gnugrep psmisc opencl-headers
 
     # ZDOOM
-    soundfont-fluid bzip2 game-music-emu
+    soundfont-fluid bzip2 libgme
   ] ++ qt5Deps pkgs
     ++ gnomeDeps pkgs
     ++ lib.optional steamSupport pkgs.steam
diff --git a/pkgs/development/libraries/ffmpeg-full/default.nix b/pkgs/development/libraries/ffmpeg-full/default.nix
index 3dca11008f72..6d1ce905e3bc 100644
--- a/pkgs/development/libraries/ffmpeg-full/default.nix
+++ b/pkgs/development/libraries/ffmpeg-full/default.nix
@@ -60,7 +60,7 @@
 , freetype ? null # Needed for drawtext filter
 , frei0r ? null # frei0r video filtering
 , fribidi ? null # Needed for drawtext filter
-, game-music-emu ? null # Game Music Emulator
+, libgme ? null # Game Music Emulator
 , gnutls ? null
 , gsm ? null # GSM de/encoder
 #, ilbc ? null # iLBC de/encoder
@@ -335,7 +335,7 @@ stdenv.mkDerivation rec {
     (enableFeature (freetype != null) "libfreetype")
     (enableFeature (frei0r != null && gplLicensing) "frei0r")
     (enableFeature (fribidi != null) "libfribidi")
-    (enableFeature (game-music-emu != null) "libgme")
+    (enableFeature (libgme != null) "libgme")
     (enableFeature (gnutls != null) "gnutls")
     (enableFeature (gsm != null) "libgsm")
     #(enableFeature (ilbc != null) "libilbc")
@@ -426,7 +426,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ addOpenGLRunpath perl pkg-config texinfo yasm ];
 
   buildInputs = [
-    bzip2 celt dav1d fontconfig freetype frei0r fribidi game-music-emu gnutls gsm
+    bzip2 celt dav1d fontconfig freetype frei0r fribidi libgme gnutls gsm
     libjack2 ladspaH lame libaom libass libbluray libbs2b libcaca libdc1394 libmodplug libmysofa
     libogg libopus librsvg libssh libtheora libvdpau libvorbis libvpx libwebp libX11
     libxcb libXv libXext xz openal openjpeg libpulseaudio rav1e svt-av1 rtmpdump opencore-amr
diff --git a/pkgs/games/gzdoom/default.nix b/pkgs/games/gzdoom/default.nix
index 787184273fc3..61e32ba1a018 100644
--- a/pkgs/games/gzdoom/default.nix
+++ b/pkgs/games/gzdoom/default.nix
@@ -1,6 +1,6 @@
 { lib, stdenv, fetchFromGitHub, cmake, makeWrapper, openal, fluidsynth_1
 , soundfont-fluid, libGL, SDL2, bzip2, zlib, libjpeg, libsndfile, mpg123
-, game-music-emu, pkg-config, copyDesktopItems, makeDesktopItem }:
+, libgme, pkg-config, copyDesktopItems, makeDesktopItem }:
 
 let
   zmusic-src = fetchFromGitHub {
@@ -49,7 +49,7 @@ let
       libjpeg
       libsndfile
       mpg123
-      game-music-emu
+      libgme
       zmusic
     ];
 
diff --git a/pkgs/games/zdoom/default.nix b/pkgs/games/zdoom/default.nix
index 3a31f8fdfb5f..29821952e78f 100644
--- a/pkgs/games/zdoom/default.nix
+++ b/pkgs/games/zdoom/default.nix
@@ -1,5 +1,5 @@
 { lib, stdenv, fetchurl, p7zip, cmake
-, SDL2, openal, fluidsynth, soundfont-fluid, bzip2, zlib, libjpeg, game-music-emu
+, SDL2, openal, fluidsynth, soundfont-fluid, bzip2, zlib, libjpeg, libgme
 , libsndfile, mpg123 }:
 
 stdenv.mkDerivation rec {
@@ -14,13 +14,13 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ p7zip cmake ];
   buildInputs = [
-    SDL2 openal fluidsynth bzip2 zlib libjpeg game-music-emu libsndfile mpg123
+    SDL2 openal fluidsynth bzip2 zlib libjpeg libgme libsndfile mpg123
   ];
 
   cmakeFlags = [
     "-DFORCE_INTERNAL_GME=OFF"
-    "-DGME_INCLUDE_DIR=${game-music-emu}/include"
-    "-DGME_LIBRARIES=${game-music-emu}/lib/libgme.so"
+    "-DGME_INCLUDE_DIR=${libgme}/include"
+    "-DGME_LIBRARIES=${libgme}/lib/libgme.so"
   ];
 
   sourceRoot = ".";
diff --git a/pkgs/servers/mpd/default.nix b/pkgs/servers/mpd/default.nix
index 042772c95db8..0e4c63086cba 100644
--- a/pkgs/servers/mpd/default.nix
+++ b/pkgs/servers/mpd/default.nix
@@ -6,7 +6,7 @@
 # Archive support
 , bzip2, zziplib
 # Codecs
-, audiofile, faad2, ffmpeg, flac, fluidsynth, game-music-emu
+, audiofile, faad2, ffmpeg, flac, fluidsynth, libgme
 , libmad, libmikmod, mpg123, libopus, libvorbis, lame
 # Filters
 , libsamplerate
@@ -51,7 +51,7 @@ let
     ffmpeg        = [ ffmpeg ];
     flac          = [ flac ];
     fluidsynth    = [ fluidsynth ];
-    gme           = [ game-music-emu ];
+    gme           = [ libgme ];
     mad           = [ libmad ];
     mikmod        = [ libmikmod ];
     mpg123        = [ mpg123 ];
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index fd4302a50c62..d7e17ffc1940 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -269,6 +269,7 @@ mapAliases ({
   fusesmb = throw "fusesmb is abandoned by upstream"; # added 2019-10-15
   fwupdate = throw "fwupdate was merged into fwupd"; # added 2020-05-19
   g4py = python3Packages.geant4; # added 2020-06-06
+  game-music-emu = libgme; # added 2021-09-14
   gccApple = throw "gccApple is no longer supported"; # added 2018-04-25
   gdal_1_11 = throw "gdal_1_11 was removed. Use gdal instead."; # added 2021-04-03
   gdb-multitarget = gdb; # added 2017-11-13
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 31358ac2e878..2443be3b95e2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24886,8 +24886,6 @@ with pkgs;
 
   g933-utils = callPackage ../tools/misc/g933-utils { };
 
-  game-music-emu = callPackage ../applications/audio/game-music-emu { };
-
   gavrasm = callPackage ../development/compilers/gavrasm { };
 
   gcalcli = callPackage ../applications/misc/gcalcli { };
