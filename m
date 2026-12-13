From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] importNpmLock.npmConfigHook: pass every element of npm flag lists
Date: Sun, 13 Dec 2026 22:18:37 +0000
Message-ID: <602085.patch.2c8b70501202@nixpkgs.nixlore.dev>
In-Reply-To: <602085@nixpkgs.nixlore.dev>
References: <602085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602085/commits/2c8b70501202bf6e1d7218c132b3bbc0dbad4a69
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 .../node/import-npm-lock/hooks/npm-config-hook.sh         | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/node/import-npm-lock/hooks/npm-config-hook.sh b/pkgs/build-support/node/import-npm-lock/hooks/npm-config-hook.sh
index 35c3a2061d4b..de56079536b9 100644
--- a/pkgs/build-support/node/import-npm-lock/hooks/npm-config-hook.sh
+++ b/pkgs/build-support/node/import-npm-lock/hooks/npm-config-hook.sh
@@ -34,7 +34,9 @@ npmConfigHook() {
 
     echo "Installing dependencies"
 
-    if ! npm install --ignore-scripts $npmInstallFlags "${npmInstallFlagsArray[@]}" $npmFlags "${npmFlagsArray[@]}"; then
+    local -a npmInstallFlagsAll=()
+    concatTo npmInstallFlagsAll npmInstallFlags npmInstallFlagsArray npmFlags npmFlagsArray
+    if ! npm install --ignore-scripts "${npmInstallFlagsAll[@]}"; then
         echo
         echo "ERROR: npm failed to install dependencies"
         echo
@@ -47,7 +49,9 @@ npmConfigHook() {
 
     patchShebangs node_modules
 
-    npm rebuild $npmRebuildFlags "${npmRebuildFlagsArray[@]}" $npmFlags "${npmFlagsArray[@]}"
+    local -a npmRebuildFlagsAll=()
+    concatTo npmRebuildFlagsAll npmRebuildFlags npmRebuildFlagsArray npmFlags npmFlagsArray
+    npm rebuild "${npmRebuildFlagsAll[@]}"
 
     patchShebangs node_modules
 
