From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/30] add `composition-c4` files
Date: Thu, 04 May 2023 20:51:45 +0000
Message-ID: <229969.patch.7762b1661e93@nixpkgs.nixlore.dev>
In-Reply-To: <229969@nixpkgs.nixlore.dev>
References: <229969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229969/commits/7762b1661e93645fa3e14462b3a6f8b66ed8c4f6
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../php/build-composer-cache.nix              | 64 --------------
 .../php/hooks/composer-install-hook.sh        | 76 -----------------
 .../php/hooks/composer-setup-hook.sh          | 85 +++++--------------
 pkgs/build-support/php/hooks/default.nix      | 22 ++---
 pkgs/build-support/php/hooks/fetch-deps.nix   | 69 +++++++++++++++
 pkgs/development/interpreters/php/generic.nix |  2 +-
 pkgs/top-level/php-packages.nix               |  2 -
 7 files changed, 101 insertions(+), 219 deletions(-)
 delete mode 100644 pkgs/build-support/php/build-composer-cache.nix
 delete mode 100644 pkgs/build-support/php/hooks/composer-install-hook.sh
 create mode 100644 pkgs/build-support/php/hooks/fetch-deps.nix

diff --git a/pkgs/build-support/php/build-composer-cache.nix b/pkgs/build-support/php/build-composer-cache.nix
deleted file mode 100644
index b76c3872b7b3..000000000000
--- a/pkgs/build-support/php/build-composer-cache.nix
+++ /dev/null
@@ -1,64 +0,0 @@
-{ stdenvNoCC, lib, writeTextDir, php }:
-
-let
-  mkComposerVendorCacheOverride =
-  /*
-  We cannot destruct finalAttrs since the attrset below is used to construct it
-  and Nix currently does not support lazy attribute names.
-  {
-    php ? null,
-    composer ? null,
-    composerLock ? "composer.lock",
-    src,
-    vendorHash,
-    ...
-  }@finalAttrs:
-  */
-  finalAttrs: previousAttrs:
-
-  let
-    phpDrv = finalAttrs.php or php;
-    composer = finalAttrs.composer or phpDrv.packages.composer;
-  in
-    assert (lib.assertMsg (previousAttrs ? src) "mkComposerVendorCache expects src argument.");
-    assert (lib.assertMsg (previousAttrs ? vendorHash) "mkComposerVendorCache expects vendorHash argument.");
-    assert (lib.assertMsg (previousAttrs ? version) "mkComposerVendorCache expects version argument.");
-    assert (lib.assertMsg (previousAttrs ? pname) "mkComposerVendorCache expects pname argument.");
-  {
-    name = "${previousAttrs.pname}-${previousAttrs.version}-composer-cache";
-
-    # See https://github.com/NixOS/nix/issues/6660
-    dontPatchShebangs = previousAttrs.dontPatchShebangs or true;
-
-    nativeBuildInputs = (previousAttrs.nativeBuildInputs or []) ++ [
-      composer
-      phpDrv.composerHooks.composerSetupHook
-    ];
-
-    strictDeps = previousAttrs.strictDeps or true;
-
-    # Should we keep these empty phases?
-    configurePhase = previousAttrs.configurePhase or ''
-      runHook preConfigure
-
-      runHook postConfigure
-    '';
-
-    buildPhase = previousAttrs.buildPhase or ''
-      runHook preBuild
-
-      runHook postBuild
-    '';
-
-    installPhase = previousAttrs.installPhase or ''
-      runHook preInstall
-
-      runHook postInstall
-    '';
-
-    outputHashMode = "recursive";
-    outputHashAlgo = if (finalAttrs ? vendorHash && finalAttrs.vendorHash != "") then null else "sha256";
-    outputHash = finalAttrs.vendorHash or "";
-  };
-in
-  args: (stdenvNoCC.mkDerivation args).overrideAttrs mkComposerVendorCacheOverride
diff --git a/pkgs/build-support/php/hooks/composer-install-hook.sh b/pkgs/build-support/php/hooks/composer-install-hook.sh
deleted file mode 100644
index e0d330abfccf..000000000000
--- a/pkgs/build-support/php/hooks/composer-install-hook.sh
+++ /dev/null
@@ -1,76 +0,0 @@
-declare -a composerVendorCache
-declare -a installComposerDevDependencies
-declare -a runComposerScripts
-declare -a runComposerPlugins
-declare -a dontComposerInstallConfigureHook
-declare -a dontComposerInstallBuildHook
-declare -a dontComposerInstallInstallHook
-declare -a version
-
-if [[ -z "${dontComposerInstallConfigureHook-}" ]]; then
-  preConfigureHooks+=(composerInstallConfigureHook)
-fi
-
-if [[ -z "${dontComposerInstallBuildHook-}" ]]; then
-  preBuildHooks+=(composerInstallBuildHook)
-fi
-
-if [[ -z "${dontComposerInstallInstallHook-}" ]]; then
-  preInstallHooks+=(composerInstallInstallHook)
-fi
-
-composerInstallConfigureHook() {
-    echo "Executing composerInstallConfigureHook"
-
-    if [[ ! -e "${composerVendorCache}" ]]; then
-        echo "No composer cache found."
-        exit 1
-    fi
-
-    cp -fr ${composerVendorCache}/. .
-    chmod +w .composer -R
-
-    echo "Finished composerInstallConfigureHook"
-}
-
-composerInstallBuildHook() {
-    echo "Executing composerInstallBuildHook"
-
-    argstr=("--no-interaction")
-
-    if [[ ! -n ${installComposerDevDependencies-} ]]; then
-        argstr+=("--no-dev")
-    fi
-
-    if [[ ! -n ${runComposerScripts-} ]]; then
-        argstr+=("--no-scripts")
-    fi
-
-    if [[ ! -n ${runComposerPlugins-} ]]; then
-        argstr+=("--no-plugins")
-    fi
-
-    COMPOSER_DISABLE_NETWORK=1 \
-    COMPOSER_CACHE_DIR=".composer" \
-    COMPOSER_HTACCESS_PROTECT=0 \
-    COMPOSER_ROOT_VERSION="${version}" \
-    composer install "${argstr[@]}"
-
-    echo "Finished composerInstallBuildHook"
-}
-
-composerInstallInstallHook() {
-    echo "Executing composerInstallInstallHook"
-
-    mkdir -p $out/share/php/${pname}
-    rm -rf .composer
-    cp -r . $out/share/php/${pname}/
-
-    jq -r -c 'try .bin[]' composer.json | while read bin; do
-        mkdir -p $out/share/php/${pname} $out/bin
-        ln -s $out/share/php/${pname}/$bin $out/bin/$(basename $bin)
-    done
-
-    echo "Finished composerInstallInstallHook"
-}
-
diff --git a/pkgs/build-support/php/hooks/composer-setup-hook.sh b/pkgs/build-support/php/hooks/composer-setup-hook.sh
index f74ee293b7c8..d7a0fb5aa630 100644
--- a/pkgs/build-support/php/hooks/composer-setup-hook.sh
+++ b/pkgs/build-support/php/hooks/composer-setup-hook.sh
@@ -1,79 +1,34 @@
-declare -a composerLock
-declare -a composerOverrides
-declare -a installComposerDevDependencies
-declare -a runComposerScripts
-declare -a runComposerPlugins
-declare -a dontComposerSetupConfigureHook
-declare -a dontComposerSetupBuildHook
-declare -a dontComposerSetupInstallHook
-declare -a version
+composerSetupPreConfigureHook() {
+    echo "Executing composerSetupPreConfigureHook"
 
-if [[ -z "${dontComposerSetupConfigureHook-}" ]]; then
-  postConfigureHooks+=(composerSetupConfigureHook)
-fi
-
-if [[ -z "${dontComposerSetupBuildHook-}" ]]; then
-  preBuildHooks+=(composerSetupBuildHook)
-fi
-
-if [[ -z "${dontComposerSetupInstallHook-}" ]]; then
-  preInstallHooks+=(composerSetupInstallHook)
-fi
-
-composerSetupConfigureHook() {
-    echo "Executing composerSetupConfigureHook"
-
-    if [[ ! -d ".composer" ]]; then
-        mkdir -p ".composer"
+    if [[ -z $composerDeps ]]; then
+        die "composerSetupPreConfigureHook: missing composerDeps variable."
     fi
 
-    if [[ -e "$composerLock" ]]; then
-        cp $composerLock composer.lock
+    if [[ ! -f $composerDeps/packages.json ]]; then
+        die "composerSetupPreConfigureHook: Package passed to composerDeps is likely not a Composer repository - it lacks packages.json file."
     fi
 
-    if [[ ! -f "composer.lock" ]]; then
-        echo "No composer.lock file found"
-        exit 1
+    if [[ -n $composerRoot ]]; then
+        pushd "$composerRoot"
     fi
 
-    jq '. * input' "composer.json" "${composerOverrides}/composer.override.json" > newComposer.json
-    mv newComposer.json composer.json
+    # Disable fetching from packagist.
+    composer config repo.packagist false
 
-    echo "Finished composerSetupConfigureHook"
-}
+    # Add our custom repo.
+    composer config repo.c4 '{"type": "composer", "url": "file://'"$composerDeps"'"}'
 
-composerSetupBuildHook() {
-    echo "Executing composerSetupBuildHook"
+    # Synchronize the lock file with the config changes.
+    composer update --lock
 
-    argstr=("--no-interaction" "--download-only")
-
-    if [[ ! -n ${installComposerDevDependencies-} ]]; then
-        argstr+=("--no-dev")
+    if [[ -n $composerRoot ]]; then
+        popd
     fi
 
-    if [[ ! -n ${runComposerScripts-} ]]; then
-        argstr+=("--no-scripts")
-    fi
-
-    if [[ ! -n ${runComposerPlugins-} ]]; then
-        argstr+=("--no-plugins")
-    fi
-
-    COMPOSER_CACHE_DIR=".composer" \
-    COMPOSER_HTACCESS_PROTECT=0 \
-    COMPOSER_ROOT_VERSION="${version}" \
-    composer install ${argstr[@]}
-
-    echo "Finished composerSetupBuildHook"
-}
-
-composerSetupInstallHook() {
-    echo "Executing composerSetupInstallHook"
-
-    mkdir -p $out
-    cp composer.lock $out/
-    cp -ar .composer $out/
-
-    echo "Finished composerSetupInstallHook"
+    echo "Finished composerSetupPreConfigureHook"
 }
 
+if [[ -z "${dontComposerSetupPreConfigure-}" ]]; then
+    preConfigureHooks+=(composerSetupPreConfigureHook)
+fi
diff --git a/pkgs/build-support/php/hooks/default.nix b/pkgs/build-support/php/hooks/default.nix
index a3be5e80f61c..cc1aaf6f0ce7 100644
--- a/pkgs/build-support/php/hooks/default.nix
+++ b/pkgs/build-support/php/hooks/default.nix
@@ -1,5 +1,6 @@
 { buildPackages
 , callPackage
+, dieHook
 , php
 , jq
 , lib
@@ -11,16 +12,15 @@
 }:
 
 {
-  composerSetupHook = makeSetupHook {
-      name = "composer-setup-hook.sh";
-      propagatedBuildInputs = [ php unzip xz git jq ];
-      substitutions = {
-      };
-    } ./composer-setup-hook.sh;
+  composerSetupHook =
+    makeSetupHook
+      {
+        name = "composer-setup-hook.sh";
+        propagatedBuildInputs = [
+          dieHook
+        ];
+      }
+      ./composer-setup-hook.sh;
 
-  composerInstallHook = makeSetupHook {
-      name = "composer-install-hook.sh";
-      propagatedBuildInputs = [ php unzip xz git jq ];
-      substitutions = { };
-    } ./composer-install-hook.sh;
+  fetchComposerDeps = callPackage ./fetch-deps.nix { };
 }
diff --git a/pkgs/build-support/php/hooks/fetch-deps.nix b/pkgs/build-support/php/hooks/fetch-deps.nix
new file mode 100644
index 000000000000..b83b4423e891
--- /dev/null
+++ b/pkgs/build-support/php/hooks/fetch-deps.nix
@@ -0,0 +1,69 @@
+{
+  runCommand,
+  lib,
+  php,
+}:
+
+{
+  src ? null,
+  lockFile ? null,
+  includeDev ? true,
+}:
+
+assert lib.assertMsg ((src == null) != (lockFile == null)) "Either “src” or “lockFile” attribute needs to be provided.";
+
+let
+  fetchComposerPackage = pkg:
+    assert lib.assertMsg (pkg ? source && pkg.source.type == "git") "Package “${pkg.name}” does not have source of type “git”.";
+    builtins.fetchGit {
+      inherit (pkg.source) url;
+      rev = pkg.source.reference;
+      allRefs = true;
+    };
+
+  lock = lib.importJSON (if lockFile != null then lockFile else "${src}/composer.lock");
+
+  packagesToInstall = lock.packages ++ lib.optionals includeDev lock.packages-dev;
+
+  sources = builtins.map (pkg: { inherit (pkg) name version; source = fetchComposerPackage pkg; }) packagesToInstall;
+
+  repoManifest = {
+    packages =
+      let
+        makePackage =
+          pkg:
+          lib.nameValuePair
+            pkg.name
+            {
+              "${pkg.version}" =
+                pkg // {
+                  dist = {
+                    type = "path";
+                    url = "${placeholder "out"}/repo/${pkg.name}/${pkg.version}";
+                    reference =
+                      assert lib.assertMsg (pkg.source.reference == pkg.dist.reference) "Package “${pkg.name}” has a mismatch between “reference” keys of “dist” and “source” keys.";
+                      pkg.dist.reference;
+                  };
+                  source = {
+                    type = "path";
+                    url = "${placeholder "out"}/repo/${pkg.name}";
+                    reference = pkg.source.reference;
+                  };
+                };
+            };
+        composerPkgs = builtins.listToAttrs (builtins.map makePackage packagesToInstall);
+      in
+      composerPkgs;
+  };
+in
+# We are generating a repository of type Composer
+# https://getcomposer.org/doc/05-repositories.md#composer
+runCommand "repo" {
+  repoManifest = builtins.toJSON repoManifest;
+  passAsFile = [ "repoManifest" ];
+} ''
+  mkdir -p "$out/repo"
+  cd "$out"
+  ${lib.concatMapStringsSep "\n" ({name, version, source}: ''mkdir -p "repo/${name}" && ln -s "${source}" "repo/${name}/${version}"'') sources}
+  cp "$repoManifestPath" packages.json
+''
diff --git a/pkgs/development/interpreters/php/generic.nix b/pkgs/development/interpreters/php/generic.nix
index aa8e807d7028..34b9f4eefa9c 100644
--- a/pkgs/development/interpreters/php/generic.nix
+++ b/pkgs/development/interpreters/php/generic.nix
@@ -159,7 +159,7 @@ let
                 nixos = lib.recurseIntoAttrs nixosTests."php${lib.strings.replaceStrings [ "." ] [ "" ] (lib.versions.majorMinor php.version)}";
                 package = tests.php;
               };
-              inherit (php-packages) extensions buildPecl mkComposerVendorCache buildComposerProject composerHooks mkExtension;
+              inherit (php-packages) extensions buildPecl buildComposerProject composerHooks mkExtension;
               packages = php-packages.tools;
               meta = php.meta // {
                 outputsToInstall = [ "out" ];
diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
index e14e3d2691b1..6a8779d434bd 100644
--- a/pkgs/top-level/php-packages.nix
+++ b/pkgs/top-level/php-packages.nix
@@ -56,8 +56,6 @@ lib.makeScope pkgs.newScope (self: with self; {
   };
 
   composerHooks = callPackages ../build-support/php/hooks { };
-
-  mkComposerVendorCache = callPackage ../build-support/php/build-composer-cache.nix { };
   buildComposerProject = callPackage ../build-support/php/build-composer-project.nix { };
 
   # Wrap mkDerivation to prepend pname with "php-" to make names consistent
