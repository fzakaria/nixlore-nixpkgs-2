From: "Yureka" <yuka@yuka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/13] lemmy-ui: fix build after mkYarnPackage changes
Date: Sun, 07 Nov 2021 19:58:20 +0000
Message-ID: <145004.patch.ed6aa55de570@nixpkgs.nixlore.dev>
In-Reply-To: <145004@nixpkgs.nixlore.dev>
References: <145004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145004/commits/ed6aa55de570824bdf688d704209fc17e6f9e852
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also prevent the node_modules from being duplicated in the output.
---
 pkgs/servers/web-apps/lemmy/ui.nix | 30 ++++++++++--------------------
 1 file changed, 10 insertions(+), 20 deletions(-)

diff --git a/pkgs/servers/web-apps/lemmy/ui.nix b/pkgs/servers/web-apps/lemmy/ui.nix
index f140cf071ea9..c82e6edb751c 100644
--- a/pkgs/servers/web-apps/lemmy/ui.nix
+++ b/pkgs/servers/web-apps/lemmy/ui.nix
@@ -11,17 +11,6 @@
 let
   pinData = lib.importJSON ./pin.json;
 
-  pkgConfig = {
-    node-sass = {
-      nativeBuildInputs = [ ];
-      buildInputs = [ libsass pkg-config python3 ];
-      postInstall = ''
-        LIBSASS_EXT=auto yarn --offline run build
-        rm build/config.gypi
-      '';
-    };
-  };
-
   name = "lemmy-ui";
   version = pinData.version;
 
@@ -35,9 +24,9 @@ let
 in
 mkYarnPackage {
 
-  inherit src pkgConfig name version;
+  inherit src name version;
 
-  extraBuildInputs = [ libsass ];
+  nativeBuildInputs = [ libsass pkg-config python3 ];
 
   packageJSON = ./package.json;
   offlineCache = fetchYarnDeps {
@@ -45,23 +34,24 @@ mkYarnPackage {
     sha256 = pinData.uiYarnDepsSha256;
   };
 
-  yarnPreBuild = ''
-    export npm_config_nodedir=${nodejs}
-  '';
+  npm_config_nodedir = nodejs;
 
   buildPhase = ''
+    pushd node_modules/node-sass
+    LIBSASS_EXT=auto npm run build
+    rm build/config.gypi
+    popd
+
     # Yarn writes cache directories etc to $HOME.
     export HOME=$PWD/yarn_home
 
-    ln -sf $PWD/node_modules $PWD/deps/lemmy-ui/
-
     yarn --offline build:prod
   '';
 
-  preInstall = ''
+  installPhase = ''
     mkdir $out
     cp -R ./deps/lemmy-ui/dist $out
-    cp -R ./node_modules $out
+    cp -R deps/${name}/node_modules $out
   '';
 
   distPhase = "true";
