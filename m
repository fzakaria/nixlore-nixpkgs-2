From: "Winter" <winter@winter.cafe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] npmHooks.npmCheckHook: init
Date: Fri, 09 Dec 2022 02:46:47 +0000
Message-ID: <205234.patch.fd9ccfcda9d4@nixpkgs.nixlore.dev>
In-Reply-To: <205234@nixpkgs.nixlore.dev>
References: <205234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205234/commits/fd9ccfcda9d4e57125ccf8a00cba124101e48ec5
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/javascript.section.md  |  1 +
 .../node/build-npm-package/default.nix          |  8 ++++++--
 .../node/build-npm-package/hooks/default.nix    |  5 +++++
 .../build-npm-package/hooks/npm-check-hook.sh   | 17 +++++++++++++++++
 4 files changed, 29 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/build-support/node/build-npm-package/hooks/npm-check-hook.sh

diff --git a/doc/languages-frameworks/javascript.section.md b/doc/languages-frameworks/javascript.section.md
index 5a17c124a8e1..94d9abdeaf8c 100644
--- a/doc/languages-frameworks/javascript.section.md
+++ b/doc/languages-frameworks/javascript.section.md
@@ -198,6 +198,7 @@ buildNpmPackage rec {
 * `npmFlags`: Flags to pass to all npm commands.
 * `npmInstallFlags`: Flags to pass to `npm ci` and `npm prune`.
 * `npmBuildFlags`: Flags to pass to `npm run ${npmBuildScript}`.
+* `npmTestFlags`: Flags to pass to `npm test`.
 * `npmPackFlags`: Flags to pass to `npm pack`.
 
 #### prefetch-npm-deps {#javascript-buildNpmPackage-prefetch-npm-deps}
diff --git a/pkgs/build-support/node/build-npm-package/default.nix b/pkgs/build-support/node/build-npm-package/default.nix
index 26cc678c571e..943ca359d07a 100644
--- a/pkgs/build-support/node/build-npm-package/default.nix
+++ b/pkgs/build-support/node/build-npm-package/default.nix
@@ -25,6 +25,8 @@
 , npmRebuildFlags ? [ ]
   # Flags to pass to `npm run ${npmBuildScript}`.
 , npmBuildFlags ? [ ]
+  # Flags to pass to `npm test`.
+, npmTestFlags ? [ ]
   # Flags to pass to `npm pack`.
 , npmPackFlags ? [ ]
 , ...
@@ -37,16 +39,18 @@ let
     hash = npmDepsHash;
   };
 
-  inherit (npmHooks.override { inherit nodejs; }) npmConfigHook npmBuildHook npmInstallHook;
+  inherit (npmHooks.override { inherit nodejs; }) npmConfigHook npmBuildHook npmCheckHook npmInstallHook;
 in
 stdenv.mkDerivation (args // {
   inherit npmDeps npmBuildScript;
 
-  nativeBuildInputs = nativeBuildInputs ++ [ nodejs npmConfigHook npmBuildHook npmInstallHook ];
+  nativeBuildInputs = nativeBuildInputs ++ [ nodejs npmConfigHook npmBuildHook npmCheckHook npmInstallHook ];
   buildInputs = buildInputs ++ [ nodejs ];
 
   strictDeps = true;
 
+  doCheck = args.doCheck or true;
+
   # Stripping takes way too long with the amount of files required by a typical Node.js project.
   dontStrip = args.dontStrip or true;
 
diff --git a/pkgs/build-support/node/build-npm-package/hooks/default.nix b/pkgs/build-support/node/build-npm-package/hooks/default.nix
index ff0930426d4e..c1f80526ff97 100644
--- a/pkgs/build-support/node/build-npm-package/hooks/default.nix
+++ b/pkgs/build-support/node/build-npm-package/hooks/default.nix
@@ -23,6 +23,11 @@
       name = "npm-build-hook";
     } ./npm-build-hook.sh;
 
+  npmCheckHook = makeSetupHook
+    {
+      name = "npm-check-hook";
+    } ./npm-check-hook.sh;
+
   npmInstallHook = makeSetupHook
     {
       name = "npm-install-hook";
diff --git a/pkgs/build-support/node/build-npm-package/hooks/npm-check-hook.sh b/pkgs/build-support/node/build-npm-package/hooks/npm-check-hook.sh
new file mode 100644
index 000000000000..31b5ac61bf5c
--- /dev/null
+++ b/pkgs/build-support/node/build-npm-package/hooks/npm-check-hook.sh
@@ -0,0 +1,17 @@
+# shellcheck shell=bash
+
+npmCheckHook() {
+    echo "Executing npmCheckHook"
+
+    runHook preCheck
+
+    npm test $npmTestFlags "${npmTestFlagsArray[@]}" $npmFlags "${npmFlagsArray[@]}"
+
+    runHook postCheck
+
+    echo "Finished npmCheckHook"
+}
+
+if [ -z "${dontNpmCheck-}" ] && [ -z "${checkPhase-}" ]; then
+    checkPhase=npmCheckHook
+fi
