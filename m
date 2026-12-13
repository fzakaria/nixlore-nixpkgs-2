From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] bam: drop unused lua input
Date: Sun, 13 Dec 2026 20:59:37 +0000
Message-ID: <602025.patch.69120aa30f32@nixpkgs.nixlore.dev>
In-Reply-To: <602025@nixpkgs.nixlore.dev>
References: <602025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602025/commits/69120aa30f32294e2298b30622e6705591f8f5da
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

make_unix.sh compiles the Lua 5.3 bundled in src/lua, so the lua5_3
input is never used.

Part of https://github.com/NixOS/nixpkgs/issues/570322.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/ba/bam/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/ba/bam/package.nix b/pkgs/by-name/ba/bam/package.nix
index d704f8e5fa0d..0d186e64ccf1 100644
--- a/pkgs/by-name/ba/bam/package.nix
+++ b/pkgs/by-name/ba/bam/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  lua5_3,
   python3,
 }:
 
@@ -18,7 +17,6 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   nativeBuildInputs = [
-    lua5_3
     python3
   ];
 
