From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dit: use lua5_3
Date: Sun, 13 Dec 2026 22:31:13 +0000
Message-ID: <602094.patch.11d7ce6bf8bb@nixpkgs.nixlore.dev>
In-Reply-To: <602094@nixpkgs.nixlore.dev>
References: <602094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602094/commits/11d7ce6bf8bbb808cfa8dd436a0e47f5755b9f54
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

dit already links system Lua when it is in 5.1-5.3, but its scripts target
5.3: on 5.2, opening a .lua file errors in scripts/lua.lua because
table.concat on the buffer userdata needs 5.3 metamethod support.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/di/dit/package.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/di/dit/package.nix b/pkgs/by-name/di/dit/package.nix
index 206062ce4a8f..3a5662530abc 100644
--- a/pkgs/by-name/di/dit/package.nix
+++ b/pkgs/by-name/di/dit/package.nix
@@ -4,11 +4,8 @@
   stdenv,
   libiconv,
   ncurses,
-  lua5_2_compat,
+  lua5_3,
 }:
-let
-  lua = lua5_2_compat;
-in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "dit";
@@ -21,7 +18,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     ncurses
-    lua
+    lua5_3
   ]
   ++ lib.optional stdenv.hostPlatform.isDarwin libiconv;
 
