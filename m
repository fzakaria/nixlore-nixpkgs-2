From: "syberant" <sybrand@neuralcoding.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dwm: add conf option Allow users to set their own config.def.h configuration file for dwm.
Date: Tue, 28 Jul 2020 23:31:35 +0000
Message-ID: <94115.patch.1371d3df8ad7@nixpkgs.nixlore.dev>
In-Reply-To: <94115@nixpkgs.nixlore.dev>
References: <94115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94115/commits/1371d3df8ad77e2373b73f98d7c127d6cfd3ae43
X-GitHub-Login: syberant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/window-managers/dwm/default.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/window-managers/dwm/default.nix b/pkgs/applications/window-managers/dwm/default.nix
index 8f9c28c78511..7fddeb451fbd 100644
--- a/pkgs/applications/window-managers/dwm/default.nix
+++ b/pkgs/applications/window-managers/dwm/default.nix
@@ -1,4 +1,6 @@
-{stdenv, fetchurl, libX11, libXinerama, libXft, patches ? []}:
+{stdenv, fetchurl, libX11, libXinerama, libXft, writeText, patches ? [], conf ? null}:
+
+with stdenv.lib;
 
 let
   name = "dwm-6.2";
@@ -18,6 +20,10 @@ stdenv.mkDerivation {
   # Allow users set their own list of patches
   inherit patches;
 
+  # Allow users to set the config.def.h file containing the configuration
+  postPatch = let configFile = if isDerivation conf || builtins.isPath conf then conf else writeText "config.def.h" conf;
+  in optionalString (conf!=null) "cp ${configFile} config.def.h";
+
   buildPhase = " make ";
 
   meta = {
