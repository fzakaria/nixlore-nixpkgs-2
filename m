From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mrrescue: drop unused lua input
Date: Sun, 13 Dec 2026 20:59:40 +0000
Message-ID: <602026.patch.f4292dbadc1d@nixpkgs.nixlore.dev>
In-Reply-To: <602026@nixpkgs.nixlore.dev>
References: <602026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602026/commits/f4292dbadc1db6c8a4fa5cf4d614fe63695b5d07
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build only zips the game into a .love archive, which runs under
love (LuaJIT, or Lua 5.1 where LuaJIT is unavailable), so the lua5_2_compat input is never used.

Part of https://github.com/NixOS/nixpkgs/issues/570322.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/mr/mrrescue/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/mr/mrrescue/package.nix b/pkgs/by-name/mr/mrrescue/package.nix
index 585f20cf7c3d..da1950b7f259 100644
--- a/pkgs/by-name/mr/mrrescue/package.nix
+++ b/pkgs/by-name/mr/mrrescue/package.nix
@@ -4,7 +4,6 @@
   fetchFromGitHub,
   fetchurl,
   love,
-  lua5_2_compat,
   makeWrapper,
   makeDesktopItem,
   strip-nondeterminism,
@@ -36,7 +35,6 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   nativeBuildInputs = [
-    lua5_2_compat
     love
     makeWrapper
     strip-nondeterminism
