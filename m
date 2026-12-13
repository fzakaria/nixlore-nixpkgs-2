From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] duckmarines: drop unused lua input
Date: Sun, 13 Dec 2026 20:59:39 +0000
Message-ID: <602026.patch.418a2646a109@nixpkgs.nixlore.dev>
In-Reply-To: <602026@nixpkgs.nixlore.dev>
References: <602026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602026/commits/418a2646a10924f7712fcd36db25435b9822be78
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build only zips the game into a .love archive, which runs under
love (LuaJIT, or Lua 5.1 where LuaJIT is unavailable), so the lua5_2_compat input is never used.

Part of https://github.com/NixOS/nixpkgs/issues/570322.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/du/duckmarines/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/du/duckmarines/package.nix b/pkgs/by-name/du/duckmarines/package.nix
index 924c8821f5a6..867a15c50cd4 100644
--- a/pkgs/by-name/du/duckmarines/package.nix
+++ b/pkgs/by-name/du/duckmarines/package.nix
@@ -4,7 +4,6 @@
   fetchFromGitHub,
   fetchurl,
   love,
-  lua5_2_compat,
   makeWrapper,
   makeDesktopItem,
   strip-nondeterminism,
@@ -46,7 +45,6 @@ stdenv.mkDerivation (finalAttrs: {
     zip
   ];
   buildInputs = [
-    lua5_2_compat
     love
   ];
 
