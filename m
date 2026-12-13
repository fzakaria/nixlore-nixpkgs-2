From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freeciv: use system lua5_4
Date: Sun, 13 Dec 2026 22:31:10 +0000
Message-ID: <602093.patch.6c888ae631af@nixpkgs.nixlore.dev>
In-Reply-To: <602093@nixpkgs.nixlore.dev>
References: <602093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602093/commits/6c888ae631af8df18755c233d942a94db8aa8732
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Freeciv 3.2 only accepts Lua 5.4, so the lua5_3 input was ignored and the
bundled copy was built instead. Pass lua5_4 and --enable-sys-lua=yes so
configure fails rather than silently falling back to the bundled Lua.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/fr/freeciv/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fr/freeciv/package.nix b/pkgs/by-name/fr/freeciv/package.nix
index c92e0d38e5f6..a34e3673fec7 100644
--- a/pkgs/by-name/fr/freeciv/package.nix
+++ b/pkgs/by-name/fr/freeciv/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchFromGitHub,
   autoreconfHook,
-  lua5_3,
+  lua5_4,
   pkg-config,
   python3,
   zlib,
@@ -61,7 +61,7 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals gtkClient [ wrapGAppsHook3 ];
 
   buildInputs = [
-    lua5_3
+    lua5_4
     zlib
     bzip2
     curl
@@ -94,6 +94,7 @@ stdenv.mkDerivation (finalAttrs: {
   '';
   configureFlags = [
     "--enable-shared"
+    "--enable-sys-lua=yes"
   ]
   ++ lib.optionals sdl2Client [
     "--enable-client=sdl2"
