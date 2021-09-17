From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] fetchers: add fetchYarn
Date: Fri, 17 Sep 2021 05:59:31 +0000
Message-ID: <138233.patch.3c6d8a6da061@nixpkgs.nixlore.dev>
In-Reply-To: <138233@nixpkgs.nixlore.dev>
References: <138233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138233/commits/3c6d8a6da0611241f0f99ea0f9c8fc8b88620692
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchyarn/default.nix   | 89 ++++++++++++++++++++++
 pkgs/development/node-packages/default.nix |  2 +
 2 files changed, 91 insertions(+)
 create mode 100644 pkgs/build-support/fetchyarn/default.nix

diff --git a/pkgs/build-support/fetchyarn/default.nix b/pkgs/build-support/fetchyarn/default.nix
new file mode 100644
index 000000000000..92e175f5d6bc
--- /dev/null
+++ b/pkgs/build-support/fetchyarn/default.nix
@@ -0,0 +1,89 @@
+{ lib, stdenvNoCC, cacert, git, nodePackages, jq, moreutils }:
+
+{ packageJson
+, yarnLock ? null
+, packageLockJson ? null
+, nodeModulesSha256
+, name ? "node_modules"
+, version 
+, yarnFlags ? [ "--frozen-lockfile" "--production=false" "--verbose" "--check-files" ]
+, patches ? []
+, ...
+} @ args:
+
+assert (packageLockJson != null) -> (yarnLock == null); 
+assert (yarnLock != null) -> (packageLockJson == null); 
+  
+stdenvNoCC.mkDerivation ({
+  name = "${name}-${version}.tar.gz";
+  nativeBuildInputs = [ cacert git nodePackages.yarn ];
+  
+  dontUnpack = true;
+
+  configurePhase = ''
+    runHook preConfigure
+
+    # Yarn writes cache directories etc to $HOME.
+    export HOME=$(mktemp -d yarn-home.XXX)
+
+    cp ${packageJson} ./package.json
+    
+    ${lib.optionalString (packageLockJson != null) ''
+      cp ${packageLockJson} ./package-lock.json
+    ''}
+
+    ${lib.optionalString (yarnLock != null) ''
+      cp ${yarnLock} ./yarn.lock
+    ''}
+    
+    packageJsonVersion=$(${jq}/bin/jq '.version' package.json)
+    
+    if [[ $packageJsonVersion == null ]]; then
+        echo "Warning: missing version in package.json"
+        echo "yarn will not work properly without a version attribute, patching..."
+        ${jq}/bin/jq '.version = "${version}"' package.json | ${moreutils}/bin/sponge package.json
+    fi
+
+    yarn config set yarn-offline-mirror $name
+    yarn config set disable-self-update-check true
+    
+    runHook postConfigure
+  '';
+  
+  buildPhase = ''
+    runHook preBuild
+
+    ${lib.optionalString (packageLockJson != null) ''
+      yarn import
+      # just to remove the warning from yarn if you have both a yarn.lock and package-lock.json files
+      rm package-lock.json
+    ''}
+    
+    yarn install ${lib.concatStringsSep " " yarnFlags}
+
+    cp -r node_modules $name
+    
+    ${lib.optionalString (packageLockJson != null) ''
+      # Add the yarn.lock to allow hash invalidation
+      cp yarn.lock $name/yarn.lock
+    ''}
+    
+    runHook postBuild
+  '';
+
+  SOURCE_DATE_EPOCH=1;
+  # Build a reproducible tar, per instructions at https://reproducible-builds.org/docs/archives/  
+  installPhase = ''
+    tar --owner=0 --group=0 --numeric-owner --format=gnu \
+        --sort=name --mtime="@$SOURCE_DATE_EPOCH" \
+        -czf $out $name
+  '';
+
+  outputHashMode = "recursive";
+  outputHashAlgo = "sha256";
+  outputHash = nodeModulesSha256;  
+  
+  impureEnvVars = lib.fetchers.proxyImpureEnvVars;
+} // (builtins.removeAttrs args [
+  "name" "nodeModulesSha256" "importPackageLockJson" "yarnFlags"
+]))
diff --git a/pkgs/development/node-packages/default.nix b/pkgs/development/node-packages/default.nix
index 8ad9f2e54a2e..cec03fe08c12 100644
--- a/pkgs/development/node-packages/default.nix
+++ b/pkgs/development/node-packages/default.nix
@@ -8,6 +8,8 @@ let
     inherit (stdenv.hostPlatform) system;
   };
   self = super // {
+    fetchYarn = pkgs.callPackage ../../build-support/fetchyarn { };    
+
     "@angular/cli" = super."@angular/cli".override {
       prePatch = ''
         export NG_CLI_ANALYTICS=false
