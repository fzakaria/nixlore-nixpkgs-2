From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/20] libav: remove unnecessary ? null from inputs
Date: Sun, 27 Nov 2022 21:24:01 +0000
Message-ID: <203342.patch.1313394a4d45@nixpkgs.nixlore.dev>
In-Reply-To: <203342@nixpkgs.nixlore.dev>
References: <203342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203342/commits/1313394a4d45504ae42baad801ccf39b65f3e9ad
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libav/default.nix | 24 ++++++++++----------
 1 file changed, 12 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/libraries/libav/default.nix b/pkgs/development/libraries/libav/default.nix
index 283c2034be7e..9e2d5cb015be 100644
--- a/pkgs/development/libraries/libav/default.nix
+++ b/pkgs/development/libraries/libav/default.nix
@@ -1,15 +1,15 @@
 { lib, stdenv, fetchurl, pkg-config, yasm, bzip2, zlib, perl, bash
-, mp3Support    ? true,   lame      ? null
-, speexSupport  ? true,   speex     ? null
-, theoraSupport ? true,   libtheora ? null
-, vorbisSupport ? true,   libvorbis ? null
-, vpxSupport    ? true,   libvpx    ? null
-, x264Support   ? false,  x264      ? null
-, xvidSupport   ? true,   xvidcore  ? null
-, faacSupport   ? false,  faac      ? null
-, vaapiSupport  ? true,   libva     ? null
-, vdpauSupport  ? true,   libvdpau  ? null
-, freetypeSupport ? true, freetype  ? null # it's small and almost everywhere
+, mp3Support    ? true,   lame
+, speexSupport  ? true,   speex
+, theoraSupport ? true,   libtheora
+, vorbisSupport ? true,   libvorbis
+, vpxSupport    ? true,   libvpx
+, x264Support   ? false,  x264
+, xvidSupport   ? true,   xvidcore
+, faacSupport   ? false,  faac
+, vaapiSupport  ? true,   libva
+, vdpauSupport  ? true,   libvdpau
+, freetypeSupport ? true, freetype # it's small and almost everywhere
 , SDL # only for avplay in $bin, adds nontrivial closure to it
 , enableGPL ? true # ToDo: some additional default stuff may need GPL
 , enableUnfree ? faacSupport
@@ -53,7 +53,7 @@ let
     '';
 
     configurePlatforms = [];
-    configureFlags = assert lib.all (x: x!=null) buildInputs; [
+    configureFlags = [
       "--arch=${stdenv.hostPlatform.parsed.cpu.name}"
       "--target_os=${stdenv.hostPlatform.parsed.kernel.name}"
       #"--enable-postproc" # it's now a separate package in upstream
