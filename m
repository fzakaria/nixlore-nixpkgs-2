From: "Zhaofeng Li" <hello@zhaofeng.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fetchNodeModules: init
Date: Wed, 30 Jun 2021 07:52:52 +0000
Message-ID: <128749.patch.4e0c78ac6623@nixpkgs.nixlore.dev>
In-Reply-To: <128749@nixpkgs.nixlore.dev>
References: <128749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128749/commits/4e0c78ac66236796b2baa3bb024ad937a8ba9c32
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../javascript.section.md                     | 41 +++++++++
 .../fetchnodemodules/default.nix              | 91 +++++++++++++++++++
 pkgs/development/node-packages/default.nix    |  2 +
 3 files changed, 134 insertions(+)
 create mode 100644 pkgs/build-support/fetchnodemodules/default.nix

diff --git a/doc/languages-frameworks/javascript.section.md b/doc/languages-frameworks/javascript.section.md
index bf5742d6855e..1d3716be4f5e 100644
--- a/doc/languages-frameworks/javascript.section.md
+++ b/doc/languages-frameworks/javascript.section.md
@@ -137,6 +137,47 @@ For more information about the generation process, consult the
 [README.md](https://github.com/svanderburg/node2nix) file of the `node2nix`
 tool.
 
+## Vendoring of dependencies {#nodejs-vendoring-of-dependencies}
+
+For projects that include a NPM lock file (`package-lock.json`), it's
+also possible to fetch a reproducible set of dependencies from NPM using
+the `fetchNodeModules` fetcher. `fetchNodeModules` can be used as follows:
+
+```nix
+nodeModules = nodePackages.fetchNodeModules {
+  inherit src;
+  hash = "sha256-TMsC8eEQ4whZtSoiVyjcEg72j9VEms82QeJrgl6zCsA=";
+}
+```
+
+The `src` attribute is required, as well as a hash specified through
+one of the `sha256` or `hash` attributes. The following optional
+attributes can also be used:
+
+* `name`: the name that is used for the dependencies tarball/directory.
+  If `name` is not specified, then one will be created from the name of
+  `src`.
+* `sourceRoot`: when `package.json` and `package-lock.json` are in a
+  subdirectory, `sourceRoot` specifies the relative path to these
+  files.
+* `makeTarball`: whether to create a tarball or a directory as the
+  output. By default, a tarball is created.
+* `runScripts`: whether to run NPM scripts bundled with the packages.
+  By default, scripts are not run as they may lead to non-deterministic
+  output.
+* `production`: whether to only install runtime dependencies or not.
+  By default, this is `true` so that dev dependencies will not be
+  installed.
+* `exposeBin`: whether to expose executables in `$out/bin`. This can
+  only be used when `makeTarball` is set to `false`.
+* `npmFlags`: additional flags to be passed to the `npm` command.
+
+Depending on whether `makeTarball` is set, the output of `fetchNodeModules`
+is either a tarball containing the `node_modules` directory, or a directory
+with the modules located in `lib/node_modules`. If the dependencies provide
+executable commands, a `bin` directory will also be created containing the
+executables.
+
 ## Tool specific instructions {#javascript-tool-specific}
 
 ### node2nix {#javascript-node2nix}
diff --git a/pkgs/build-support/fetchnodemodules/default.nix b/pkgs/build-support/fetchnodemodules/default.nix
new file mode 100644
index 000000000000..afdbeeb8eb8b
--- /dev/null
+++ b/pkgs/build-support/fetchnodemodules/default.nix
@@ -0,0 +1,91 @@
+{ lib, stdenvNoCC, makeWrapper, nodejs }:
+
+{ src
+, hash ? ""
+, sha256 ? ""
+, name ? null
+, production ? true
+, runScripts ? false
+, makeTarball ? true
+, preferLocalBuild ? true
+, npmFlags ? ""
+, ...
+} @ args:
+
+let
+  suffix = if makeTarball then ".tar.gz" else "";
+  prodSuffix = if production then "-production" else "-dev";
+  name_ = if name == null then "${src.name}-node_modules${prodSuffix}${suffix}" else name;
+  nodejs_ = if args ? nodejs then args.nodejs else nodejs;
+
+  hash_ =
+    if hash != "" then { outputHashAlgo = null; outputHash = hash; }
+    else if sha256 != "" then { outputHashAlgo = "sha256"; outputHash = sha256; }
+    else throw "fetchNodeModules requires a hash for ${name_}";
+
+  customArgs = [ "name" "hash" "sha256" ];
+in stdenvNoCC.mkDerivation ({
+  inherit src production runScripts makeTarball preferLocalBuild;
+
+  name = name_;
+  nativeBuildInputs = [ nodejs_ makeWrapper ];
+
+  phases = "unpackPhase patchPhase buildPhase installPhase";
+
+  buildPhase = ''
+    if [[ ! -f package.json ]]; then
+        echo
+        echo "ERROR: The package.json file doesn't exist"
+        echo
+        exit 1
+    fi
+    if [[ ! -f package-lock.json ]]; then
+        echo
+        echo "ERROR: The package-lock.json file doesn't exist"
+        echo
+        echo "package-lock.json is required to make sure the node_modules"
+        echo "set we download never changes."
+        exit 1
+    fi
+
+    export SOURCE_DATE_EPOCH=1
+    export npm_config_cache=/tmp
+    NPM_FLAGS="--no-update-notifier $npmFlags"
+
+    # Scripts may result in non-deterministic behavior.
+    # Some packages (e.g., Puppeteer) use postinstall scripts to download extra data.
+    if [[ -z $runScripts ]]; then
+        NPM_FLAGS+=" --ignore-scripts"
+    fi
+
+    # Whether to install dev dependencies
+    if [[ -n $production ]]; then
+        NPM_FLAGS+=" --production"
+    fi
+
+    echo "Running npm ci $NPM_FLAGS"
+    npm ci $NPM_FLAGS
+
+    echo "Injecting package manifest into output"
+    cp package.json node_modules/
+    cp package-lock.json node_modules/
+  '';
+
+  installPhase = ''
+    if [[ -n $makeTarball ]]; then
+        # Produce a deterministic tarball
+        tar -czf $out --owner=0 --group=0 --numeric-owner --format=gnu \
+            --mtime="@$SOURCE_DATE_EPOCH" --sort=name \
+            node_modules
+    else
+        # Copy all modules into a directory
+        mkdir -p $out/lib
+        cp -r node_modules $out/lib
+    fi
+  '';
+
+  outputHashMode = if makeTarball then "flat" else "recursive";
+  inherit (hash_) outputHashAlgo outputHash;
+
+  impureEnvVars = lib.fetchers.proxyImpureEnvVars;
+} // (builtins.removeAttrs args customArgs))
diff --git a/pkgs/development/node-packages/default.nix b/pkgs/development/node-packages/default.nix
index 8ad9f2e54a2e..9a7a47730c1a 100644
--- a/pkgs/development/node-packages/default.nix
+++ b/pkgs/development/node-packages/default.nix
@@ -8,6 +8,8 @@ let
     inherit (stdenv.hostPlatform) system;
   };
   self = super // {
+    fetchNodeModules = pkgs.callPackage ../../build-support/fetchnodemodules { };
+
     "@angular/cli" = super."@angular/cli".override {
       prePatch = ''
         export NG_CLI_ANALYTICS=false
