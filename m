From: "Vladislav" <tikit.us@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] qmplay2: 23.02.05 -> 23.06.17
Date: Thu, 20 Jul 2023 14:54:19 +0000
Message-ID: <244502.patch.530ba5a80c51@nixpkgs.nixlore.dev>
In-Reply-To: <244502@nixpkgs.nixlore.dev>
References: <244502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244502/commits/530ba5a80c513b921d440cbf5287d6cfb1d13994
X-GitHub-Login: ProxyVT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/zaps166/QMPlay2/releases/tag/23.06.17

Added required dependencies for GNU FriBidi, PipeWire, VDPAU, Rubber Band Library.
---
 pkgs/applications/video/qmplay2/default.nix | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/video/qmplay2/default.nix b/pkgs/applications/video/qmplay2/default.nix
index 72dd59613444..eb56eb76c31f 100644
--- a/pkgs/applications/video/qmplay2/default.nix
+++ b/pkgs/applications/video/qmplay2/default.nix
@@ -4,6 +4,7 @@
 , alsa-lib
 , cmake
 , ffmpeg
+, fribidi
 , game-music-emu
 , libXv
 , libass
@@ -12,7 +13,11 @@
 , libpulseaudio
 , libsidplayfp
 , libva
+, libvdpau
+, libXdmcp
+, pipewire
 , pkg-config
+, rubberband
 , qtbase
 , qttools
 , taglib
@@ -23,13 +28,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "qmplay2";
-  version = "23.02.05";
+  version = "23.06.17";
 
   src = fetchFromGitHub {
     owner = "zaps166";
     repo = "QMPlay2";
     rev = finalAttrs.version;
-    sha256 = "sha256-ZDpUgD9qTvjopGFVrwTBSEmrXn+4aKq2zeqoTnXwmI8=";
+    hash = "sha256-f4lIXB0eTyteCJdWFP0XnsnxGWc32CV+HlqpaCjmgOE=";
     fetchSubmodules = true;
   };
 
@@ -42,6 +47,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     alsa-lib
     ffmpeg
+    fribidi
     game-music-emu
     libXv
     libass
@@ -50,6 +56,10 @@ stdenv.mkDerivation (finalAttrs: {
     libpulseaudio
     libsidplayfp
     libva
+    libvdpau
+    libXdmcp
+    pipewire
+    rubberband
     qtbase
     qttools
     taglib
@@ -73,7 +83,7 @@ stdenv.mkDerivation (finalAttrs: {
     '';
     changelog = "https://github.com/zaps166/QMPlay2/releases/tag/${finalAttrs.version}";
     license = lib.licenses.lgpl3Plus;
-    maintainers = with lib.maintainers; [ AndersonTorres ];
+    maintainers = with lib.maintainers; [ AndersonTorres ProxyVT ];
     platforms = lib.platforms.linux;
   };
 })
