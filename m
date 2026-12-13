From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libresprite: drop unused lua input
Date: Sun, 13 Dec 2026 20:59:44 +0000
Message-ID: <602028.patch.96cee484a637@nixpkgs.nixlore.dev>
In-Reply-To: <602028@nixpkgs.nixlore.dev>
References: <602028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602028/commits/96cee484a6372c79b31a05aeb138a4f71cc93315
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LibreSprite scripts in JavaScript through the bundled Duktape. Its
CMake build never looks for Lua, so the lua5_2_compat input is never
used.

Part of https://github.com/NixOS/nixpkgs/issues/570322.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/li/libresprite/package.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/by-name/li/libresprite/package.nix b/pkgs/by-name/li/libresprite/package.nix
index c6081747647a..fd4d63a16e68 100644
--- a/pkgs/by-name/li/libresprite/package.nix
+++ b/pkgs/by-name/li/libresprite/package.nix
@@ -21,13 +21,9 @@
   zlib,
   SDL2,
   SDL2_image,
-  lua5_2_compat,
 
   nixosTests,
 }:
-let
-  lua = lua5_2_compat;
-in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libresprite";
@@ -68,7 +64,6 @@ stdenv.mkDerivation (finalAttrs: {
     zlib
     SDL2
     SDL2_image
-    lua
     # no v8 due to missing libplatform and libbase
   ]
   ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
