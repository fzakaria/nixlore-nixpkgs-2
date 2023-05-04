From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/30] php: add new builder `buildComposerProject`
Date: Thu, 04 May 2023 20:51:18 +0000
Message-ID: <229969.patch.8a97a7a8686a@nixpkgs.nixlore.dev>
In-Reply-To: <229969@nixpkgs.nixlore.dev>
References: <229969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229969/commits/8a97a7a8686a70d6ea4bc2388d379aea7d000672
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/CODEOWNERS                            | 12 +--
 pkgs/build-support/build-pecl.nix             | 46 -----------
 .../php/build-composer-cache.nix              | 64 +++++++++++++++
 .../php/build-composer-project.nix            | 65 +++++++++++++++
 pkgs/build-support/php/build-pecl.nix         | 46 +++++++++++
 .../php/hooks/composer-install-hook.sh        | 76 ++++++++++++++++++
 .../php/hooks/composer-setup-hook.sh          | 79 +++++++++++++++++++
 pkgs/build-support/php/hooks/default.nix      | 26 ++++++
 pkgs/development/interpreters/php/generic.nix |  2 +-
 pkgs/top-level/php-packages.nix               | 11 ++-
 10 files changed, 371 insertions(+), 56 deletions(-)
 delete mode 100644 pkgs/build-support/build-pecl.nix
 create mode 100644 pkgs/build-support/php/build-composer-cache.nix
 create mode 100644 pkgs/build-support/php/build-composer-project.nix
 create mode 100644 pkgs/build-support/php/build-pecl.nix
 create mode 100644 pkgs/build-support/php/hooks/composer-install-hook.sh
 create mode 100644 pkgs/build-support/php/hooks/composer-setup-hook.sh
 create mode 100644 pkgs/build-support/php/hooks/default.nix

diff --git a/.github/CODEOWNERS b/.github/CODEOWNERS
index 2e223ede6939..26d4dd61cbd5 100644
--- a/.github/CODEOWNERS
+++ b/.github/CODEOWNERS
@@ -249,12 +249,12 @@ pkgs/development/python-modules/buildcatrust/ @ajs124 @lukegb @mweinelt
 /nixos/tests/prometheus-exporters.nix                        @WilliButz
 
 # PHP interpreter, packages, extensions, tests and documentation
-/doc/languages-frameworks/php.section.md          @aanderse @etu @globin @ma27 @talyz
-/nixos/tests/php                                  @aanderse @etu @globin @ma27 @talyz
-/pkgs/build-support/build-pecl.nix                @aanderse @etu @globin @ma27 @talyz
-/pkgs/development/interpreters/php       @jtojnar @aanderse @etu @globin @ma27 @talyz
-/pkgs/development/php-packages                    @aanderse @etu @globin @ma27 @talyz
-/pkgs/top-level/php-packages.nix         @jtojnar @aanderse @etu @globin @ma27 @talyz
+/doc/languages-frameworks/php.section.md          @aanderse @drupol @etu @globin @ma27 @talyz
+/nixos/tests/php                                  @aanderse @drupol @etu @globin @ma27 @talyz
+/pkgs/build-support/php                           @aanderse @drupol @etu @globin @ma27 @talyz
+/pkgs/development/interpreters/php       @jtojnar @aanderse @drupol @etu @globin @ma27 @talyz
+/pkgs/development/php-packages                    @aanderse @drupol @etu @globin @ma27 @talyz
+/pkgs/top-level/php-packages.nix         @jtojnar @aanderse @drupol @etu @globin @ma27 @talyz
 
 # Podman, CRI-O modules and related
 /nixos/modules/virtualisation/containers.nix @zowoq @adisbladis
diff --git a/pkgs/build-support/build-pecl.nix b/pkgs/build-support/build-pecl.nix
deleted file mode 100644
index 389447e066fa..000000000000
--- a/pkgs/build-support/build-pecl.nix
+++ /dev/null
@@ -1,46 +0,0 @@
-{ stdenv, lib, php, autoreconfHook, fetchurl, re2c, nix-update-script }:
-
-{ pname
-, version
-, internalDeps ? [ ]
-, peclDeps ? [ ]
-, buildInputs ? [ ]
-, nativeBuildInputs ? [ ]
-, postPhpize ? ""
-, makeFlags ? [ ]
-, src ? fetchurl {
-    url = "https://pecl.php.net/get/${pname}-${version}.tgz";
-    inherit (args) sha256;
-  }
-, passthru ? { }
-, ...
-}@args:
-
-stdenv.mkDerivation (args // {
-  name = "php-${pname}-${version}";
-  extensionName = pname;
-
-  inherit src;
-
-  nativeBuildInputs = [ autoreconfHook re2c ] ++ nativeBuildInputs;
-  buildInputs = [ php ] ++ peclDeps ++ buildInputs;
-
-  makeFlags = [ "EXTENSION_DIR=$(out)/lib/php/extensions" ] ++ makeFlags;
-
-  autoreconfPhase = ''
-    phpize
-    ${postPhpize}
-    ${lib.concatMapStringsSep "\n"
-      (dep: "mkdir -p ext; ln -s ${dep.dev}/include ext/${dep.extensionName}")
-      internalDeps}
-  '';
-  checkPhase = "NO_INTERACTON=yes make test";
-
-  passthru = passthru // {
-    # Thes flags were introduced for `nix-update` so that it can update
-    # PHP extensions correctly.
-    # See the corresponding PR: https://github.com/Mic92/nix-update/pull/123
-    isPhpExtension = true;
-    updateScript = nix-update-script {};
-  };
-})
diff --git a/pkgs/build-support/php/build-composer-cache.nix b/pkgs/build-support/php/build-composer-cache.nix
new file mode 100644
index 000000000000..b76c3872b7b3
--- /dev/null
+++ b/pkgs/build-support/php/build-composer-cache.nix
@@ -0,0 +1,64 @@
+{ stdenvNoCC, lib, writeTextDir, php }:
+
+let
+  mkComposerVendorCacheOverride =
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
+    assert (lib.assertMsg (previousAttrs ? src) "mkComposerVendorCache expects src argument.");
+    assert (lib.assertMsg (previousAttrs ? vendorHash) "mkComposerVendorCache expects vendorHash argument.");
+    assert (lib.assertMsg (previousAttrs ? version) "mkComposerVendorCache expects version argument.");
+    assert (lib.assertMsg (previousAttrs ? pname) "mkComposerVendorCache expects pname argument.");
+  {
+    name = "${previousAttrs.pname}-${previousAttrs.version}-composer-cache";
+
+    # See https://github.com/NixOS/nix/issues/6660
+    dontPatchShebangs = previousAttrs.dontPatchShebangs or true;
+
+    nativeBuildInputs = (previousAttrs.nativeBuildInputs or []) ++ [
+      composer
+      phpDrv.composerHooks.composerSetupHook
+    ];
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
+    installPhase = previousAttrs.installPhase or ''
+      runHook preInstall
+
+      runHook postInstall
+    '';
+
+    outputHashMode = "recursive";
+    outputHashAlgo = if (finalAttrs ? vendorHash && finalAttrs.vendorHash != "") then null else "sha256";
+    outputHash = finalAttrs.vendorHash or "";
+  };
+in
+  args: (stdenvNoCC.mkDerivation args).overrideAttrs mkComposerVendorCacheOverride
diff --git a/pkgs/build-support/php/build-composer-project.nix b/pkgs/build-support/php/build-composer-project.nix
new file mode 100644
index 000000000000..fe64988e635d
--- /dev/null
+++ b/pkgs/build-support/php/build-composer-project.nix
@@ -0,0 +1,65 @@
+{ stdenvNoCC, lib, writeTextDir, php }:
+
+let
+  buildComposerProjectOverride = finalAttrs: previousAttrs:
+
+  let
+    phpDrv = finalAttrs.php or php;
+    composer = finalAttrs.composer or phpDrv.packages.composer;
+    composerLock = finalAttrs.composerLock or null;
+  in {
+    nativeBuildInputs = (previousAttrs.nativeBuildInputs or []) ++ [
+      composer
+      phpDrv.composerHooks.composerInstallHook
+    ];
+
+    buildInputs = (previousAttrs.buildInputs or []) ++ [
+      phpDrv
+    ];
+
+    patches = previousAttrs.patches or [];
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
+    installPhase = previousAttrs.installPhase or ''
+      runHook preInstall
+
+      runHook postInstall
+    '';
+
+    composerOverrides = let
+        content = (previousAttrs.composerOverrides or {
+          config = {
+            autoloader-suffix = "nixPredictableAutoloaderSuffix";
+            apcu-autoloader = false;
+          };
+        });
+      in
+        writeTextDir "/composer.override.json" (if ((builtins.typeOf content) == "path")
+          then (builtins.readFile content)
+          else (builtins.toJSON content));
+
+    composerVendorCache = phpDrv.mkComposerVendorCache {
+      inherit composer composerLock;
+      inherit (finalAttrs) vendorHash src patches version composerOverrides pname;
+    };
+
+    meta = previousAttrs.meta // {
+      platforms = lib.platforms.all;
+    };
+  };
+in
+  args: (stdenvNoCC.mkDerivation args).overrideAttrs buildComposerProjectOverride
diff --git a/pkgs/build-support/php/build-pecl.nix b/pkgs/build-support/php/build-pecl.nix
new file mode 100644
index 000000000000..389447e066fa
--- /dev/null
+++ b/pkgs/build-support/php/build-pecl.nix
@@ -0,0 +1,46 @@
+{ stdenv, lib, php, autoreconfHook, fetchurl, re2c, nix-update-script }:
+
+{ pname
+, version
+, internalDeps ? [ ]
+, peclDeps ? [ ]
+, buildInputs ? [ ]
+, nativeBuildInputs ? [ ]
+, postPhpize ? ""
+, makeFlags ? [ ]
+, src ? fetchurl {
+    url = "https://pecl.php.net/get/${pname}-${version}.tgz";
+    inherit (args) sha256;
+  }
+, passthru ? { }
+, ...
+}@args:
+
+stdenv.mkDerivation (args // {
+  name = "php-${pname}-${version}";
+  extensionName = pname;
+
+  inherit src;
+
+  nativeBuildInputs = [ autoreconfHook re2c ] ++ nativeBuildInputs;
+  buildInputs = [ php ] ++ peclDeps ++ buildInputs;
+
+  makeFlags = [ "EXTENSION_DIR=$(out)/lib/php/extensions" ] ++ makeFlags;
+
+  autoreconfPhase = ''
+    phpize
+    ${postPhpize}
+    ${lib.concatMapStringsSep "\n"
+      (dep: "mkdir -p ext; ln -s ${dep.dev}/include ext/${dep.extensionName}")
+      internalDeps}
+  '';
+  checkPhase = "NO_INTERACTON=yes make test";
+
+  passthru = passthru // {
+    # Thes flags were introduced for `nix-update` so that it can update
+    # PHP extensions correctly.
+    # See the corresponding PR: https://github.com/Mic92/nix-update/pull/123
+    isPhpExtension = true;
+    updateScript = nix-update-script {};
+  };
+})
diff --git a/pkgs/build-support/php/hooks/composer-install-hook.sh b/pkgs/build-support/php/hooks/composer-install-hook.sh
new file mode 100644
index 000000000000..e0d330abfccf
--- /dev/null
+++ b/pkgs/build-support/php/hooks/composer-install-hook.sh
@@ -0,0 +1,76 @@
+declare -a composerVendorCache
+declare -a installComposerDevDependencies
+declare -a runComposerScripts
+declare -a runComposerPlugins
+declare -a dontComposerInstallConfigureHook
+declare -a dontComposerInstallBuildHook
+declare -a dontComposerInstallInstallHook
+declare -a version
+
+if [[ -z "${dontComposerInstallConfigureHook-}" ]]; then
+  preConfigureHooks+=(composerInstallConfigureHook)
+fi
+
+if [[ -z "${dontComposerInstallBuildHook-}" ]]; then
+  preBuildHooks+=(composerInstallBuildHook)
+fi
+
+if [[ -z "${dontComposerInstallInstallHook-}" ]]; then
+  preInstallHooks+=(composerInstallInstallHook)
+fi
+
+composerInstallConfigureHook() {
+    echo "Executing composerInstallConfigureHook"
+
+    if [[ ! -e "${composerVendorCache}" ]]; then
+        echo "No composer cache found."
+        exit 1
+    fi
+
+    cp -fr ${composerVendorCache}/. .
+    chmod +w .composer -R
+
+    echo "Finished composerInstallConfigureHook"
+}
+
+composerInstallBuildHook() {
+    echo "Executing composerInstallBuildHook"
+
+    argstr=("--no-interaction")
+
+    if [[ ! -n ${installComposerDevDependencies-} ]]; then
+        argstr+=("--no-dev")
+    fi
+
+    if [[ ! -n ${runComposerScripts-} ]]; then
+        argstr+=("--no-scripts")
+    fi
+
+    if [[ ! -n ${runComposerPlugins-} ]]; then
+        argstr+=("--no-plugins")
+    fi
+
+    COMPOSER_DISABLE_NETWORK=1 \
+    COMPOSER_CACHE_DIR=".composer" \
+    COMPOSER_HTACCESS_PROTECT=0 \
+    COMPOSER_ROOT_VERSION="${version}" \
+    composer install "${argstr[@]}"
+
+    echo "Finished composerInstallBuildHook"
+}
+
+composerInstallInstallHook() {
+    echo "Executing composerInstallInstallHook"
+
+    mkdir -p $out/share/php/${pname}
+    rm -rf .composer
+    cp -r . $out/share/php/${pname}/
+
+    jq -r -c 'try .bin[]' composer.json | while read bin; do
+        mkdir -p $out/share/php/${pname} $out/bin
+        ln -s $out/share/php/${pname}/$bin $out/bin/$(basename $bin)
+    done
+
+    echo "Finished composerInstallInstallHook"
+}
+
diff --git a/pkgs/build-support/php/hooks/composer-setup-hook.sh b/pkgs/build-support/php/hooks/composer-setup-hook.sh
new file mode 100644
index 000000000000..f74ee293b7c8
--- /dev/null
+++ b/pkgs/build-support/php/hooks/composer-setup-hook.sh
@@ -0,0 +1,79 @@
+declare -a composerLock
+declare -a composerOverrides
+declare -a installComposerDevDependencies
+declare -a runComposerScripts
+declare -a runComposerPlugins
+declare -a dontComposerSetupConfigureHook
+declare -a dontComposerSetupBuildHook
+declare -a dontComposerSetupInstallHook
+declare -a version
+
+if [[ -z "${dontComposerSetupConfigureHook-}" ]]; then
+  postConfigureHooks+=(composerSetupConfigureHook)
+fi
+
+if [[ -z "${dontComposerSetupBuildHook-}" ]]; then
+  preBuildHooks+=(composerSetupBuildHook)
+fi
+
+if [[ -z "${dontComposerSetupInstallHook-}" ]]; then
+  preInstallHooks+=(composerSetupInstallHook)
+fi
+
+composerSetupConfigureHook() {
+    echo "Executing composerSetupConfigureHook"
+
+    if [[ ! -d ".composer" ]]; then
+        mkdir -p ".composer"
+    fi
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
+    jq '. * input' "composer.json" "${composerOverrides}/composer.override.json" > newComposer.json
+    mv newComposer.json composer.json
+
+    echo "Finished composerSetupConfigureHook"
+}
+
+composerSetupBuildHook() {
+    echo "Executing composerSetupBuildHook"
+
+    argstr=("--no-interaction" "--download-only")
+
+    if [[ ! -n ${installComposerDevDependencies-} ]]; then
+        argstr+=("--no-dev")
+    fi
+
+    if [[ ! -n ${runComposerScripts-} ]]; then
+        argstr+=("--no-scripts")
+    fi
+
+    if [[ ! -n ${runComposerPlugins-} ]]; then
+        argstr+=("--no-plugins")
+    fi
+
+    COMPOSER_CACHE_DIR=".composer" \
+    COMPOSER_HTACCESS_PROTECT=0 \
+    COMPOSER_ROOT_VERSION="${version}" \
+    composer install ${argstr[@]}
+
+    echo "Finished composerSetupBuildHook"
+}
+
+composerSetupInstallHook() {
+    echo "Executing composerSetupInstallHook"
+
+    mkdir -p $out
+    cp composer.lock $out/
+    cp -ar .composer $out/
+
+    echo "Finished composerSetupInstallHook"
+}
+
diff --git a/pkgs/build-support/php/hooks/default.nix b/pkgs/build-support/php/hooks/default.nix
new file mode 100644
index 000000000000..a3be5e80f61c
--- /dev/null
+++ b/pkgs/build-support/php/hooks/default.nix
@@ -0,0 +1,26 @@
+{ buildPackages
+, callPackage
+, php
+, jq
+, lib
+, makeSetupHook
+, stdenvNoCC
+, unzip
+, xz
+, git
+}:
+
+{
+  composerSetupHook = makeSetupHook {
+      name = "composer-setup-hook.sh";
+      propagatedBuildInputs = [ php unzip xz git jq ];
+      substitutions = {
+      };
+    } ./composer-setup-hook.sh;
+
+  composerInstallHook = makeSetupHook {
+      name = "composer-install-hook.sh";
+      propagatedBuildInputs = [ php unzip xz git jq ];
+      substitutions = { };
+    } ./composer-install-hook.sh;
+}
diff --git a/pkgs/development/interpreters/php/generic.nix b/pkgs/development/interpreters/php/generic.nix
index 6351eacd658e..aa8e807d7028 100644
--- a/pkgs/development/interpreters/php/generic.nix
+++ b/pkgs/development/interpreters/php/generic.nix
@@ -159,7 +159,7 @@ let
                 nixos = lib.recurseIntoAttrs nixosTests."php${lib.strings.replaceStrings [ "." ] [ "" ] (lib.versions.majorMinor php.version)}";
                 package = tests.php;
               };
-              inherit (php-packages) extensions buildPecl mkExtension;
+              inherit (php-packages) extensions buildPecl mkComposerVendorCache buildComposerProject composerHooks mkExtension;
               packages = php-packages.tools;
               meta = php.meta // {
                 outputsToInstall = [ "out" ];
diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
index af4f288bb7e7..43e0ba8ac94b 100644
--- a/pkgs/top-level/php-packages.nix
+++ b/pkgs/top-level/php-packages.nix
@@ -1,4 +1,6 @@
 { stdenv
+, config
+, callPackages
 , lib
 , pkgs
 , fetchgit
@@ -49,12 +51,15 @@
 }:
 
 lib.makeScope pkgs.newScope (self: with self; {
-  buildPecl = import ../build-support/build-pecl.nix {
+  buildPecl = callPackage ../build-support/php/build-pecl.nix {
     php = php.unwrapped;
-    inherit lib;
-    inherit (pkgs) stdenv autoreconfHook fetchurl re2c nix-update-script;
   };
 
+  composerHooks = callPackages ../build-support/php/hooks { };
+
+  mkComposerVendorCache = callPackage ../build-support/php/build-composer-cache.nix { };
+  buildComposerProject = callPackage ../build-support/php/build-composer-project.nix { };
+
   # Wrap mkDerivation to prepend pname with "php-" to make names consistent
   # with how buildPecl does it and make the file easier to overview.
   mkDerivation = origArgs:
