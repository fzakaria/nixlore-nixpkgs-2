From: "Mark Oleson" <fusion2004@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ffmpeg-full: add libopenmpt
Date: Sun, 01 Jan 2023 22:19:12 +0000
Message-ID: <208673.patch.129aa4484a37@nixpkgs.nixlore.dev>
In-Reply-To: <208673@nixpkgs.nixlore.dev>
References: <208673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208673/commits/129aa4484a3788b04b5c3ffb964a6ce1ee3b2f6a
X-GitHub-Login: fusion2004
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/ffmpeg-full/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/ffmpeg-full/default.nix b/pkgs/development/libraries/ffmpeg-full/default.nix
index b9fd88d86561..a8acf7a7ce61 100644
--- a/pkgs/development/libraries/ffmpeg-full/default.nix
+++ b/pkgs/development/libraries/ffmpeg-full/default.nix
@@ -84,6 +84,7 @@
 , libmysofa ? null # HRTF support via SOFAlizer
 #, libnut ? null # NUT (de)muxer, native (de)muser exists
 , libogg ? null # Ogg container used by vorbis & theora
+, libopenmpt ? null # Tracked music files decoder
 , libopus ? null # Opus de/encoder
 , librsvg ? null # SVG protocol
 , libssh ? null # SFTP protocol
@@ -364,6 +365,7 @@ stdenv.mkDerivation rec {
     (enableFeature (libmodplug != null) "libmodplug")
     (enableFeature (libmysofa != null) "libmysofa")
     #(enableFeature (libnut != null) "libnut")
+    (enableFeature (libopenmpt != null) "libopenmpt")
     (enableFeature (libopus != null) "libopus")
     (enableFeature (librsvg != null) "librsvg")
     (enableFeature (srt != null) "libsrt")
@@ -440,7 +442,7 @@ stdenv.mkDerivation rec {
   buildInputs = [
     bzip2 celt dav1d fontconfig freetype frei0r fribidi game-music-emu gnutls gsm
     libjack2 ladspaH lame libaom libass libbluray libbs2b libcaca libdc1394 libmodplug libmysofa
-    libogg libopus librsvg libssh libtheora libvdpau libvorbis libvpx libwebp libX11
+    libogg libopenmpt libopus librsvg libssh libtheora libvdpau libvorbis libvpx libwebp libX11
     libxcb libXv libXext libxml2 xz openal ocl-icd opencl-headers openjpeg libpulseaudio rav1e svt-av1 rtmpdump opencore-amr
     samba SDL2 soxr speex srt vid-stab vo-amrwbenc x264 x265 xavs xvidcore
     zeromq4 zimg zlib openh264
