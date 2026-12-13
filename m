From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] the-powder-toy: drop unused lua input
Date: Sun, 13 Dec 2026 20:59:52 +0000
Message-ID: <602032.patch.ac9582a12570@nixpkgs.nixlore.dev>
In-Reply-To: <602032@nixpkgs.nixlore.dev>
References: <602032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602032/commits/ac9582a12570e56a6bf1d7bfe0a7b07be6daea66
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The meson lua option defaults to auto, which picks LuaJIT on every
platform except Emscripten. luajit is already a build input, so lua5_2
is never used.

Part of https://github.com/NixOS/nixpkgs/issues/570322.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/th/the-powder-toy/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/th/the-powder-toy/package.nix b/pkgs/by-name/th/the-powder-toy/package.nix
index c2575d81b918..57c0b1aee74d 100644
--- a/pkgs/by-name/th/the-powder-toy/package.nix
+++ b/pkgs/by-name/th/the-powder-toy/package.nix
@@ -8,7 +8,6 @@
   lib,
   libpng,
   libx11,
-  lua5_2,
   luajit,
   meson,
   ninja,
@@ -44,7 +43,6 @@ stdenv.mkDerivation (finalAttrs: {
     jsoncpp
     libpng
     libx11
-    lua5_2
     luajit
     SDL2
     zlib
