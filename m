From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] plausible: use fetchYarn for illustrating purposes
Date: Fri, 17 Sep 2021 05:59:32 +0000
Message-ID: <138233.patch.140582c4125e@nixpkgs.nixlore.dev>
In-Reply-To: <138233@nixpkgs.nixlore.dev>
References: <138233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138233/commits/140582c4125e0a7f69efe3ebfec551165b013a2e
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/web-apps/plausible/default.nix | 30 ++++++++++++---------
 1 file changed, 17 insertions(+), 13 deletions(-)

diff --git a/pkgs/servers/web-apps/plausible/default.nix b/pkgs/servers/web-apps/plausible/default.nix
index 40e7d878da29..e9ec9d5280a1 100644
--- a/pkgs/servers/web-apps/plausible/default.nix
+++ b/pkgs/servers/web-apps/plausible/default.nix
@@ -8,6 +8,9 @@
 , nodejs
 , fetchpatch
 , nixosTests
+, nodePackages
+, jq
+, moreutils
 }:
 
 let
@@ -36,20 +39,20 @@ let
     ];
   };
 
-  yarnDeps = mkYarnModules {
-    pname = "${pname}-yarn-deps";
+  yarnDeps = nodePackages.fetchYarn {
+    name = "${pname}-yarn-deps";
     inherit version;
-    packageJSON = ./package.json;
-    yarnNix = ./yarn.nix;
-    yarnLock = ./yarn.lock;
-    preBuild = ''
-      mkdir -p tmp/deps
-      cp -r ${mixFodDeps}/phoenix tmp/deps/phoenix
-      cp -r ${mixFodDeps}/phoenix_html tmp/deps/phoenix_html
-    '';
-    postBuild = ''
-      echo 'module.exports = {}' > $out/node_modules/flatpickr/dist/postcss.config.js
+    packageJson = "${src}/assets/package.json";
+    packageLockJson = "${src}/assets/package-lock.json";
+    postConfigure = ''
+      mkdir -p deps
+      cp -r ${mixFodDeps}/phoenix ./phoenix
+      cp -r ${mixFodDeps}/phoenix_html ./phoenix_html
+      substituteInPlace package.json --replace "../deps/phoenix" "./phoenix"
+      substituteInPlace package-lock.json  --replace "../deps/phoenix" "./phoenix"
     '';
+    
+    nodeModulesSha256 = "sha256-1QcV8TiVBQjl9yB5m3SRnap1JChhKnWTw7GY2s4Jw6s=";
   };
 in
 beamPackages.mixRelease {
@@ -76,7 +79,8 @@ beamPackages.mixRelease {
   };
 
   postBuild = ''
-    ln -sf ${yarnDeps}/node_modules assets/node_modules
+    unpackFile ${yarnDeps}
+    cp -r "${yarnDeps.name}" assets/node_modules 
     npm run deploy --prefix ./assets
 
     # for external task you need a workaround for the no deps check flag
