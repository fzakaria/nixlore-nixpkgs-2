From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] teeworlds: drop unused lua input
Date: Sun, 13 Dec 2026 20:59:50 +0000
Message-ID: <602031.patch.bb8e2d2f0320@nixpkgs.nixlore.dev>
In-Reply-To: <602031@nixpkgs.nixlore.dev>
References: <602031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602031/commits/bb8e2d2f0320c18adf051ded2c865486b08d4c64
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The CMake build never looks for Lua; bam.lua and configure.lua belong
to the old bam build. The lua5_3 input is never used.

Part of https://github.com/NixOS/nixpkgs/issues/570322.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/te/teeworlds/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/te/teeworlds/package.nix b/pkgs/by-name/te/teeworlds/package.nix
index 6808477dbf63..d36a738c125d 100644
--- a/pkgs/by-name/te/teeworlds/package.nix
+++ b/pkgs/by-name/te/teeworlds/package.nix
@@ -10,7 +10,6 @@
   libx11,
   libGLU,
   SDL2,
-  lua5_3,
   zlib,
   freetype,
   wavpack,
@@ -78,7 +77,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     python3
-    lua5_3
     zlib
     wavpack
   ]
