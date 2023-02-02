From: =?utf-8?b?U2Now6RmZXIsIERlbm55?= <denny.schaefer@tuxinaut.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] musikcube: activate portaudio, pipewire, sndio, core audio plugins
Date: Thu, 02 Feb 2023 00:23:07 +0000
Message-ID: <214077.patch.4dbac40f65f7@nixpkgs.nixlore.dev>
In-Reply-To: <214077@nixpkgs.nixlore.dev>
References: <214077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214077/commits/4dbac40f65f70f67bbe37346febfcb430e652098
X-GitHub-Login: tuxinaut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/musikcube/default.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/audio/musikcube/default.nix b/pkgs/applications/audio/musikcube/default.nix
index 706a36b5327f..a73703ddc904 100644
--- a/pkgs/applications/audio/musikcube/default.nix
+++ b/pkgs/applications/audio/musikcube/default.nix
@@ -15,13 +15,18 @@
 , libopenmpt
 , mpg123
 , ncurses
+, portaudio
 , taglib
 # Linux Dependencies
 , alsa-lib
+, pipewireSupport ? true, pipewire
 , pulseaudio
+, sndioSupport ? true, sndio
+
 , systemdSupport ? lib.meta.availableOn stdenv.hostPlatform systemd
 , systemd
 # Darwin Dependencies
+, coreaudioSupport ? stdenv.hostPlatform.isDarwin
 , Cocoa
 , SystemConfiguration
 }:
@@ -50,6 +55,7 @@ stdenv.mkDerivation rec {
     ffmpeg
     gnutls
     lame
+    portaudio
     libev
     game-music-emu
     libmicrohttpd
@@ -62,7 +68,11 @@ stdenv.mkDerivation rec {
   ] ++ lib.optionals stdenv.isLinux [
     alsa-lib pulseaudio
   ] ++ lib.optionals stdenv.isDarwin [
-    Cocoa SystemConfiguration
+    Cocoa coreaudioSupport SystemConfiguration
+  ] ++ lib.optionals sndioSupport [
+    sndio
+  ] ++ lib.optionals pipewireSupport [
+    pipewire
   ];
 
   cmakeFlags = [
