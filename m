From: =?utf-8?b?U2Now6RmZXIsIERlbm55?= <denny.schaefer@tuxinaut.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] musikcube: order dependencies A-Z
Date: Thu, 02 Feb 2023 00:23:08 +0000
Message-ID: <214077.patch.2f6d2e99866c@nixpkgs.nixlore.dev>
In-Reply-To: <214077@nixpkgs.nixlore.dev>
References: <214077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214077/commits/2f6d2e99866cb816f2b401596996021d20048bf9
X-GitHub-Login: tuxinaut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/musikcube/default.nix | 19 +++++++++----------
 1 file changed, 9 insertions(+), 10 deletions(-)

diff --git a/pkgs/applications/audio/musikcube/default.nix b/pkgs/applications/audio/musikcube/default.nix
index a73703ddc904..4f158879557c 100644
--- a/pkgs/applications/audio/musikcube/default.nix
+++ b/pkgs/applications/audio/musikcube/default.nix
@@ -1,34 +1,33 @@
-{ lib
-, stdenv
+{ asio
 , cmake
-, pkg-config
 , curl
-, asio
 , fetchFromGitHub
 , fetchpatch
 , ffmpeg
 , gnutls
 , lame
+, lib
 , libev
 , game-music-emu
 , libmicrohttpd
 , libopenmpt
 , mpg123
 , ncurses
+, pkg-config
 , portaudio
+, stdenv
 , taglib
 # Linux Dependencies
 , alsa-lib
 , pipewireSupport ? true, pipewire
 , pulseaudio
 , sndioSupport ? true, sndio
-
-, systemdSupport ? lib.meta.availableOn stdenv.hostPlatform systemd
 , systemd
+, systemdSupport ? lib.meta.availableOn stdenv.hostPlatform systemd
 # Darwin Dependencies
-, coreaudioSupport ? stdenv.hostPlatform.isDarwin
 , Cocoa
 , SystemConfiguration
+, coreaudioSupport ? stdenv.hostPlatform.isDarwin
 }:
 
 stdenv.mkDerivation rec {
@@ -55,13 +54,13 @@ stdenv.mkDerivation rec {
     ffmpeg
     gnutls
     lame
-    portaudio
     libev
     game-music-emu
     libmicrohttpd
     libopenmpt
     mpg123
     ncurses
+    portaudio
     taglib
   ] ++ lib.optionals systemdSupport [
     systemd
@@ -69,9 +68,9 @@ stdenv.mkDerivation rec {
     alsa-lib pulseaudio
   ] ++ lib.optionals stdenv.isDarwin [
     Cocoa coreaudioSupport SystemConfiguration
-  ] ++ lib.optionals sndioSupport [
+  ] ++ lib.optional sndioSupport [
     sndio
-  ] ++ lib.optionals pipewireSupport [
+  ] ++ lib.optional pipewireSupport [
     pipewire
   ];
 
