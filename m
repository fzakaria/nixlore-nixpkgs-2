From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/35] use composer plugin `drupol/composer-local-repo-plugin`
Date: Wed, 17 May 2023 15:30:01 +0000
Message-ID: <232450.patch.78e0df7a751c@nixpkgs.nixlore.dev>
In-Reply-To: <232450@nixpkgs.nixlore.dev>
References: <232450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232450/commits/78e0df7a751c53352599e3d5e0856c33483f8637
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../php/build-composer-cache.nix              |  64 --------
 .../php/build-composer-project.nix            | 149 ++++++++++++++++--
 .../php/build-composer-repository.nix         |  81 ++++++++++
 .../php/hooks/composer-install-hook.sh        |  59 +++++--
 .../php/hooks/composer-repository-hook.sh     |  81 ++++++++++
 .../php/hooks/composer-setup-hook.sh          |  79 ----------
 pkgs/build-support/php/hooks/default.nix      |  18 ++-
 pkgs/development/interpreters/php/generic.nix |   2 +-
 .../php-packages/composer/default.nix         |   6 +-
 pkgs/top-level/php-packages.nix               |   2 +-
 10 files changed, 356 insertions(+), 185 deletions(-)
 delete mode 100644 pkgs/build-support/php/build-composer-cache.nix
 create mode 100644 pkgs/build-support/php/build-composer-repository.nix
 create mode 100644 pkgs/build-support/php/hooks/composer-repository-hook.sh
 delete mode 100644 pkgs/build-support/php/hooks/composer-setup-hook.sh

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
diff --git a/pkgs/build-support/php/build-composer-project.nix b/pkgs/build-support/php/build-composer-project.nix
index 511f441e8852..dd111f5485ef 100644
--- a/pkgs/build-support/php/build-composer-project.nix
+++ b/pkgs/build-support/php/build-composer-project.nix
@@ -1,4 +1,4 @@
-{ stdenvNoCC, lib, writeTextDir, php, makeBinaryWrapper }:
+{ stdenvNoCC, lib, writeTextDir, php, makeBinaryWrapper, fetchFromGitHub, fetchurl }:
 
 let
   buildComposerProjectOverride = finalAttrs: previousAttrs:
@@ -7,6 +7,7 @@ let
     phpDrv = finalAttrs.php or php;
     composer = finalAttrs.composer or phpDrv.packages.composer;
     composerLock = finalAttrs.composerLock or null;
+    composerHomeDir = finalAttrs.composerHomeDir or null;
   in {
     nativeBuildInputs = (previousAttrs.nativeBuildInputs or []) ++ [
       composer
@@ -18,7 +19,6 @@ let
     ];
 
     patches = previousAttrs.patches or [];
-
     strictDeps = previousAttrs.strictDeps or true;
 
     # Should we keep these empty phases?
@@ -34,30 +34,145 @@ let
       runHook postBuild
     '';
 
+    doCheck = previousAttrs.doCheck or true;
+    checkPhase = previousAttrs.checkPhase or ''
+      runHook preCheck
+
+      runHook postCheck
+    '';
+
     installPhase = previousAttrs.installPhase or ''
       runHook preInstall
 
       runHook postInstall
     '';
 
-    composerOverrides = let
-        content = (previousAttrs.composerOverrides or {
-          config = {
-            autoloader-suffix = "nixPredictableAutoloaderSuffix";
-            apcu-autoloader = false;
-          };
-        });
-      in
-        writeTextDir "/composer.override.json" (if ((builtins.typeOf content) == "path")
-          then (builtins.readFile content)
-          else (builtins.toJSON content));
-
-    composerVendorCache = phpDrv.mkComposerVendorCache {
+    composerKeys = stdenvNoCC.mkDerivation (finalComposerKeysAttrs: {
+        pname = "composer-keys";
+        version = "1.0.0";
+
+        srcs = [
+          (fetchurl {
+            name = "keys.dev.pub";
+            hash = "sha256-Ky34n7JYHmabRmi0UQl9SgP03C16Bt8ZdVQGRJSpCjE=";
+            url = "https://composer.github.io/snapshots.pub";
+          })
+          (fetchurl {
+            name = "keys.tags.pub";
+            hash = "sha256-2PPjUEN787U0Lb8EYGTr0fAX68cglVQzGUNgoBz9B08=";
+            url = "https://composer.github.io/releases.pub";
+          })
+        ];
+
+        unpackPhase = ''
+          runHook preUnpack
+
+          for _src in $srcs; do
+            cp "$_src" $(stripHash "$_src")
+          done
+
+          runHook postUnpack
+        '';
+
+        installPhase = ''
+          runHook preInstall
+
+          mkdir -p $out
+          cp *.pub $out/
+
+          runHook postInstall
+        '';
+      });
+
+    composerHomeDir = stdenvNoCC.mkDerivation (finalComposerHomeAttrs: {
+      pname = "composer-home-dir-with-repo-plugin";
+      version = "9e1144ba0f3e98442bbfc955edd148be281c4148";
+
+      src = fetchFromGitHub {
+        owner = "drupol";
+        repo = "composer-local-repo-plugin";
+        rev = finalComposerHomeAttrs.version;
+        hash = "sha256-puhzLweuoJ2vynToZI7rVO1eWNt2cWWCKeP+uQjGTY4=";
+      };
+
+      doCheck = true;
+      dontUnpack = true;
+
+      COMPOSER_HOME="/build";
+      COMPOSER_CACHE_DIR="/dev/null";
+      COMPOSER_MIRROR_PATH_REPOS="1";
+      COMPOSER_HTACCESS_PROTECT="0";
+
+      nativeBuildInputs = [
+        composer
+      ];
+
+      configurePhase = ''
+        cp -ar ${finalAttrs.composerKeys}/* $COMPOSER_HOME/
+
+        composer --no-ansi --version
+        composer diagnose
+      '';
+
+      buildPhase = ''
+        runHook preBuild
+
+        # Configure composer globally
+        composer global init --quiet --no-interaction --no-ansi \
+          --name="nixos/composer" \
+          --homepage "https://nixos.org/" \
+          --description "Composer home directory with drupol/composer-local-repo-plugin" \
+          --license "MIT"
+
+        composer global config --quiet minimum-stability dev
+        composer global config --quiet prefer-stable true
+        composer global config --quiet autoloader-suffix "nixPredictableAutoloaderSuffix"
+        composer global config --quiet apcu-autoloader false
+        composer global config --quiet allow-plugins.drupol/composer-local-repo-plugin true
+        composer global config --quiet repo.plugin '{"type": "path", "url": "/build"}'
+        composer global --no-ansi validate
+
+        # Install the local repository plugin
+        composer global require --quiet --no-ansi --no-interaction drupol/composer-local-repo-plugin
+
+        composer global config --quiet --no-ansi --unset repositories
+
+        runHook postBuild
+      '';
+
+      checkPhase = ''
+        # Test if the plugin is installed correctly
+        composer global show --no-ansi drupol/composer-local-repo-plugin
+      '';
+
+      installPhase = ''
+        runHook preInstall
+
+        mkdir -p $out
+        cp -ar composer.json composer.lock vendor $out/
+        cp -ar ${finalAttrs.composerKeys}/* $out/
+
+        runHook postInstall
+      '';
+
+      outputHashMode = "recursive";
+      outputHashAlgo = "sha256";
+      outputHash = "sha256-fCZGhsi/j+C7q9zna6M09Pbfcydc7iqM5QWEI4nh/8Q=";
+    });
+
+    COMPOSER_CACHE_DIR="/dev/null";
+    COMPOSER_PROCESS_TIMEOUT="0";
+    COMPOSER_HTACCESS_PROTECT="0";
+    COMPOSER_DISABLE_NETWORK="1";
+    COMPOSER_HOME="${finalAttrs.composerHomeDir}";
+    COMPOSER_MIRROR_PATH_REPOS="1";
+
+    composerRepository = phpDrv.mkComposerRepository {
       inherit composer composerLock;
-      inherit (finalAttrs) vendorHash src patches version composerOverrides pname;
+      inherit (finalAttrs) composerHomeDir patches pname src vendorHash version;
     };
 
-    meta = previousAttrs.meta // {
+    meta = previousAttrs.meta or {} // {
       platforms = lib.platforms.all;
     };
   };
diff --git a/pkgs/build-support/php/build-composer-repository.nix b/pkgs/build-support/php/build-composer-repository.nix
new file mode 100644
index 000000000000..80ff43550f6c
--- /dev/null
+++ b/pkgs/build-support/php/build-composer-repository.nix
@@ -0,0 +1,81 @@
+{ stdenvNoCC, lib, writeTextDir, fetchFromGitHub, php }:
+
+let
+  mkComposerRepositoryOverride =
+  /*
+  We cannot destruct finalAttrs since the attrset below is used to construct it
+  and Nix currently does not support lazy attribute names.
+  {
+    php ? null,
+    composer ? null,
+    composerLock ? "composer.lock",
+    src,
+    vendorHash,
+    ...
+  }@finalAttrs:
+  */
+  finalAttrs: previousAttrs:
+
+  let
+    phpDrv = finalAttrs.php or php;
+    composer = finalAttrs.composer or phpDrv.packages.composer;
+  in
+    assert (lib.assertMsg (previousAttrs ? src) "mkComposerRepository expects src argument.");
+    assert (lib.assertMsg (previousAttrs ? vendorHash) "mkComposerRepository expects vendorHash argument.");
+    assert (lib.assertMsg (previousAttrs ? version) "mkComposerRepository expects version argument.");
+    assert (lib.assertMsg (previousAttrs ? pname) "mkComposerRepository expects pname argument.");
+    assert (lib.assertMsg (previousAttrs ? composerHomeDir) "mkComposerRepository expects composerHomeDir argument.");
+  {
+    name = "${previousAttrs.pname}-${previousAttrs.version}-composer-repository";
+
+    # See https://github.com/NixOS/nix/issues/6660
+    dontPatchShebangs = previousAttrs.dontPatchShebangs or true;
+
+    nativeBuildInputs = (previousAttrs.nativeBuildInputs or []) ++ [
+      composer
+      phpDrv.composerHooks.composerRepositoryHook
+    ];
+
+    buildInputs = previousAttrs.buildInputs or [];
+
+    strictDeps = previousAttrs.strictDeps or true;
+
+    # Should we keep these empty phases?
+    configurePhase = previousAttrs.configurePhase or ''
+      runHook preConfigure
+
+      runHook postConfigure
+    '';
+
+    buildPhase = previousAttrs.buildPhase or ''
+      runHook preBuild
+
+      runHook postBuild
+    '';
+
+    doCheck = previousAttrs.doCheck or true;
+    checkPhase = previousAttrs.checkPhase or ''
+      runHook preCheck
+
+      runHook postCheck
+    '';
+
+    installPhase = previousAttrs.installPhase or ''
+      runHook preInstall
+
+      runHook postInstall
+    '';
+
+    COMPOSER_CACHE_DIR="/dev/null";
+    COMPOSER_PROCESS_TIMEOUT="0";
+    COMPOSER_HTACCESS_PROTECT="0";
+    COMPOSER_DISABLE_NETWORK="0";
+    COMPOSER_HOME="${finalAttrs.composerHomeDir}";
+    COMPOSER_MIRROR_PATH_REPOS="1";
+
+    outputHashMode = "recursive";
+    outputHashAlgo = if (finalAttrs ? vendorHash && finalAttrs.vendorHash != "") then null else "sha256";
+    outputHash = finalAttrs.vendorHash or "";
+  };
+in
+  args: (stdenvNoCC.mkDerivation args).overrideAttrs mkComposerRepositoryOverride
diff --git a/pkgs/build-support/php/hooks/composer-install-hook.sh b/pkgs/build-support/php/hooks/composer-install-hook.sh
index e0d330abfccf..70d1dd381b4d 100644
--- a/pkgs/build-support/php/hooks/composer-install-hook.sh
+++ b/pkgs/build-support/php/hooks/composer-install-hook.sh
@@ -1,3 +1,4 @@
+declare -a composerHomeDir
 declare -a composerVendorCache
 declare -a installComposerDevDependencies
 declare -a runComposerScripts
@@ -15,6 +16,10 @@ if [[ -z "${dontComposerInstallBuildHook-}" ]]; then
   preBuildHooks+=(composerInstallBuildHook)
 fi
 
+if [[ -z "${dontComposerInstallCheckHook-}" ]]; then
+  preBuildHooks+=(composerInstallCheckHook)
+fi
+
 if [[ -z "${dontComposerInstallInstallHook-}" ]]; then
   preInstallHooks+=(composerInstallInstallHook)
 fi
@@ -22,13 +27,23 @@ fi
 composerInstallConfigureHook() {
     echo "Executing composerInstallConfigureHook"
 
-    if [[ ! -e "${composerVendorCache}" ]]; then
-        echo "No composer cache found."
+    if [[ ! -e "${composerRepository}" ]]; then
+        echo "No local composer repository found."
+        exit 1
+    fi
+
+    if [[ -e "$composerLock" ]]; then
+        cp $composerLock composer.lock
+        chmod +w composer.lock
+    fi
+
+    if [[ ! -f "composer.lock" ]]; then
+        echo "No composer.lock file found"
         exit 1
     fi
 
-    cp -fr ${composerVendorCache}/. .
-    chmod +w .composer -R
+    cp ${composerRepository}/composer.json .
+    cp ${composerRepository}/composer.lock .
 
     echo "Finished composerInstallConfigureHook"
 }
@@ -36,7 +51,29 @@ composerInstallConfigureHook() {
 composerInstallBuildHook() {
     echo "Executing composerInstallBuildHook"
 
-    argstr=("--no-interaction")
+    composer --no-ansi build-local-repo -p ${composerRepository} > packages.json
+
+    COMPOSER_ROOT_VERSION="${version}" \
+    composer update --lock --no-ansi --no-install --no-plugins --no-scripts
+
+    echo "Finished composerInstallBuildHook"
+}
+
+composerInstallCheckHook() {
+    echo "Executing composerInstallCheckHook"
+
+    argstr=("--no-interaction" "--no-ansi")
+
+    composer check-platform-reqs "${argstr[@]}"
+    composer validate "${argstr[@]}"
+
+    echo "Finished composerInstallCheckHook"
+}
+
+composerInstallInstallHook() {
+    echo "Executing composerInstallInstallHook"
+
+    argstr=("--no-interaction" "--no-ansi")
 
     if [[ ! -n ${installComposerDevDependencies-} ]]; then
         argstr+=("--no-dev")
@@ -50,20 +87,11 @@ composerInstallBuildHook() {
         argstr+=("--no-plugins")
     fi
 
-    COMPOSER_DISABLE_NETWORK=1 \
-    COMPOSER_CACHE_DIR=".composer" \
-    COMPOSER_HTACCESS_PROTECT=0 \
     COMPOSER_ROOT_VERSION="${version}" \
     composer install "${argstr[@]}"
 
-    echo "Finished composerInstallBuildHook"
-}
-
-composerInstallInstallHook() {
-    echo "Executing composerInstallInstallHook"
-
+    rm packages.json
     mkdir -p $out/share/php/${pname}
-    rm -rf .composer
     cp -r . $out/share/php/${pname}/
 
     jq -r -c 'try .bin[]' composer.json | while read bin; do
@@ -73,4 +101,3 @@ composerInstallInstallHook() {
 
     echo "Finished composerInstallInstallHook"
 }
-
diff --git a/pkgs/build-support/php/hooks/composer-repository-hook.sh b/pkgs/build-support/php/hooks/composer-repository-hook.sh
new file mode 100644
index 000000000000..3d181801c833
--- /dev/null
+++ b/pkgs/build-support/php/hooks/composer-repository-hook.sh
@@ -0,0 +1,81 @@
+declare -a composerLock
+declare -a composerOverrides
+declare -a installComposerDevDependencies
+declare -a runComposerScripts
+declare -a runComposerPlugins
+declare -a dontComposerRepositoryConfigureHook
+declare -a dontComposerRepositoryBuildHook
+declare -a dontComposerRepositoryInstallHook
+declare -a version
+
+if [[ -z "${dontComposerRepositoryConfigureHook-}" ]]; then
+  postConfigureHooks+=(composerRepositoryConfigureHook)
+fi
+
+if [[ -z "${dontComposerRepositoryBuildHook-}" ]]; then
+  preBuildHooks+=(composerRepositoryBuildHook)
+fi
+
+if [[ -z "${dontComposerRepositoryCheckHook-}" ]]; then
+  preBuildHooks+=(composerRepositoryCheckHook)
+fi
+
+if [[ -z "${dontComposerRepositoryInstallHook-}" ]]; then
+  preInstallHooks+=(composerRepositoryInstallHook)
+fi
+
+composerRepositoryConfigureHook() {
+    echo "Executing composerRepositoryConfigureHook"
+
+    if [[ -e "$composerLock" ]]; then
+        cp $composerLock composer.lock
+    fi
+
+    if [[ ! -f "composer.lock" ]]; then
+        echo "No composer.lock file found"
+        exit 1
+    fi
+
+    # Controversial part: remove all dev dependencies
+    # The development dependencies are superfluous for the actual building and
+    # execution of the application. As Composer doesn't offer a mechanism to
+    # selectively avoid downloading these dependencies, our viable solution is
+    # to manually purge them from both the composer.lock and composer.json
+    # files.
+    jq '."packages-dev" = []' composer.lock | sponge composer.lock
+    jq '."require-dev" = {}' composer.json | sponge composer.json
+
+    # Configure composer to use the local repository
+    composer config repo.packagist false
+    composer config repo.composer '{"type": "composer", "url": "file://'"$PWD"'/packages.json"}'
+
+    composer diagnose --no-ansi
+
+    echo "Finished composerRepositoryConfigureHook"
+}
+
+composerRepositoryBuildHook() {
+    echo "Executing composerRepositoryBuildHook"
+
+
+    echo "Finished composerRepositoryBuildHook"
+}
+
+composerRepositoryCheckHook() {
+    echo "Executing composerRepositoryCheckHook"
+
+    echo "Finished composerRepositoryCheckHook"
+}
+
+composerRepositoryInstallHook() {
+    echo "Executing composerRepositoryInstallHook"
+
+    mkdir -p $out
+
+    # Build the composer local repository
+    composer --no-ansi build-local-repo -r $out
+
+    cp -ar composer.lock composer.json $out/
+
+    echo "Finished composerRepositoryInstallHook"
+}
diff --git a/pkgs/build-support/php/hooks/composer-setup-hook.sh b/pkgs/build-support/php/hooks/composer-setup-hook.sh
deleted file mode 100644
index f74ee293b7c8..000000000000
--- a/pkgs/build-support/php/hooks/composer-setup-hook.sh
+++ /dev/null
@@ -1,79 +0,0 @@
-declare -a composerLock
-declare -a composerOverrides
-declare -a installComposerDevDependencies
-declare -a runComposerScripts
-declare -a runComposerPlugins
-declare -a dontComposerSetupConfigureHook
-declare -a dontComposerSetupBuildHook
-declare -a dontComposerSetupInstallHook
-declare -a version
-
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
-    fi
-
-    if [[ -e "$composerLock" ]]; then
-        cp $composerLock composer.lock
-    fi
-
-    if [[ ! -f "composer.lock" ]]; then
-        echo "No composer.lock file found"
-        exit 1
-    fi
-
-    jq '. * input' "composer.json" "${composerOverrides}/composer.override.json" > newComposer.json
-    mv newComposer.json composer.json
-
-    echo "Finished composerSetupConfigureHook"
-}
-
-composerSetupBuildHook() {
-    echo "Executing composerSetupBuildHook"
-
-    argstr=("--no-interaction" "--download-only")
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
-}
-
diff --git a/pkgs/build-support/php/hooks/default.nix b/pkgs/build-support/php/hooks/default.nix
index a3be5e80f61c..fd79599b60a1 100644
--- a/pkgs/build-support/php/hooks/default.nix
+++ b/pkgs/build-support/php/hooks/default.nix
@@ -6,21 +6,29 @@
 , makeSetupHook
 , stdenvNoCC
 , unzip
+, _7zz
 , xz
 , git
+, curl
+, openssh
+, cacert
+, moreutils
 }:
 
 {
-  composerSetupHook = makeSetupHook {
-      name = "composer-setup-hook.sh";
-      propagatedBuildInputs = [ php unzip xz git jq ];
+  composerRepositoryHook = makeSetupHook {
+      name = "composer-repository-hook.sh";
+      # TODO: How can we get rid of this list of tools
+      # and inherit them from build-composer-project.buildInputs ?
+      # Is it even a good idea?
+      propagatedBuildInputs = [ php jq moreutils unzip _7zz xz git curl openssh cacert ];
       substitutions = {
       };
-    } ./composer-setup-hook.sh;
+    } ./composer-repository-hook.sh;
 
   composerInstallHook = makeSetupHook {
       name = "composer-install-hook.sh";
-      propagatedBuildInputs = [ php unzip xz git jq ];
+      propagatedBuildInputs = [ php jq moreutils unzip _7zz xz git curl openssh cacert ];
       substitutions = { };
     } ./composer-install-hook.sh;
 }
diff --git a/pkgs/development/interpreters/php/generic.nix b/pkgs/development/interpreters/php/generic.nix
index aa8e807d7028..78f5c44ee1ff 100644
--- a/pkgs/development/interpreters/php/generic.nix
+++ b/pkgs/development/interpreters/php/generic.nix
@@ -159,7 +159,7 @@ let
                 nixos = lib.recurseIntoAttrs nixosTests."php${lib.strings.replaceStrings [ "." ] [ "" ] (lib.versions.majorMinor php.version)}";
                 package = tests.php;
               };
-              inherit (php-packages) extensions buildPecl mkComposerVendorCache buildComposerProject composerHooks mkExtension;
+              inherit (php-packages) extensions buildPecl mkComposerRepository buildComposerProject composerHooks mkExtension;
               packages = php-packages.tools;
               meta = php.meta // {
                 outputsToInstall = [ "out" ];
diff --git a/pkgs/development/php-packages/composer/default.nix b/pkgs/development/php-packages/composer/default.nix
index 3a29e28ec7c4..67d55033cb3a 100644
--- a/pkgs/development/php-packages/composer/default.nix
+++ b/pkgs/development/php-packages/composer/default.nix
@@ -1,4 +1,4 @@
-{ mkDerivation, lib, fetchFromGitHub, php, makeBinaryWrapper, fetchurl, unzip }:
+{ mkDerivation, lib, fetchFromGitHub, php, makeBinaryWrapper, fetchurl, unzip, _7zz, git, openssh, curl }:
 
 php.buildComposerProject (finalAttrs: {
   pname = "composer";
@@ -19,11 +19,13 @@ php.buildComposerProject (finalAttrs: {
 
     installPhase = ''
       runHook preInstall
+
       mkdir -p $out/bin
       install -D $src $out/libexec/composer/composer.phar
       makeWrapper ${php}/bin/php $out/bin/composer \
         --add-flags "$out/libexec/composer/composer.phar" \
-        --prefix PATH : ${lib.makeBinPath [ unzip ]}
+        --prefix PATH : ${lib.makeBinPath [ _7zz unzip git curl openssh ]}
+
       runHook postInstall
     '';
 
diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
index e14e3d2691b1..7adc2c59a1fc 100644
--- a/pkgs/top-level/php-packages.nix
+++ b/pkgs/top-level/php-packages.nix
@@ -57,7 +57,7 @@ lib.makeScope pkgs.newScope (self: with self; {
 
   composerHooks = callPackages ../build-support/php/hooks { };
 
-  mkComposerVendorCache = callPackage ../build-support/php/build-composer-cache.nix { };
+  mkComposerRepository = callPackage ../build-support/php/build-composer-repository.nix { };
   buildComposerProject = callPackage ../build-support/php/build-composer-project.nix { };
 
   # Wrap mkDerivation to prepend pname with "php-" to make names consistent
