From: "Martino Fontana" <tinozzo123@tutanota.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mgba: cleanup
Date: Mon, 03 Apr 2023 21:08:11 +0000
Message-ID: <224531.patch.d27f821c6b3c@nixpkgs.nixlore.dev>
In-Reply-To: <224531@nixpkgs.nixlore.dev>
References: <224531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224531/commits/d27f821c6b3c29d45e9c6d265b8aeddcb5c3814d
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Remove unused imagemagick dependency
- Use default ffmpeg
---
 pkgs/applications/emulators/mgba/default.nix | 5 +----
 pkgs/top-level/all-packages.nix              | 3 +--
 2 files changed, 2 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/emulators/mgba/default.nix b/pkgs/applications/emulators/mgba/default.nix
index fc568275d330..6d6f4dc527b9 100644
--- a/pkgs/applications/emulators/mgba/default.nix
+++ b/pkgs/applications/emulators/mgba/default.nix
@@ -3,8 +3,7 @@
 , fetchFromGitHub
 , SDL2
 , cmake
-, ffmpeg_4
-, imagemagick
+, ffmpeg
 , libedit
 , libelf
 , libepoxy
@@ -16,7 +15,6 @@
 }:
 
 let
-    ffmpeg = ffmpeg_4;
     lua = lua5_4;
     inherit (libsForQt5)
       qtbase
@@ -44,7 +42,6 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     SDL2
     ffmpeg
-    imagemagick
     libedit
     libelf
     libepoxy
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a20a18d9f9d2..a92d93959722 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2237,8 +2237,7 @@ with pkgs;
 
   melonDS = libsForQt5.callPackage ../applications/emulators/melonDS { };
 
-  mgba = callPackage ../applications/emulators/mgba {
-  };
+  mgba = libsForQt5.callPackage ../applications/emulators/mgba { };
 
   mupen64plus = callPackage ../applications/emulators/mupen64plus { };
 
