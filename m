From: "Dan Xin" <davinci42.cn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] powermanga: unbreak on darwin
Date: Wed, 02 Dec 2026 15:57:39 +0000
Message-ID: <596685.patch.093ade22fd58@nixpkgs.nixlore.dev>
In-Reply-To: <596685@nixpkgs.nixlore.dev>
References: <596685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596685/commits/093ade22fd581423803361343519d1b1a65ca36e
X-GitHub-Login: DaVinci42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Crush:copilot/gemini-4-neon
---
 pkgs/by-name/po/powermanga/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/po/powermanga/package.nix b/pkgs/by-name/po/powermanga/package.nix
index 30b467745eee..0401effd6295 100644
--- a/pkgs/by-name/po/powermanga/package.nix
+++ b/pkgs/by-name/po/powermanga/package.nix
@@ -37,7 +37,10 @@ stdenv.mkDerivation (finalAttrs: {
     ./bootstrap
   '';
 
-  configureFlags = [ "SDL_CONFIG=${lib.getExe' (lib.getDev SDL) "sdl-config"}" ];
+  configureFlags = [
+    "SDL_CONFIG=${lib.getExe' (lib.getDev SDL) "sdl-config"}"
+  ]
+  ++ lib.optional stdenv.hostPlatform.isDarwin "--disable-sdltest";
 
   installFlags = [
     # Default is $(out)/games
@@ -62,6 +65,5 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [ fgaz ];
     platforms = lib.platforms.all;
-    broken = stdenv.hostPlatform.isDarwin;
   };
 })
