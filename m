From: "syberant" <sybrand@neuralcoding.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dwm: refactor Removed buildPhase as it calls make by default
Date: Tue, 28 Jul 2020 23:31:36 +0000
Message-ID: <94115.patch.1275f71c0dc1@nixpkgs.nixlore.dev>
In-Reply-To: <94115@nixpkgs.nixlore.dev>
References: <94115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94115/commits/1275f71c0dc14d4ab46d8d7418eaa2846b163c68
X-GitHub-Login: syberant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/window-managers/dwm/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/applications/window-managers/dwm/default.nix b/pkgs/applications/window-managers/dwm/default.nix
index 7fddeb451fbd..455e3249adf7 100644
--- a/pkgs/applications/window-managers/dwm/default.nix
+++ b/pkgs/applications/window-managers/dwm/default.nix
@@ -24,8 +24,6 @@ stdenv.mkDerivation {
   postPatch = let configFile = if isDerivation conf || builtins.isPath conf then conf else writeText "config.def.h" conf;
   in optionalString (conf!=null) "cp ${configFile} config.def.h";
 
-  buildPhase = " make ";
-
   meta = {
     homepage = "https://suckless.org/";
     description = "Dynamic window manager for X";
