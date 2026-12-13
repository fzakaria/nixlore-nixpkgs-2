From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] proxmark3: use lua5_4
Date: Sun, 13 Dec 2026 22:31:08 +0000
Message-ID: <602092.patch.69e99e2ae0cd@nixpkgs.nixlore.dev>
In-Reply-To: <602092@nixpkgs.nixlore.dev>
References: <602092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602092/commits/69e99e2ae0cde4cfb389763df59c5bcff1cb4b2a
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The client Makefile only looks up the lua5.4 pkg-config module, so the
lua5_2_compat input was ignored and the bundled Lua 5.4.7 was built instead.
FORCELUASYSTEM=1 makes the build fail instead of silently falling back.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/pr/proxmark3/package.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/pr/proxmark3/package.nix b/pkgs/by-name/pr/proxmark3/package.nix
index 31deb35a281d..d4a6ea83d4bb 100644
--- a/pkgs/by-name/pr/proxmark3/package.nix
+++ b/pkgs/by-name/pr/proxmark3/package.nix
@@ -10,7 +10,7 @@
   jansson,
   gd,
   whereami,
-  lua5_2_compat,
+  lua5_4,
   lz4,
   udevCheckHook,
   nix-update-script,
@@ -27,9 +27,6 @@
   hardwarePlatformExtras ? lib.optionalString withBlueshark "BTADDON",
   standalone ? "LF_SAMYRUN",
 }:
-let
-  lua = lua5_2_compat;
-in
 assert withBlueshark -> stdenv.hostPlatform.isLinux;
 stdenv.mkDerivation (finalAttrs: {
   pname = "proxmark3";
@@ -68,7 +65,7 @@ stdenv.mkDerivation (finalAttrs: {
     gd
     lz4
     whereami
-    lua
+    lua5_4
   ]
   ++ lib.optional withGui libsForQt5.qtbase
   ++ lib.optional withPython python3
@@ -81,6 +78,7 @@ stdenv.mkDerivation (finalAttrs: {
     "PLATFORM_EXTRAS=${hardwarePlatformExtras}"
     "STANDALONE=${standalone}"
     "USE_BREW=0"
+    "FORCELUASYSTEM=1"
   ]
   ++ lib.optional withSmall "PLATFORM_SIZE=256"
   ++ map (x: "SKIP_${x}=1") withoutFunctions;
