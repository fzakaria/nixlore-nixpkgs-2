From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] handbrake: remove liba52 dependency
Date: Wed, 15 Sep 2021 01:54:56 +0000
Message-ID: <137942.patch.c176b6415abe@nixpkgs.nixlore.dev>
In-Reply-To: <137942@nixpkgs.nixlore.dev>
References: <137942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137942/commits/c176b6415abe91e2114f8294e4bb6a822529f140
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This hasn't been used since 2014; see
https://github.com/HandBrake/HandBrake/commit/0306771b4a5c09d5bbd5742221eb0bc52103f2c5.
---
 pkgs/applications/video/handbrake/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/video/handbrake/default.nix b/pkgs/applications/video/handbrake/default.nix
index 738460e97689..8eafc797bc43 100644
--- a/pkgs/applications/video/handbrake/default.nix
+++ b/pkgs/applications/video/handbrake/default.nix
@@ -14,7 +14,7 @@
   # Processing, video codecs, containers
   ffmpeg-full, nv-codec-headers, libogg, x264, x265, libvpx, libtheora, dav1d,
   # Codecs, audio
-  libopus, lame, libvorbis, liba52, speex, libsamplerate,
+  libopus, lame, libvorbis, speex, libsamplerate,
   # Text processing
   libiconv, fribidi, fontconfig, freetype, libass, jansson, libxml2, harfbuzz,
   # Optical media
@@ -107,7 +107,7 @@ _EOF
 
   buildInputs = [
     ffmpeg-full libogg libtheora x264 x265 libvpx dav1d
-    libopus lame libvorbis liba52 speex libsamplerate
+    libopus lame libvorbis speex libsamplerate
     libiconv fribidi fontconfig freetype libass jansson libxml2 harfbuzz
     libdvdread libdvdnav libdvdcss libbluray xz
   ] ++ lib.optional (!stdenv.isDarwin) numactl
