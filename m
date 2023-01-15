From: "Winter" <winter@winter.cafe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildYarnPackage: init
Date: Sun, 15 Jan 2023 03:17:48 +0000
Message-ID: <210814.patch.b88989330052@nixpkgs.nixlore.dev>
In-Reply-To: <210814@nixpkgs.nixlore.dev>
References: <210814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210814/commits/b889893300525688c08ff43446f823bc032e798c
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../javascript.section.md                     |  29 ++++-
 .../node/build-npm-package/default.nix        |   4 +-
 .../node/build-npm-package/hooks/default.nix  |  35 ------
 .../build-npm-package/hooks/npm-build-hook.sh |  38 ------
 .../hooks/npm-config-hook.sh                  | 115 ------------------
 .../hooks/npm-install-hook.sh                 |  43 -------
 .../node/build-yarn-package/default.nix       |  54 ++++++++
 pkgs/build-support/node/hooks/default.nix     |  53 ++++++++
 .../node/hooks/npm-build-hook.sh              |  38 ++++++
 .../node/hooks/npm-config-hook.sh             | 115 ++++++++++++++++++
 .../node/hooks/npm-install-hook.sh            |  43 +++++++
 .../node/hooks/yarn-config-hook.sh            |  84 +++++++++++++
 pkgs/servers/home-automation/evcc/default.nix |   4 +-
 pkgs/top-level/all-packages.nix               |   4 +-
 14 files changed, 420 insertions(+), 239 deletions(-)
 delete mode 100644 pkgs/build-support/node/build-npm-package/hooks/default.nix
 delete mode 100644 pkgs/build-support/node/build-npm-package/hooks/npm-build-hook.sh
 delete mode 100644 pkgs/build-support/node/build-npm-package/hooks/npm-config-hook.sh
 delete mode 100644 pkgs/build-support/node/build-npm-package/hooks/npm-install-hook.sh
 create mode 100644 pkgs/build-support/node/build-yarn-package/default.nix
 create mode 100644 pkgs/build-support/node/hooks/default.nix
 create mode 100644 pkgs/build-support/node/hooks/npm-build-hook.sh
 create mode 100644 pkgs/build-support/node/hooks/npm-config-hook.sh
 create mode 100644 pkgs/build-support/node/hooks/npm-install-hook.sh
 create mode 100644 pkgs/build-support/node/hooks/yarn-config-hook.sh

diff --git a/doc/languages-frameworks/javascript.section.md b/doc/languages-frameworks/javascript.section.md
index 76cf6e03c257..dbca03738f35 100644
--- a/doc/languages-frameworks/javascript.section.md
+++ b/doc/languages-frameworks/javascript.section.md
@@ -157,9 +157,9 @@ git config --global url."https://github.com/".insteadOf git://github.com/
 
 ## Tool specific instructions {#javascript-tool-specific}
 
-### buildNpmPackage {#javascript-buildNpmPackage}
+### buildNpmPackage and buildYarnPackage {#javascript-buildNpmPackage}
 
-`buildNpmPackage` allows you to package npm-based projects in Nixpkgs without the use of an auto-generated dependencies file (as used in [node2nix](#javascript-node2nix)). It works by utilizing npm's cache functionality -- creating a reproducible cache that contains the dependencies of a project, and pointing npm to it.
+`buildNpmPackage` and `buildYarnPackage` allow you to package npm and Yarn based projects (respectively) in Nixpkgs without the use of an auto-generated dependencies file (as used in [node2nix](#javascript-node2nix)). They work by utilizing their cache functionalies -- creating a reproducible cache that contains the dependencies of a project, and pointing the package manager to it.
 
 ```nix
 { lib, buildNpmPackage, fetchFromGitHub }:
@@ -191,9 +191,32 @@ buildNpmPackage rec {
 }
 ```
 
+```nix
+{ lib, buildYarnPackage, sqlite, python3 }:
+
+buildYarnPackage {
+  pname = "thelounge";
+  version = "unstable-2022-12-29";
+
+  src = fetchFromGitHub {
+    owner = "thelounge";
+    repo = "thelounge";
+    rev = "8b1a4f72fa79e12b43ff3073f0d48b13d93008e7";
+    hash = "sha256-aEx3HZMLCRbH3J3+aodBs8wzOtWOoYHOW2t+MAFWHwo=";
+  };
+
+  yarnDepsHash = "sha256-IucuXHOdzbca5LVxiFzi/ig+dGJs0xFKBxVTv79ubU0=";
+
+  npmRebuildFlags = [ "--sqlite=${sqlite.dev}" ];
+
+  nativeBuildInputs = [ python3 ];
+  buildInputs = [ sqlite ];
+}
+```
+
 #### Arguments {#javascript-buildNpmPackage-arguments}
 
-* `npmDepsHash`: The output hash of the dependencies for this project. Can be calculated in advance with [`prefetch-npm-deps`](#javascript-buildNpmPackage-prefetch-npm-deps).
+* `npmDepsHash`/`yarnDepsHash`: The output hash of the dependencies for this project. Can be calculated in advance with [`prefetch-npm-deps`](#javascript-buildNpmPackage-prefetch-npm-deps).
 * `makeCacheWritable`: Whether to make the cache writable prior to installing dependencies. Don't set this unless npm tries to write to the cache directory, as it can slow down the build.
 * `npmBuildScript`: The script to run to build the project. Defaults to `"build"`.
 * `npmFlags`: Flags to pass to all npm commands.
diff --git a/pkgs/build-support/node/build-npm-package/default.nix b/pkgs/build-support/node/build-npm-package/default.nix
index 26cc678c571e..67c208ea0314 100644
--- a/pkgs/build-support/node/build-npm-package/default.nix
+++ b/pkgs/build-support/node/build-npm-package/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchNpmDeps, npmHooks, nodejs }:
+{ lib, stdenv, fetchNpmDeps, nodeHooks, nodejs }:
 
 { name ? "${args.pname}-${args.version}"
 , src ? null
@@ -37,7 +37,7 @@ let
     hash = npmDepsHash;
   };
 
-  inherit (npmHooks.override { inherit nodejs; }) npmConfigHook npmBuildHook npmInstallHook;
+  inherit (nodeHooks.override { inherit nodejs; }) npmConfigHook npmBuildHook npmInstallHook;
 in
 stdenv.mkDerivation (args // {
   inherit npmDeps npmBuildScript;
diff --git a/pkgs/build-support/node/build-npm-package/hooks/default.nix b/pkgs/build-support/node/build-npm-package/hooks/default.nix
deleted file mode 100644
index 65ac661cea51..000000000000
--- a/pkgs/build-support/node/build-npm-package/hooks/default.nix
+++ /dev/null
@@ -1,35 +0,0 @@
-{ lib, makeSetupHook, nodejs, srcOnly, buildPackages, makeWrapper }:
-
-{
-  npmConfigHook = makeSetupHook
-    {
-      name = "npm-config-hook";
-      substitutions = {
-        nodeSrc = srcOnly nodejs;
-
-        # Specify `diff`, `jq`, and `prefetch-npm-deps` by abspath to ensure that the user's build
-        # inputs do not cause us to find the wrong binaries.
-        diff = "${buildPackages.diffutils}/bin/diff";
-        jq = "${buildPackages.jq}/bin/jq";
-        prefetchNpmDeps = "${buildPackages.prefetch-npm-deps}/bin/prefetch-npm-deps";
-
-        nodeVersion = nodejs.version;
-        nodeVersionMajor = lib.versions.major nodejs.version;
-      };
-    } ./npm-config-hook.sh;
-
-  npmBuildHook = makeSetupHook
-    {
-      name = "npm-build-hook";
-    } ./npm-build-hook.sh;
-
-  npmInstallHook = makeSetupHook
-    {
-      name = "npm-install-hook";
-      deps = [ buildPackages.makeWrapper ];
-      substitutions = {
-        hostNode = "${nodejs}/bin/node";
-        jq = "${buildPackages.jq}/bin/jq";
-      };
-    } ./npm-install-hook.sh;
-}
diff --git a/pkgs/build-support/node/build-npm-package/hooks/npm-build-hook.sh b/pkgs/build-support/node/build-npm-package/hooks/npm-build-hook.sh
deleted file mode 100644
index b712e3a0543a..000000000000
--- a/pkgs/build-support/node/build-npm-package/hooks/npm-build-hook.sh
+++ /dev/null
@@ -1,38 +0,0 @@
-# shellcheck shell=bash
-
-npmBuildHook() {
-    echo "Executing npmBuildHook"
-
-    runHook preBuild
-
-    if [ -z "${npmBuildScript-}" ]; then
-        echo
-        echo "ERROR: no build script was specified"
-        echo 'Hint: set `npmBuildScript`, override `buildPhase`, or set `dontNpmBuild = true`.'
-        echo
-
-        exit 1
-    fi
-
-    if ! npm run "$npmBuildScript" $npmBuildFlags "${npmBuildFlagsArray[@]}" $npmFlags "${npmFlagsArray[@]}"; then
-        echo
-        echo 'ERROR: `npm build` failed'
-        echo
-        echo "Here are a few things you can try, depending on the error:"
-        echo "1. Make sure your build script ($npmBuildScript) exists"
-        echo '  If there is none, set `dontNpmBuild = true`.'
-        echo '2. If the error being thrown is something similar to "error:0308010C:digital envelope routines::unsupported", add `NODE_OPTIONS = "--openssl-legacy-provider"` to your derivation'
-        echo "  See https://github.com/webpack/webpack/issues/14532 for more information."
-        echo
-
-        exit 1
-    fi
-
-    runHook postBuild
-
-    echo "Finished npmBuildHook"
-}
-
-if [ -z "${dontNpmBuild-}" ] && [ -z "${buildPhase-}" ]; then
-    buildPhase=npmBuildHook
-fi
diff --git a/pkgs/build-support/node/build-npm-package/hooks/npm-config-hook.sh b/pkgs/build-support/node/build-npm-package/hooks/npm-config-hook.sh
deleted file mode 100644
index a31118626877..000000000000
--- a/pkgs/build-support/node/build-npm-package/hooks/npm-config-hook.sh
+++ /dev/null
@@ -1,115 +0,0 @@
-# shellcheck shell=bash
-
-npmConfigHook() {
-    echo "Executing npmConfigHook"
-
-    echo "Configuring npm"
-
-    export HOME="$TMPDIR"
-    export npm_config_nodedir="@nodeSrc@"
-
-    if [ -z "${npmDeps-}" ]; then
-        echo
-        echo "ERROR: no dependencies were specified"
-        echo 'Hint: set `npmDeps` if using these hooks individually. If this is happening with `buildNpmPackage`, please open an issue.'
-        echo
-
-        exit 1
-    fi
-
-    local -r cacheLockfile="$npmDeps/package-lock.json"
-    local -r srcLockfile="$PWD/package-lock.json"
-
-    echo "Validating consistency between $srcLockfile and $cacheLockfile"
-
-    if ! @diff@ "$srcLockfile" "$cacheLockfile"; then
-      # If the diff failed, first double-check that the file exists, so we can
-      # give a friendlier error msg.
-      if ! [ -e "$srcLockfile" ]; then
-        echo
-        echo "ERROR: Missing package-lock.json from src. Expected to find it at: $srcLockfile"
-        echo "Hint: You can copy a vendored package-lock.json file via postPatch."
-        echo
-
-        exit 1
-      fi
-
-      if ! [ -e "$cacheLockfile" ]; then
-        echo
-        echo "ERROR: Missing lockfile from cache. Expected to find it at: $cacheLockfile"
-        echo
-
-        exit 1
-      fi
-
-      echo
-      echo "ERROR: npmDepsHash is out of date"
-      echo
-      echo "The package-lock.json in src is not the same as the in $npmDeps."
-      echo
-      echo "To fix the issue:"
-      echo '1. Use `lib.fakeHash` as the npmDepsHash value'
-      echo "2. Build the derivation and wait for it to fail with a hash mismatch"
-      echo "3. Copy the 'got: sha256-' value back into the npmDepsHash field"
-      echo
-
-      exit 1
-    fi
-
-    @prefetchNpmDeps@ --fixup-lockfile "$srcLockfile"
-
-    local cachePath
-
-    if [ -z "${makeCacheWritable-}" ]; then
-        cachePath="$npmDeps"
-    else
-        echo "Making cache writable"
-        cp -r "$npmDeps" "$TMPDIR/cache"
-        chmod -R 700 "$TMPDIR/cache"
-        cachePath="$TMPDIR/cache"
-    fi
-
-    npm config set cache "$cachePath"
-    npm config set offline true
-    npm config set progress false
-
-    echo "Installing dependencies"
-
-    if ! npm ci --ignore-scripts $npmInstallFlags "${npmInstallFlagsArray[@]}" $npmFlags "${npmFlagsArray[@]}"; then
-        echo
-        echo "ERROR: npm failed to install dependencies"
-        echo
-        echo "Here are a few things you can try, depending on the error:"
-        echo '1. Set `makeCacheWritable = true`'
-        echo "  Note that this won't help if npm is complaining about not being able to write to the logs directory -- look above that for the actual error."
-        echo '2. Set `npmFlags = [ "--legacy-peer-deps" ]`'
-        echo
-
-        exit 1
-    fi
-
-    patchShebangs node_modules
-
-    local -r lockfileVersion="$(@jq@ .lockfileVersion package-lock.json)"
-
-    if (( lockfileVersion < 2 )); then
-      # This is required because npm consults a hidden lockfile in node_modules to figure out
-      # what to create bin links for. When using an old lockfile offline, this hidden lockfile
-      # contains insufficent data, making npm silently fail to create links. The hidden lockfile
-      # is bypassed when any file in node_modules is newer than it. Thus, we create a file when
-      # using an old lockfile, so bin links work as expected without having to downgrade Node or npm.
-      touch node_modules/.meow
-    fi
-
-    npm rebuild "${npmRebuildFlags[@]}" "${npmFlags[@]}"
-
-    if (( lockfileVersion < 2 )); then
-      rm node_modules/.meow
-    fi
-
-    patchShebangs node_modules
-
-    echo "Finished npmConfigHook"
-}
-
-postPatchHooks+=(npmConfigHook)
diff --git a/pkgs/build-support/node/build-npm-package/hooks/npm-install-hook.sh b/pkgs/build-support/node/build-npm-package/hooks/npm-install-hook.sh
deleted file mode 100644
index 59ea2da993d8..000000000000
--- a/pkgs/build-support/node/build-npm-package/hooks/npm-install-hook.sh
+++ /dev/null
@@ -1,43 +0,0 @@
-# shellcheck shell=bash
-
-npmInstallHook() {
-    echo "Executing npmInstallHook"
-
-    runHook preInstall
-
-    # `npm pack` writes to cache
-    npm config delete cache
-
-    local -r packageOut="$out/lib/node_modules/$(@jq@ --raw-output '.name' package.json)"
-
-    while IFS= read -r file; do
-        local dest="$packageOut/$(dirname "$file")"
-        mkdir -p "$dest"
-        cp "$file" "$dest"
-    done < <(@jq@ --raw-output '.[0].files | map(.path) | join("\n")' <<< "$(npm pack --json --dry-run $npmPackFlags "${npmPackFlagsArray[@]}" $npmFlags "${npmFlagsArray[@]}")")
-
-    while IFS=" " read -ra bin; do
-        mkdir -p "$out/bin"
-        makeWrapper @hostNode@ "$out/bin/${bin[0]}" --add-flags "$packageOut/${bin[1]}"
-    done < <(@jq@ --raw-output '(.bin | type) as $typ | if $typ == "string" then
-        .name + " " + .bin
-        elif $typ == "object" then .bin | to_entries | map(.key + " " + .value) | join("\n")
-        else "invalid type " + $typ | halt_error end' package.json)
-
-    local -r nodeModulesPath="$packageOut/node_modules"
-
-    if [ ! -d "$nodeModulesPath" ]; then
-        npm prune --omit dev --no-save $npmInstallFlags "${npmInstallFlagsArray[@]}" $npmFlags "${npmFlagsArray[@]}"
-        find node_modules -maxdepth 1 -type d -empty -delete
-
-        cp -r node_modules "$nodeModulesPath"
-    fi
-
-    runHook postInstall
-
-    echo "Finished npmInstallHook"
-}
-
-if [ -z "${dontNpmInstall-}" ] && [ -z "${installPhase-}" ]; then
-    installPhase=npmInstallHook
-fi
diff --git a/pkgs/build-support/node/build-yarn-package/default.nix b/pkgs/build-support/node/build-yarn-package/default.nix
new file mode 100644
index 000000000000..35e5886afb55
--- /dev/null
+++ b/pkgs/build-support/node/build-yarn-package/default.nix
@@ -0,0 +1,54 @@
+{ lib, stdenv, fetchYarnDeps, nodeHooks, nodejs }:
+
+{ name ? "${args.pname}-${args.version}"
+, src ? null
+, srcs ? null
+, sourceRoot ? null
+, prePatch ? ""
+, patches ? [ ]
+, postPatch ? ""
+, nativeBuildInputs ? [ ]
+, buildInputs ? [ ]
+  # The output hash of the dependencies for this project.
+  # Can be calculated in advance with prefetch-yarn-deps.
+, yarnDepsHash ? ""
+  # Whether to make the cache writable prior to installing dependencies.
+  # Don't set this unless npm tries to write to the cache directory, as it can slow down the build.
+, makeCacheWritable ? false
+  # The script to run to build the project.
+, npmBuildScript ? "build"
+  # Flags to pass to all npm commands.
+, npmFlags ? [ ]
+  # Flags to pass to `npm ci` and `npm prune`.
+, npmInstallFlags ? [ ]
+  # Flags to pass to `npm run ${npmBuildScript}`.
+, npmBuildFlags ? [ ]
+  # Flags to pass to `npm pack`.
+, npmPackFlags ? [ ]
+, ...
+} @ args:
+
+let
+  yarnDeps = fetchYarnDeps {
+    name = "${name}-yarn-deps";
+    yarnLock = "${src}/yarn.lock";
+    hash = yarnDepsHash;
+  };
+
+  inherit (nodeHooks.override { inherit nodejs; }) yarnConfigHook npmBuildHook npmInstallHook;
+in
+stdenv.mkDerivation (args // {
+  inherit yarnDeps npmBuildScript;
+
+  nativeBuildInputs = nativeBuildInputs ++ [ nodejs yarnConfigHook npmBuildHook npmInstallHook ];
+  buildInputs = buildInputs ++ [ nodejs ];
+
+  strictDeps = true;
+
+  # Stripping takes way too long with the amount of files required by a typical Node.js project.
+  dontStrip = args.dontStrip or true;
+
+  passthru = { inherit yarnDeps; } // (args.passthru or { });
+
+  meta = (args.meta or { }) // { platforms = args.meta.platforms or nodejs.meta.platforms; };
+})
diff --git a/pkgs/build-support/node/hooks/default.nix b/pkgs/build-support/node/hooks/default.nix
new file mode 100644
index 000000000000..05864eda91e2
--- /dev/null
+++ b/pkgs/build-support/node/hooks/default.nix
@@ -0,0 +1,53 @@
+{ lib, makeSetupHook, nodejs, srcOnly, buildPackages, makeWrapper }:
+
+{
+  npmConfigHook = makeSetupHook
+    {
+      name = "npm-config-hook";
+      substitutions = {
+        nodeSrc = srcOnly nodejs;
+
+        # Specify `diff`, `jq`, and `prefetch-npm-deps` by abspath to ensure that the user's build
+        # inputs do not cause us to find the wrong binaries.
+        diff = "${buildPackages.diffutils}/bin/diff";
+        jq = "${buildPackages.jq}/bin/jq";
+        prefetchNpmDeps = "${buildPackages.prefetch-npm-deps}/bin/prefetch-npm-deps";
+
+        nodeVersion = nodejs.version;
+        nodeVersionMajor = lib.versions.major nodejs.version;
+      };
+    } ./npm-config-hook.sh;
+
+  yarnConfigHook = makeSetupHook
+    {
+      name = "yarn-config-hook";
+      substitutions = {
+        nodeSrc = srcOnly nodejs;
+
+        # Specify `diff`, `jq`, `yarn`, and `fixup_yarn_lock` by abspath to ensure that the user's build
+        # inputs do not cause us to find the wrong binaries.
+        diff = "${buildPackages.diffutils}/bin/diff";
+        jq = "${buildPackages.jq}/bin/jq";
+        yarn = "${buildPackages.yarn}/bin/yarn";
+        fixupYarnLock = "${buildPackages.fixup_yarn_lock}/bin/fixup_yarn_lock";
+
+        nodeVersion = nodejs.version;
+        nodeVersionMajor = lib.versions.major nodejs.version;
+      };
+    } ./yarn-config-hook.sh;
+
+  npmBuildHook = makeSetupHook
+    {
+      name = "npm-build-hook";
+    } ./npm-build-hook.sh;
+
+  npmInstallHook = makeSetupHook
+    {
+      name = "npm-install-hook";
+      deps = [ buildPackages.makeWrapper ];
+      substitutions = {
+        hostNode = "${nodejs}/bin/node";
+        jq = "${buildPackages.jq}/bin/jq";
+      };
+    } ./npm-install-hook.sh;
+}
diff --git a/pkgs/build-support/node/hooks/npm-build-hook.sh b/pkgs/build-support/node/hooks/npm-build-hook.sh
new file mode 100644
index 000000000000..b712e3a0543a
--- /dev/null
+++ b/pkgs/build-support/node/hooks/npm-build-hook.sh
@@ -0,0 +1,38 @@
+# shellcheck shell=bash
+
+npmBuildHook() {
+    echo "Executing npmBuildHook"
+
+    runHook preBuild
+
+    if [ -z "${npmBuildScript-}" ]; then
+        echo
+        echo "ERROR: no build script was specified"
+        echo 'Hint: set `npmBuildScript`, override `buildPhase`, or set `dontNpmBuild = true`.'
+        echo
+
+        exit 1
+    fi
+
+    if ! npm run "$npmBuildScript" $npmBuildFlags "${npmBuildFlagsArray[@]}" $npmFlags "${npmFlagsArray[@]}"; then
+        echo
+        echo 'ERROR: `npm build` failed'
+        echo
+        echo "Here are a few things you can try, depending on the error:"
+        echo "1. Make sure your build script ($npmBuildScript) exists"
+        echo '  If there is none, set `dontNpmBuild = true`.'
+        echo '2. If the error being thrown is something similar to "error:0308010C:digital envelope routines::unsupported", add `NODE_OPTIONS = "--openssl-legacy-provider"` to your derivation'
+        echo "  See https://github.com/webpack/webpack/issues/14532 for more information."
+        echo
+
+        exit 1
+    fi
+
+    runHook postBuild
+
+    echo "Finished npmBuildHook"
+}
+
+if [ -z "${dontNpmBuild-}" ] && [ -z "${buildPhase-}" ]; then
+    buildPhase=npmBuildHook
+fi
diff --git a/pkgs/build-support/node/hooks/npm-config-hook.sh b/pkgs/build-support/node/hooks/npm-config-hook.sh
new file mode 100644
index 000000000000..a31118626877
--- /dev/null
+++ b/pkgs/build-support/node/hooks/npm-config-hook.sh
@@ -0,0 +1,115 @@
+# shellcheck shell=bash
+
+npmConfigHook() {
+    echo "Executing npmConfigHook"
+
+    echo "Configuring npm"
+
+    export HOME="$TMPDIR"
+    export npm_config_nodedir="@nodeSrc@"
+
+    if [ -z "${npmDeps-}" ]; then
+        echo
+        echo "ERROR: no dependencies were specified"
+        echo 'Hint: set `npmDeps` if using these hooks individually. If this is happening with `buildNpmPackage`, please open an issue.'
+        echo
+
+        exit 1
+    fi
+
+    local -r cacheLockfile="$npmDeps/package-lock.json"
+    local -r srcLockfile="$PWD/package-lock.json"
+
+    echo "Validating consistency between $srcLockfile and $cacheLockfile"
+
+    if ! @diff@ "$srcLockfile" "$cacheLockfile"; then
+      # If the diff failed, first double-check that the file exists, so we can
+      # give a friendlier error msg.
+      if ! [ -e "$srcLockfile" ]; then
+        echo
+        echo "ERROR: Missing package-lock.json from src. Expected to find it at: $srcLockfile"
+        echo "Hint: You can copy a vendored package-lock.json file via postPatch."
+        echo
+
+        exit 1
+      fi
+
+      if ! [ -e "$cacheLockfile" ]; then
+        echo
+        echo "ERROR: Missing lockfile from cache. Expected to find it at: $cacheLockfile"
+        echo
+
+        exit 1
+      fi
+
+      echo
+      echo "ERROR: npmDepsHash is out of date"
+      echo
+      echo "The package-lock.json in src is not the same as the in $npmDeps."
+      echo
+      echo "To fix the issue:"
+      echo '1. Use `lib.fakeHash` as the npmDepsHash value'
+      echo "2. Build the derivation and wait for it to fail with a hash mismatch"
+      echo "3. Copy the 'got: sha256-' value back into the npmDepsHash field"
+      echo
+
+      exit 1
+    fi
+
+    @prefetchNpmDeps@ --fixup-lockfile "$srcLockfile"
+
+    local cachePath
+
+    if [ -z "${makeCacheWritable-}" ]; then
+        cachePath="$npmDeps"
+    else
+        echo "Making cache writable"
+        cp -r "$npmDeps" "$TMPDIR/cache"
+        chmod -R 700 "$TMPDIR/cache"
+        cachePath="$TMPDIR/cache"
+    fi
+
+    npm config set cache "$cachePath"
+    npm config set offline true
+    npm config set progress false
+
+    echo "Installing dependencies"
+
+    if ! npm ci --ignore-scripts $npmInstallFlags "${npmInstallFlagsArray[@]}" $npmFlags "${npmFlagsArray[@]}"; then
+        echo
+        echo "ERROR: npm failed to install dependencies"
+        echo
+        echo "Here are a few things you can try, depending on the error:"
+        echo '1. Set `makeCacheWritable = true`'
+        echo "  Note that this won't help if npm is complaining about not being able to write to the logs directory -- look above that for the actual error."
+        echo '2. Set `npmFlags = [ "--legacy-peer-deps" ]`'
+        echo
+
+        exit 1
+    fi
+
+    patchShebangs node_modules
+
+    local -r lockfileVersion="$(@jq@ .lockfileVersion package-lock.json)"
+
+    if (( lockfileVersion < 2 )); then
+      # This is required because npm consults a hidden lockfile in node_modules to figure out
+      # what to create bin links for. When using an old lockfile offline, this hidden lockfile
+      # contains insufficent data, making npm silently fail to create links. The hidden lockfile
+      # is bypassed when any file in node_modules is newer than it. Thus, we create a file when
+      # using an old lockfile, so bin links work as expected without having to downgrade Node or npm.
+      touch node_modules/.meow
+    fi
+
+    npm rebuild "${npmRebuildFlags[@]}" "${npmFlags[@]}"
+
+    if (( lockfileVersion < 2 )); then
+      rm node_modules/.meow
+    fi
+
+    patchShebangs node_modules
+
+    echo "Finished npmConfigHook"
+}
+
+postPatchHooks+=(npmConfigHook)
diff --git a/pkgs/build-support/node/hooks/npm-install-hook.sh b/pkgs/build-support/node/hooks/npm-install-hook.sh
new file mode 100644
index 000000000000..59ea2da993d8
--- /dev/null
+++ b/pkgs/build-support/node/hooks/npm-install-hook.sh
@@ -0,0 +1,43 @@
+# shellcheck shell=bash
+
+npmInstallHook() {
+    echo "Executing npmInstallHook"
+
+    runHook preInstall
+
+    # `npm pack` writes to cache
+    npm config delete cache
+
+    local -r packageOut="$out/lib/node_modules/$(@jq@ --raw-output '.name' package.json)"
+
+    while IFS= read -r file; do
+        local dest="$packageOut/$(dirname "$file")"
+        mkdir -p "$dest"
+        cp "$file" "$dest"
+    done < <(@jq@ --raw-output '.[0].files | map(.path) | join("\n")' <<< "$(npm pack --json --dry-run $npmPackFlags "${npmPackFlagsArray[@]}" $npmFlags "${npmFlagsArray[@]}")")
+
+    while IFS=" " read -ra bin; do
+        mkdir -p "$out/bin"
+        makeWrapper @hostNode@ "$out/bin/${bin[0]}" --add-flags "$packageOut/${bin[1]}"
+    done < <(@jq@ --raw-output '(.bin | type) as $typ | if $typ == "string" then
+        .name + " " + .bin
+        elif $typ == "object" then .bin | to_entries | map(.key + " " + .value) | join("\n")
+        else "invalid type " + $typ | halt_error end' package.json)
+
+    local -r nodeModulesPath="$packageOut/node_modules"
+
+    if [ ! -d "$nodeModulesPath" ]; then
+        npm prune --omit dev --no-save $npmInstallFlags "${npmInstallFlagsArray[@]}" $npmFlags "${npmFlagsArray[@]}"
+        find node_modules -maxdepth 1 -type d -empty -delete
+
+        cp -r node_modules "$nodeModulesPath"
+    fi
+
+    runHook postInstall
+
+    echo "Finished npmInstallHook"
+}
+
+if [ -z "${dontNpmInstall-}" ] && [ -z "${installPhase-}" ]; then
+    installPhase=npmInstallHook
+fi
diff --git a/pkgs/build-support/node/hooks/yarn-config-hook.sh b/pkgs/build-support/node/hooks/yarn-config-hook.sh
new file mode 100644
index 000000000000..918a00f30134
--- /dev/null
+++ b/pkgs/build-support/node/hooks/yarn-config-hook.sh
@@ -0,0 +1,84 @@
+# shellcheck shell=bash
+
+yarnConfigHook() {
+    echo "Executing yarnConfigHook"
+
+    echo "Configuring yarn"
+
+    export HOME="$TMPDIR"
+    export npm_config_nodedir="@nodeSrc@"
+
+    if [ -z "${yarnDeps-}" ]; then
+        echo
+        echo "ERROR: no dependencies were specified"
+        echo 'Hint: set `yarnDeps` if using these hooks individually. If this is happening with `buildYarnPackage`, please open an issue.'
+        echo
+
+        exit 1
+    fi
+
+    local -r cacheLockfile="$yarnDeps/yarn.lock"
+    local -r srcLockfile="$PWD/yarn.lock"
+
+    echo "Validating consistency between $srcLockfile and $cacheLockfile"
+
+    if ! @diff@ "$srcLockfile" "$cacheLockfile"; then
+      # If the diff failed, first double-check that the file exists, so we can
+      # give a friendlier error msg.
+      if ! [ -e "$srcLockfile" ]; then
+        echo
+        echo "ERROR: Missing yarn.lock from src. Expected to find it at: $srcLockfile"
+        echo "Hint: You can copy a vendored yarn.lock file via postPatch."
+        echo
+
+        exit 1
+      fi
+
+      if ! [ -e "$cacheLockfile" ]; then
+        echo
+        echo "ERROR: Missing lockfile from cache. Expected to find it at: $cacheLockfile"
+        echo
+
+        exit 1
+      fi
+
+      echo
+      echo "ERROR: yarnDepsHash is out of date"
+      echo
+      echo "The yarn.lock in src is not the same as the in $yarnDeps."
+      echo
+      echo "To fix the issue:"
+      echo '1. Use `lib.fakeHash` as the npmDepsHash value'
+      echo "2. Build the derivation and wait for it to fail with a hash mismatch"
+      echo "3. Copy the 'got: sha256-' value back into the yarnDepsHash field"
+      echo
+
+      exit 1
+    fi
+
+    @fixupYarnLock@ "$srcLockfile"
+
+    @yarn@ config --offline set yarn-offline-mirror "$yarnDeps"
+
+    echo "Installing dependencies"
+
+    if ! @yarn@ install --offline --ignore-scripts $yarnInstallFlags "${yarnInstallFlagsArray[@]}"; then
+        echo
+        echo "ERROR: yarn failed to install dependencies"
+        echo
+
+        # TODO: what diags?
+
+        exit 1
+    fi
+
+    patchShebangs node_modules
+
+    npm rebuild "${npmRebuildFlags[@]}" "${npmFlags[@]}"
+
+    patchShebangs node_modules
+
+    echo "Finished yarnConfigHook"
+}
+
+postPatchHooks+=(yarnConfigHook)
diff --git a/pkgs/servers/home-automation/evcc/default.nix b/pkgs/servers/home-automation/evcc/default.nix
index 88c7c5a3def9..d8a9a2719fe4 100644
--- a/pkgs/servers/home-automation/evcc/default.nix
+++ b/pkgs/servers/home-automation/evcc/default.nix
@@ -8,7 +8,7 @@
 , enumer
 , mockgen
 , nodejs
-, npmHooks
+, nodeHooks
 , nix-update-script
 , nixosTests
 , stdenv
@@ -34,7 +34,7 @@ buildGoModule rec {
 
   nativeBuildInputs = [
     nodejs
-    npmHooks.npmConfigHook
+    nodeHooks.npmConfigHook
   ];
 
   overrideModAttrs = _: {
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 61a8fa4bc024..5d776edb4739 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9074,7 +9074,9 @@ with pkgs;
 
   buildNpmPackage = callPackage ../build-support/node/build-npm-package { };
 
-  npmHooks = callPackage ../build-support/node/build-npm-package/hooks { };
+  buildYarnPackage = callPackage ../build-support/node/build-yarn-package { };
+
+  nodeHooks = callPackage ../build-support/node/hooks { };
 
   inherit (callPackage ../build-support/node/fetch-npm-deps {
     inherit (darwin.apple_sdk.frameworks) Security;
