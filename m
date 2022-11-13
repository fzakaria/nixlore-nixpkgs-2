From: "Martino Fontana" <tinozzo123@tutanota.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cubeb: adjust dependencies
Date: Sun, 13 Nov 2022 23:18:19 +0000
Message-ID: <201097.patch.a13bc3e8ac0f@nixpkgs.nixlore.dev>
In-Reply-To: <201097@nixpkgs.nixlore.dev>
References: <201097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201097/commits/a13bc3e8ac0f69d3eeb71f85e9aae607325dcaba
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/audio/cubeb/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/audio/cubeb/default.nix b/pkgs/development/libraries/audio/cubeb/default.nix
index 7fc7f87a20ae..b3b420e6453f 100644
--- a/pkgs/development/libraries/audio/cubeb/default.nix
+++ b/pkgs/development/libraries/audio/cubeb/default.nix
@@ -1,8 +1,9 @@
 { lib, stdenv, fetchFromGitHub
 , cmake
 , pkg-config
+, alsa-lib
 , jack2
-, pulseaudio
+, libpulseaudio
 , sndio
 , speexdsp
 , lazyLoad ? true
@@ -25,8 +26,9 @@ stdenv.mkDerivation {
   ];
 
   buildInputs = [
+    alsa-lib
     jack2
-    pulseaudio
+    libpulseaudio
     sndio
     speexdsp
   ];
@@ -43,7 +45,7 @@ stdenv.mkDerivation {
 
   passthru = {
     # For downstream users when lazyLoad is true
-    backendLibs = [ jack2 pulseaudio sndio speexdsp ];
+    backendLibs = [ alsa-lib jack2 libpulseaudio sndio ];
   };
 
   meta = with lib; {
