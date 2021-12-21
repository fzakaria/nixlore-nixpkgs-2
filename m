From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Apply suggestions from code review
Date: Tue, 21 Dec 2021 18:50:44 +0000
Message-ID: <151617.patch.1121e126aeee@nixpkgs.nixlore.dev>
In-Reply-To: <151617@nixpkgs.nixlore.dev>
References: <151617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151617/commits/1121e126aeeef831d5e0c53136c12ca6ec9a89a7
X-GitHub-Login: justinas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/jellyfin-ffmpeg/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/jellyfin-ffmpeg/default.nix b/pkgs/development/libraries/jellyfin-ffmpeg/default.nix
index 3b4ec91b4212..d4752483fc56 100644
--- a/pkgs/development/libraries/jellyfin-ffmpeg/default.nix
+++ b/pkgs/development/libraries/jellyfin-ffmpeg/default.nix
@@ -1,4 +1,5 @@
 { ffmpeg_4, ffmpeg-full, fetchFromGitHub, lib }:
+
 (ffmpeg-full.override { ffmpeg = ffmpeg_4; }).overrideAttrs (old: rec {
   name = "jellyfin-ffmpeg";
   version = "4.4.1-4";
@@ -10,12 +11,12 @@
     sha256 = "0y7iskamlx30f0zknbscpi308y685nbnbf5gr9cj1znr5dlfb0bn";
   };
 
-  prePatch = ''
+  postPatch = ''
     for file in $(cat debian/patches/series); do
       patch -p1 < debian/patches/$file
     done
 
-    ${old.prePatch}
+    ${old.postPatch}
   '';
 
   doCheck = false; # https://github.com/jellyfin/jellyfin-ffmpeg/issues/79
