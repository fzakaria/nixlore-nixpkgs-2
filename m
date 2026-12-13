From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fsuae: drop unused lua input
Date: Sun, 13 Dec 2026 20:59:42 +0000
Message-ID: <602027.patch.a5cbcb93dd33@nixpkgs.nixlore.dev>
In-Reply-To: <602027@nixpkgs.nixlore.dev>
References: <602027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602027/commits/a5cbcb93dd336b52fd7c205a3e5ae3340e591bf9
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

configure.ac deliberately uses only the bundled, sandboxed Lua and
never looks for a system Lua; Lua scripting is also disabled by
default. The lua5_2_compat input is never used.

Part of https://github.com/NixOS/nixpkgs/issues/570322.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/fs/fsuae/package.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/by-name/fs/fsuae/package.nix b/pkgs/by-name/fs/fsuae/package.nix
index d7bd335aea14..cfa7f633fe63 100644
--- a/pkgs/by-name/fs/fsuae/package.nix
+++ b/pkgs/by-name/fs/fsuae/package.nix
@@ -11,7 +11,6 @@
   libmpeg2,
   libx11,
   libxi,
-  lua5_2_compat,
   openal,
   pkg-config,
   strip-nondeterminism,
@@ -20,9 +19,6 @@
   zlib,
   nix-update-script,
 }:
-let
-  lua = lua5_2_compat;
-in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "fsuae";
@@ -54,7 +50,6 @@ stdenv.mkDerivation (finalAttrs: {
     libmpeg2
     libx11
     libxi
-    lua
     openal
     zlib
   ];
