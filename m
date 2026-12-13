From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oxwm: drop unused lua input
Date: Sun, 13 Dec 2026 20:59:46 +0000
Message-ID: <602029.patch.6ed3c2889ae4@nixpkgs.nixlore.dev>
In-Reply-To: <602029@nixpkgs.nixlore.dev>
References: <602029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602029/commits/6ed3c2889ae4df7c5b177a126cdec31c6f701512
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

build.zig compiles Lua 5.4.8 from the tarball pinned in build.zig.zon,
so the lua5_4 input is never used.

Part of https://github.com/NixOS/nixpkgs/issues/570322.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/ox/oxwm/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/ox/oxwm/package.nix b/pkgs/by-name/ox/oxwm/package.nix
index 947e408f27d1..1a6aea01cf9b 100644
--- a/pkgs/by-name/ox/oxwm/package.nix
+++ b/pkgs/by-name/ox/oxwm/package.nix
@@ -7,7 +7,6 @@
   libx11,
   libxft,
   libxinerama,
-  lua5_4,
   freetype,
   fontconfig,
   versionCheckHook,
@@ -46,7 +45,6 @@ stdenv.mkDerivation (finalAttrs: {
     libx11
     libxft
     libxinerama
-    lua5_4
     freetype
     fontconfig
   ];
