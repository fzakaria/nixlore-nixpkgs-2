From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] fetchers: yarn: formatting fixes
Date: Fri, 17 Sep 2021 05:59:33 +0000
Message-ID: <138233.patch.85e36f350996@nixpkgs.nixlore.dev>
In-Reply-To: <138233@nixpkgs.nixlore.dev>
References: <138233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138233/commits/85e36f3509968a925366dc268c5de5cbff6fb802
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchyarn/default.nix    | 41 +++++++++++----------
 pkgs/development/node-packages/default.nix  |  2 +-
 pkgs/servers/web-apps/plausible/default.nix |  4 +-
 3 files changed, 25 insertions(+), 22 deletions(-)

diff --git a/pkgs/build-support/fetchyarn/default.nix b/pkgs/build-support/fetchyarn/default.nix
index 92e175f5d6bc..b57924f08efc 100644
--- a/pkgs/build-support/fetchyarn/default.nix
+++ b/pkgs/build-support/fetchyarn/default.nix
@@ -5,19 +5,19 @@
 , packageLockJson ? null
 , nodeModulesSha256
 , name ? "node_modules"
-, version 
+, version
 , yarnFlags ? [ "--frozen-lockfile" "--production=false" "--verbose" "--check-files" ]
-, patches ? []
+, patches ? [ ]
 , ...
 } @ args:
 
-assert (packageLockJson != null) -> (yarnLock == null); 
-assert (yarnLock != null) -> (packageLockJson == null); 
-  
+assert (packageLockJson != null) -> (yarnLock == null);
+assert (yarnLock != null) -> (packageLockJson == null);
+
 stdenvNoCC.mkDerivation ({
   name = "${name}-${version}.tar.gz";
   nativeBuildInputs = [ cacert git nodePackages.yarn ];
-  
+
   dontUnpack = true;
 
   configurePhase = ''
@@ -27,7 +27,7 @@ stdenvNoCC.mkDerivation ({
     export HOME=$(mktemp -d yarn-home.XXX)
 
     cp ${packageJson} ./package.json
-    
+
     ${lib.optionalString (packageLockJson != null) ''
       cp ${packageLockJson} ./package-lock.json
     ''}
@@ -35,9 +35,9 @@ stdenvNoCC.mkDerivation ({
     ${lib.optionalString (yarnLock != null) ''
       cp ${yarnLock} ./yarn.lock
     ''}
-    
+
     packageJsonVersion=$(${jq}/bin/jq '.version' package.json)
-    
+
     if [[ $packageJsonVersion == null ]]; then
         echo "Warning: missing version in package.json"
         echo "yarn will not work properly without a version attribute, patching..."
@@ -46,10 +46,10 @@ stdenvNoCC.mkDerivation ({
 
     yarn config set yarn-offline-mirror $name
     yarn config set disable-self-update-check true
-    
+
     runHook postConfigure
   '';
-  
+
   buildPhase = ''
     runHook preBuild
 
@@ -58,21 +58,21 @@ stdenvNoCC.mkDerivation ({
       # just to remove the warning from yarn if you have both a yarn.lock and package-lock.json files
       rm package-lock.json
     ''}
-    
+
     yarn install ${lib.concatStringsSep " " yarnFlags}
 
     cp -r node_modules $name
-    
+
     ${lib.optionalString (packageLockJson != null) ''
       # Add the yarn.lock to allow hash invalidation
       cp yarn.lock $name/yarn.lock
     ''}
-    
+
     runHook postBuild
   '';
 
-  SOURCE_DATE_EPOCH=1;
-  # Build a reproducible tar, per instructions at https://reproducible-builds.org/docs/archives/  
+  SOURCE_DATE_EPOCH = 1;
+  # Build a reproducible tar, per instructions at https://reproducible-builds.org/docs/archives/
   installPhase = ''
     tar --owner=0 --group=0 --numeric-owner --format=gnu \
         --sort=name --mtime="@$SOURCE_DATE_EPOCH" \
@@ -81,9 +81,12 @@ stdenvNoCC.mkDerivation ({
 
   outputHashMode = "recursive";
   outputHashAlgo = "sha256";
-  outputHash = nodeModulesSha256;  
-  
+  outputHash = nodeModulesSha256;
+
   impureEnvVars = lib.fetchers.proxyImpureEnvVars;
 } // (builtins.removeAttrs args [
-  "name" "nodeModulesSha256" "importPackageLockJson" "yarnFlags"
+  "name"
+  "nodeModulesSha256"
+  "importPackageLockJson"
+  "yarnFlags"
 ]))
diff --git a/pkgs/development/node-packages/default.nix b/pkgs/development/node-packages/default.nix
index cec03fe08c12..a6f60a3bb665 100644
--- a/pkgs/development/node-packages/default.nix
+++ b/pkgs/development/node-packages/default.nix
@@ -8,7 +8,7 @@ let
     inherit (stdenv.hostPlatform) system;
   };
   self = super // {
-    fetchYarn = pkgs.callPackage ../../build-support/fetchyarn { };    
+    fetchYarn = pkgs.callPackage ../../build-support/fetchyarn { };
 
     "@angular/cli" = super."@angular/cli".override {
       prePatch = ''
diff --git a/pkgs/servers/web-apps/plausible/default.nix b/pkgs/servers/web-apps/plausible/default.nix
index e9ec9d5280a1..469e7d8f58ef 100644
--- a/pkgs/servers/web-apps/plausible/default.nix
+++ b/pkgs/servers/web-apps/plausible/default.nix
@@ -51,7 +51,7 @@ let
       substituteInPlace package.json --replace "../deps/phoenix" "./phoenix"
       substituteInPlace package-lock.json  --replace "../deps/phoenix" "./phoenix"
     '';
-    
+
     nodeModulesSha256 = "sha256-1QcV8TiVBQjl9yB5m3SRnap1JChhKnWTw7GY2s4Jw6s=";
   };
 in
@@ -80,7 +80,7 @@ beamPackages.mixRelease {
 
   postBuild = ''
     unpackFile ${yarnDeps}
-    cp -r "${yarnDeps.name}" assets/node_modules 
+    cp -r "${yarnDeps.name}" assets/node_modules
     npm run deploy --prefix ./assets
 
     # for external task you need a workaround for the no deps check flag
