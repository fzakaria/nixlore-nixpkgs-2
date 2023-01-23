From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/18] top-level/pkg-config: Make tests easy to find
Date: Mon, 23 Jan 2023 17:17:29 +0000
Message-ID: <212282.patch.3be7ea8c891b@nixpkgs.nixlore.dev>
In-Reply-To: <212282@nixpkgs.nixlore.dev>
References: <212282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212282/commits/3be7ea8c891b3209e92e961fe689649fb0333bcc
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/test/default.nix                         | 17 +---
 pkgs/test/pkg-config-packages.nix             | 81 ------------------
 pkgs/top-level/all-packages.nix               |  2 +-
 pkgs/top-level/pkg-config-packages.nix        | 45 ----------
 .../pkg-config/defaultPkgConfigPackages.nix   | 45 ++++++++++
 .../test-defaultPkgConfigPackages.nix         | 83 +++++++++++++++++++
 pkgs/top-level/pkg-config/tests.nix           | 21 +++++
 7 files changed, 151 insertions(+), 143 deletions(-)
 delete mode 100644 pkgs/test/pkg-config-packages.nix
 delete mode 100644 pkgs/top-level/pkg-config-packages.nix
 create mode 100644 pkgs/top-level/pkg-config/defaultPkgConfigPackages.nix
 create mode 100644 pkgs/top-level/pkg-config/test-defaultPkgConfigPackages.nix
 create mode 100644 pkgs/top-level/pkg-config/tests.nix

diff --git a/pkgs/test/default.nix b/pkgs/test/default.nix
index 72b22f7f6865..39039c5950e4 100644
--- a/pkgs/test/default.nix
+++ b/pkgs/test/default.nix
@@ -51,22 +51,7 @@ with pkgs;
 
   php = recurseIntoAttrs (callPackages ./php {});
 
-  defaultPkgConfigPackages =
-    let
-      # defaultPkgConfigPackages test needs a Nixpkgs with allowUnsupportedPlatform
-      # in order to filter out the unsupported packages without throwing any errors
-      # tryEval would be too fragile, masking different problems as if they're
-      # unsupported platform problems.
-      allPkgs = import ../top-level {
-        system = pkgs.stdenv.hostPlatform.system;
-        localSystem = pkgs.stdenv.hostPlatform.system;
-        config = {
-          allowUnsupportedSystem = true;
-        };
-        overlays = [];
-      };
-    in
-    allPkgs.callPackage ./pkg-config-packages.nix { };
+  pkg-config = recurseIntoAttrs (callPackage ../top-level/pkg-config/tests.nix { });
 
   rustCustomSysroot = callPackage ./rust-sysroot {};
   buildRustCrate = callPackage ../build-support/rust/build-rust-crate/test { };
diff --git a/pkgs/test/pkg-config-packages.nix b/pkgs/test/pkg-config-packages.nix
deleted file mode 100644
index 8cb6cc57753f..000000000000
--- a/pkgs/test/pkg-config-packages.nix
+++ /dev/null
@@ -1,81 +0,0 @@
-{ lib, pkg-config, defaultPkgConfigPackages, runCommand }:
-let
-  inherit (lib.strings) escapeNixIdentifier;
-
-  allTests = lib.mapAttrs (k: v: if v == null then null else makePkgConfigTestMaybe k v) defaultPkgConfigPackages;
-
-  # nix-build rejects attribute names with periods
-  # This will build those regardless.
-  tests-combined = runCommand "pkg-config-checks" {
-    allTests = lib.attrValues allTests;
-  } ''
-    touch $out
-  '';
-
-  makePkgConfigTestMaybe = moduleName: pkg:
-    if ! lib.isDerivation pkg
-    then
-      throw "pkg-config module `${escapeNixIdentifier moduleName}` is not defined to be a derivation. Please check the attribute value for `${escapeNixIdentifier moduleName}` in `pkgs/top-level/pkg-config-packages.nix` in Nixpkgs."
-
-    else if ! pkg?meta.unsupported
-    then
-      throw "pkg-config module `${escapeNixIdentifier moduleName}` does not have a `meta.unsupported` attribute. This can't be right. Please check the attribute value for `${escapeNixIdentifier moduleName}` in `pkgs/top-level/pkg-config-packages.nix` in Nixpkgs."
-
-    else if pkg.meta.unsupported
-    then
-      # We return `null` instead of doing a `filterAttrs`, because with
-      # `filterAttrs` the evaluator would not be able to return the attribute
-      # set without first evaluating all of the attribute _values_. This would
-      # be rather expensive, and severly slow down the use case of getting a
-      # single test, which we want to do in `passthru.tests`, or interactively.
-      null
-
-    else if ! pkg?meta.broken
-    then
-      throw "pkg-config module `${escapeNixIdentifier moduleName}` does not have a `meta.broken` attribute. This can't be right. Please check the attribute value for `${escapeNixIdentifier moduleName}` in `pkgs/top-level/pkg-config.packages.nix` in Nixpkgs."
-
-    else if pkg.meta.broken
-    then null
-
-    else makePkgConfigTest moduleName pkg;
-
-  makePkgConfigTest = moduleName: pkg: runCommand "check-pkg-config-${moduleName}" {
-    nativeBuildInputs = [ pkg-config ];
-    buildInputs = [ pkg ];
-    inherit moduleName;
-    meta = {
-      description = "Test whether ${pkg.name} exposes pkg-config module ${moduleName}";
-    }
-    # Make sure licensing info etc is preserved, as this is a concern for e.g. cache.nixos.org,
-    # as hydra can't check this meta info in dependencies.
-    # The test itself is just Nixpkgs, with MIT license.
-    // builtins.intersectAttrs
-        {
-          available = throw "unused";
-          broken = throw "unused";
-          insecure = throw "unused";
-          license = throw "unused";
-          maintainers = throw "unused";
-          platforms = throw "unused";
-          unfree = throw "unused";
-          unsupported = throw "unused";
-        }
-        pkg.meta;
-  } ''
-    echo "checking pkg-config module $moduleName in $buildInputs"
-    set +e
-    version="$(pkg-config --modversion $moduleName)"
-    r=$?
-    set -e
-    if [[ $r = 0 ]]; then
-      echo "✅ pkg-config module $moduleName exists and has version $version"
-      echo "$version" > $out
-    else
-      echo "These modules were available in the input propagation closure:"
-      pkg-config --list-all
-      echo "❌ pkg-config module $moduleName was not found"
-      false
-    fi
-  '';
-in
-  allTests // { inherit tests-combined; }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cde388312abf..1638192c33df 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -112,7 +112,7 @@ with pkgs;
 
   tests = callPackages ../test {};
 
-  defaultPkgConfigPackages = import ./pkg-config-packages.nix pkgs;
+  defaultPkgConfigPackages = import ./pkg-config/defaultPkgConfigPackages.nix pkgs;
 
   ### Nixpkgs maintainer tools
 
diff --git a/pkgs/top-level/pkg-config-packages.nix b/pkgs/top-level/pkg-config-packages.nix
deleted file mode 100644
index b5cda4939156..000000000000
--- a/pkgs/top-level/pkg-config-packages.nix
+++ /dev/null
@@ -1,45 +0,0 @@
-/* A set of aliases to be used in generated expressions.
-
-   In case of ambiguity, this will pick a sensible default.
-
-   This was initially based on cabal2nix's mapping.
-
-   It'd be nice to generate this mapping, based on a set of derivations.
-   It can not be fully automated, so it should be a expression or tool
-   that makes suggestions about which pkg-config module names can be added.
- */
-pkgs:
-
-let
-  inherit (pkgs) lib;
-  inherit (lib)
-    all
-    flip
-    mapAttrs
-    mapAttrsToList
-    getAttrFromPath
-    importJSON
-    ;
-
-  data = importJSON ./pkg-config/pkg-config-data.json;
-  inherit (data) modules;
-
-  platform = pkgs.stdenv.hostPlatform;
-
-  isSupported = moduleData:
-    moduleData?supportedWhenPlatformAttrsEqual ->
-      all (x: x) (
-        mapAttrsToList
-          (k: v: platform?${k} && platform.${k} == v)
-          moduleData.supportedWhenPlatformAttrsEqual
-      );
-
-  modulePkgs = flip mapAttrs modules (_moduleName: moduleData:
-    if moduleData?attrPath && isSupported moduleData then
-      getAttrFromPath moduleData.attrPath pkgs
-    else
-      null
-  );
-
-in
-  modulePkgs
diff --git a/pkgs/top-level/pkg-config/defaultPkgConfigPackages.nix b/pkgs/top-level/pkg-config/defaultPkgConfigPackages.nix
new file mode 100644
index 000000000000..b3cf3cdca2fc
--- /dev/null
+++ b/pkgs/top-level/pkg-config/defaultPkgConfigPackages.nix
@@ -0,0 +1,45 @@
+/* A set of aliases to be used in generated expressions.
+
+   In case of ambiguity, this will pick a sensible default.
+
+   This was initially based on cabal2nix's mapping.
+
+   It'd be nice to generate this mapping, based on a set of derivations.
+   It can not be fully automated, so it should be a expression or tool
+   that makes suggestions about which pkg-config module names can be added.
+ */
+pkgs:
+
+let
+  inherit (pkgs) lib;
+  inherit (lib)
+    all
+    flip
+    mapAttrs
+    mapAttrsToList
+    getAttrFromPath
+    importJSON
+    ;
+
+  data = importJSON ./pkg-config-data.json;
+  inherit (data) modules;
+
+  platform = pkgs.stdenv.hostPlatform;
+
+  isSupported = moduleData:
+    moduleData?supportedWhenPlatformAttrsEqual ->
+      all (x: x) (
+        mapAttrsToList
+          (k: v: platform?${k} && platform.${k} == v)
+          moduleData.supportedWhenPlatformAttrsEqual
+      );
+
+  modulePkgs = flip mapAttrs modules (_moduleName: moduleData:
+    if moduleData?attrPath && isSupported moduleData then
+      getAttrFromPath moduleData.attrPath pkgs
+    else
+      null
+  );
+
+in
+  modulePkgs
diff --git a/pkgs/top-level/pkg-config/test-defaultPkgConfigPackages.nix b/pkgs/top-level/pkg-config/test-defaultPkgConfigPackages.nix
new file mode 100644
index 000000000000..e34e1435c3c5
--- /dev/null
+++ b/pkgs/top-level/pkg-config/test-defaultPkgConfigPackages.nix
@@ -0,0 +1,83 @@
+# cd nixpkgs
+# nix-build -A tests.pkg-config.defaultPkgConfigPackages
+{ lib, pkg-config, defaultPkgConfigPackages, runCommand }:
+let
+  inherit (lib.strings) escapeNixIdentifier;
+
+  allTests = lib.mapAttrs (k: v: if v == null then null else makePkgConfigTestMaybe k v) defaultPkgConfigPackages;
+
+  # nix-build rejects attribute names with periods
+  # This will build those regardless.
+  tests-combined = runCommand "pkg-config-checks" {
+    allTests = lib.attrValues allTests;
+  } ''
+    touch $out
+  '';
+
+  makePkgConfigTestMaybe = moduleName: pkg:
+    if ! lib.isDerivation pkg
+    then
+      throw "pkg-config module `${escapeNixIdentifier moduleName}` is not defined to be a derivation. Please check the attribute value for `${escapeNixIdentifier moduleName}` in `pkgs/top-level/pkg-config-packages.nix` in Nixpkgs."
+
+    else if ! pkg?meta.unsupported
+    then
+      throw "pkg-config module `${escapeNixIdentifier moduleName}` does not have a `meta.unsupported` attribute. This can't be right. Please check the attribute value for `${escapeNixIdentifier moduleName}` in `pkgs/top-level/pkg-config-packages.nix` in Nixpkgs."
+
+    else if pkg.meta.unsupported
+    then
+      # We return `null` instead of doing a `filterAttrs`, because with
+      # `filterAttrs` the evaluator would not be able to return the attribute
+      # set without first evaluating all of the attribute _values_. This would
+      # be rather expensive, and severly slow down the use case of getting a
+      # single test, which we want to do in `passthru.tests`, or interactively.
+      null
+
+    else if ! pkg?meta.broken
+    then
+      throw "pkg-config module `${escapeNixIdentifier moduleName}` does not have a `meta.broken` attribute. This can't be right. Please check the attribute value for `${escapeNixIdentifier moduleName}` in `pkgs/top-level/pkg-config.packages.nix` in Nixpkgs."
+
+    else if pkg.meta.broken
+    then null
+
+    else makePkgConfigTest moduleName pkg;
+
+  makePkgConfigTest = moduleName: pkg: runCommand "check-pkg-config-${moduleName}" {
+    nativeBuildInputs = [ pkg-config ];
+    buildInputs = [ pkg ];
+    inherit moduleName;
+    meta = {
+      description = "Test whether ${pkg.name} exposes pkg-config module ${moduleName}";
+    }
+    # Make sure licensing info etc is preserved, as this is a concern for e.g. cache.nixos.org,
+    # as hydra can't check this meta info in dependencies.
+    # The test itself is just Nixpkgs, with MIT license.
+    // builtins.intersectAttrs
+        {
+          available = throw "unused";
+          broken = throw "unused";
+          insecure = throw "unused";
+          license = throw "unused";
+          maintainers = throw "unused";
+          platforms = throw "unused";
+          unfree = throw "unused";
+          unsupported = throw "unused";
+        }
+        pkg.meta;
+  } ''
+    echo "checking pkg-config module $moduleName in $buildInputs"
+    set +e
+    version="$(pkg-config --modversion $moduleName)"
+    r=$?
+    set -e
+    if [[ $r = 0 ]]; then
+      echo "✅ pkg-config module $moduleName exists and has version $version"
+      echo "$version" > $out
+    else
+      echo "These modules were available in the input propagation closure:"
+      pkg-config --list-all
+      echo "❌ pkg-config module $moduleName was not found"
+      false
+    fi
+  '';
+in
+  allTests // { inherit tests-combined; }
diff --git a/pkgs/top-level/pkg-config/tests.nix b/pkgs/top-level/pkg-config/tests.nix
new file mode 100644
index 000000000000..bcc8e7b4ee3e
--- /dev/null
+++ b/pkgs/top-level/pkg-config/tests.nix
@@ -0,0 +1,21 @@
+# cd nixpkgs
+# nix-build -A tests.pkg-config
+{ lib, stdenv, ... }:
+
+let
+  # defaultPkgConfigPackages test needs a Nixpkgs with allowUnsupportedPlatform
+  # in order to filter out the unsupported packages without throwing any errors
+  # tryEval would be too fragile, masking different problems as if they're
+  # unsupported platform problems.
+  allPkgs = import ../default.nix {
+    system = stdenv.hostPlatform.system;
+    localSystem = stdenv.hostPlatform.system;
+    config = {
+      allowUnsupportedSystem = true;
+    };
+    overlays = [];
+  };
+in
+lib.recurseIntoAttrs {
+  defaultPkgConfigPackages = allPkgs.callPackage ./test-defaultPkgConfigPackages.nix { };
+}
