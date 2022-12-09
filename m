From: "Winter" <winter@winter.cafe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] buildNpmPackage: patch npm to always use bundled node-gyp
Date: Fri, 09 Dec 2022 02:30:42 +0000
Message-ID: <205232.patch.1f0ddf23556a@nixpkgs.nixlore.dev>
In-Reply-To: <205232@nixpkgs.nixlore.dev>
References: <205232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205232/commits/1f0ddf23556afefd9b2c7e4296a749aec82f9ba2
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../node/build-npm-package/default.nix        | 35 ++++++++++++++++++-
 .../hooks/npm-config-hook.sh                  |  1 +
 2 files changed, 35 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/node/build-npm-package/default.nix b/pkgs/build-support/node/build-npm-package/default.nix
index 26cc678c571e..711dc700903f 100644
--- a/pkgs/build-support/node/build-npm-package/default.nix
+++ b/pkgs/build-support/node/build-npm-package/default.nix
@@ -37,12 +37,45 @@ let
     hash = npmDepsHash;
   };
 
+  patchNode =
+    let
+      npmNodeModules = "lib/node_modules/npm/node_modules";
+      setPath = "${npmNodeModules}/@npmcli/run-script/lib/set-path.js";
+    in
+    nodejs: stdenv.mkDerivation {
+      pname = "nodejs-gyp-patched";
+      inherit (nodejs) version;
+
+      src = nodejs;
+
+      patchPhase = ''
+        runHook prePatch
+
+        sed -i "s|const pathArr = \[\]|const pathArr = \[nodeGypPath\]; pathArr.push(PATH)|" ${setPath}
+        sed -i "/pathArr.push(nodeGypPath, PATH)/d" ${setPath}
+
+        sed -i "s|node-gyp rebuild|$out/${npmNodeModules}/node-gyp/bin/node-gyp.js rebuild|" ${npmNodeModules}/@npmcli/node-gyp/lib/index.js
+
+        runHook postPatch
+      '';
+
+      installPhase = ''
+        runHook preInstall
+
+        cp -a . $out
+
+        runHook postInstall
+      '';
+
+      dontFixup = true;
+    };
+
   inherit (npmHooks.override { inherit nodejs; }) npmConfigHook npmBuildHook npmInstallHook;
 in
 stdenv.mkDerivation (args // {
   inherit npmDeps npmBuildScript;
 
-  nativeBuildInputs = nativeBuildInputs ++ [ nodejs npmConfigHook npmBuildHook npmInstallHook ];
+  nativeBuildInputs = nativeBuildInputs ++ [ (patchNode nodejs) npmConfigHook npmBuildHook npmInstallHook ];
   buildInputs = buildInputs ++ [ nodejs ];
 
   strictDeps = true;
diff --git a/pkgs/build-support/node/build-npm-package/hooks/npm-config-hook.sh b/pkgs/build-support/node/build-npm-package/hooks/npm-config-hook.sh
index 6fa6a0f940b1..60fa90b4ed9d 100644
--- a/pkgs/build-support/node/build-npm-package/hooks/npm-config-hook.sh
+++ b/pkgs/build-support/node/build-npm-package/hooks/npm-config-hook.sh
@@ -72,6 +72,7 @@ npmConfigHook() {
     npm config set cache "$cachePath"
     npm config set offline true
     npm config set progress false
+    npm config set node_gyp "$(dirname node)/../lib/node_modules/npm/node_modules/node-gyp/bin/node-gyp.js"
 
     echo "Installing dependencies"
 
