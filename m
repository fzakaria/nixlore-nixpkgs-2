From: "linsui" <linsui555@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jami: 20230313.0 -> 20230323.0
Date: Tue, 25 Apr 2023 07:36:29 +0000
Message-ID: <228098.patch.c9031e998a73@nixpkgs.nixlore.dev>
In-Reply-To: <228098@nixpkgs.nixlore.dev>
References: <228098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228098/commits/c9031e998a73e01c3849023a8758e2ef961e9c2a
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/jami/default.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/jami/default.nix b/pkgs/applications/networking/instant-messengers/jami/default.nix
index 2872eb739e42..d7b0a675bb52 100644
--- a/pkgs/applications/networking/instant-messengers/jami/default.nix
+++ b/pkgs/applications/networking/instant-messengers/jami/default.nix
@@ -5,7 +5,7 @@
 , gitUpdater
 , ffmpeg_5
 
-# for daemon
+  # for daemon
 , autoreconfHook
 , perl # for pod2man
 , alsa-lib
@@ -33,7 +33,7 @@
 , webrtc-audio-processing
 , zlib
 
-# for client
+  # for client
 , cmake
 , networkmanager # for libnm
 , python3
@@ -46,16 +46,17 @@
 , qrencode
 , qtmultimedia
 , qtnetworkauth
+, qtpositioning
 , qtsvg
 , qtwebengine
 , qtwebchannel
 , withWebengine ? true
 
-# for pjsip
+  # for pjsip
 , fetchFromGitHub
 , pjsip
 
-# for opendht
+  # for opendht
 , opendht
 }:
 
@@ -64,14 +65,14 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "jami";
-  version = "20230313.0";
+  version = "20230323.0";
 
   src = fetchFromGitLab {
     domain = "git.jami.net";
     owner = "savoirfairelinux";
     repo = "jami-client-qt";
     rev = "stable/${version}";
-    hash = "sha256-3kZ4nn6x1xsXWybyuaY9W07tEM6LFvLL4QtDRPRmob4=";
+    hash = "sha256-X8iIT8UtI2Vq0Ne5e2ahSPN4g7QLZGnq3SZV/NY+1pY=";
     fetchSubmodules = true;
   };
 
@@ -169,6 +170,7 @@ stdenv.mkDerivation rec {
     qtnetworkauth
     qtdeclarative
     qtmultimedia
+    qtpositioning
     qtsvg
     qtwebchannel
   ] ++ lib.optionals withWebengine [
