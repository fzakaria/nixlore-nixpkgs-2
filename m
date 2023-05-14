From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] nixos/doc: Add Optional Modules
Date: Sun, 14 May 2023 22:11:25 +0000
Message-ID: <231940.patch.fa1a58df165b@nixpkgs.nixlore.dev>
In-Reply-To: <231940@nixpkgs.nixlore.dev>
References: <231940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231940/commits/fa1a58df165b0430281a9f714c220afee62045e9
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 flake.nix                                  | 22 ++-------
 nixos/doc/manual/default.nix               | 54 ++++++++++++++++++----
 nixos/doc/manual/manual.md                 |  4 ++
 nixos/doc/manual/nixos-optional-modules.md | 53 +++++++++++++++++++++
 4 files changed, 105 insertions(+), 28 deletions(-)
 create mode 100644 nixos/doc/manual/nixos-optional-modules.md

diff --git a/flake.nix b/flake.nix
index 961293b79fee..024ee450a802 100644
--- a/flake.nix
+++ b/flake.nix
@@ -72,26 +72,12 @@
       nixosModules = {
         notDetected = ./nixos/modules/installer/scan/not-detected.nix;
 
-        /*
-          Make the `nixpkgs.*` configuration read-only. Guarantees that `pkgs`
-          is the way you initialize it.
-
-          Example:
-
-              {
-                imports = [ nixpkgs.nixosModules.readOnlyPkgs ];
-                nixpkgs.pkgs = nixpkgs.legacyPackages.x86_64-linux;
-              }
-        */
+        # See nixos/doc/manual/nixos-optional-modules.md
+        # TODO: online manual link
         readOnlyPkgs = ./nixos/modules/misc/nixpkgs/read-only.nix;
 
-        /*
-          Replaces the module for `nixpkgs.*` by a simpler module that can
-          reuse `legacyPackages`, but does not have any backwards compatibility,
-          so no `nixpkgs.*System`, etc.
-
-          Ignored when `readOnlyPkgs` is imported.
-         */
+        # See nixos/doc/manual/nixos-optional-modules.md
+        # TODO: online manual link
         noLegacyPkgs = {
           imports = [ ./nixos/modules/misc/nixpkgs/no-legacy.nix ];
           nixpkgs._memoize = pkgsMemoizer;
diff --git a/nixos/doc/manual/default.nix b/nixos/doc/manual/default.nix
index 40af4c1fa0b0..3cb8029031a5 100644
--- a/nixos/doc/manual/default.nix
+++ b/nixos/doc/manual/default.nix
@@ -37,16 +37,7 @@ let
 
   nixos-lib = import ../../lib { };
 
-  testOptionsDoc = let
-      eval = nixos-lib.evalTest {
-        # Avoid evaluating a NixOS config prototype.
-        config.node.type = lib.types.deferredModule;
-        options._module.args = lib.mkOption { internal = true; };
-      };
-    in buildPackages.nixosOptionsDoc {
-      inherit (eval) options;
-      inherit revision;
-      transformOptions = opt: opt // {
+  cleanupLocations = opt: opt // {
         # Clean up declaration sites to not refer to the NixOS source tree.
         declarations =
           map
@@ -58,11 +49,46 @@ let
               else decl)
             opt.declarations;
       };
+
+  testOptionsDoc = let
+      eval = nixos-lib.evalTest {
+        # Avoid evaluating a NixOS config prototype.
+        config.node.type = lib.types.deferredModule;
+        options._module.args = lib.mkOption { internal = true; };
+      };
+    in buildPackages.nixosOptionsDoc {
+      inherit (eval) options;
+      inherit revision;
+      transformOptions = cleanupLocations;
       documentType = "none";
       variablelistId = "test-options-list";
       optionIdPrefix = "test-opt-";
     };
 
+  optionalDocs = lib.mapAttrs (name: module:
+    let
+      # This is quite simple for now, but may need stubs for more complex modules.
+      eval = nixos-lib.evalModules {
+        modules = [
+          module
+          { options._module.args = lib.mkOption { internal = true; }; }
+        ];
+      };
+    in
+      buildPackages.nixosOptionsDoc {
+        inherit (eval) options;
+        inherit revision;
+        transformOptions = cleanupLocations;
+        # These are for direct to docbook generation, which we don't use here.
+        documentType = throw "documentType not set";
+        variablelistId = throw "variablelistId not set";
+        optionIdPrefix = throw "optionIdPrefix not set";
+      }
+  ) {
+    readOnlyPkgs = ../../modules/misc/nixpkgs/read-only.nix;
+    noLegacyPkgs = ../../modules/misc/nixpkgs/no-legacy.nix;
+  };
+
   prepareManualFromMD = ''
     cp -r --no-preserve=all $inputs/* .
 
@@ -76,6 +102,14 @@ let
       --replace \
         '@NIXOS_OPTIONS_JSON@' \
         ${optionsDoc.optionsJSON}/share/doc/nixos/options.json
+    substituteInPlace ./nixos-optional-modules.md \
+      --replace \
+        '@OPTIONS_JSON_noLegacyPkgs@' \
+        ${optionalDocs.noLegacyPkgs.optionsJSON}/share/doc/nixos/options.json \
+      --replace \
+        '@OPTIONS_JSON_readOnlyPkgs@' \
+        ${optionalDocs.readOnlyPkgs.optionsJSON}/share/doc/nixos/options.json \
+        ;
     substituteInPlace ./development/writing-nixos-tests.section.md \
       --replace \
         '@NIXOS_TEST_OPTIONS_JSON@' \
diff --git a/nixos/doc/manual/manual.md b/nixos/doc/manual/manual.md
index 8cb766eeccf6..cd9c23ffdd58 100644
--- a/nixos/doc/manual/manual.md
+++ b/nixos/doc/manual/manual.md
@@ -51,6 +51,10 @@ contributing-to-this-manual.chapter.md
 nixos-options.md
 ```
 
+```{=include=} appendix html:into-file=//optional-modules.html
+nixos-optional-modules.md
+```
+
 ```{=include=} appendix html:into-file=//release-notes.html
 release-notes/release-notes.md
 ```
diff --git a/nixos/doc/manual/nixos-optional-modules.md b/nixos/doc/manual/nixos-optional-modules.md
new file mode 100644
index 000000000000..c00a0033c569
--- /dev/null
+++ b/nixos/doc/manual/nixos-optional-modules.md
@@ -0,0 +1,53 @@
+# Optional Modules {#ch-optional-modules}
+
+## `noLegacyPkgs` {#sec-noLegacyPkgs}
+
+This module reimplements `nixpkgs.*` without legacy options such as `nixpkgs.localSystem`.
+
+When imported from the flake (experimental), this module will reuse `legacyPackages` when only `hostPlatform` is specified.
+
+This module is ignored when [`readOnlyPkgs`](#sec-readOnlyPkgs) is imported.
+
+Example use with a flake (experimental):
+
+```nix
+inputs.nixpkgs.lib.nixosSystem {
+  modules = [
+    inputs.nixpkgs.nixosModules.noLegacyPkgs
+    ./configuration.nix
+  ];
+}
+```
+
+```{=include=} options
+id-prefix: module-noLegacyPkgs-opt-
+list-id: module-noLegacyPkgs-options
+source: @OPTIONS_JSON_noLegacyPkgs@
+```
+
+## `readOnlyPkgs` {#sec-readOnlyPkgs}
+
+This module ensures that the `pkgs` module argument is as specified, manually.
+
+The usual `nixpkgs.*` options are replaced by read-only options for compatibility. These are not listed here. NixOS modules should
+get their information from the `pkgs` module argument and ignore `nixpkgs.*`.
+
+Example use with a flake (experimental):
+
+```nix
+inputs.nixpkgs.lib.nixosSystem {
+  modules = [
+    inputs.nixpkgs.nixosModules.readOnlyPkgs
+    ./configuration.nix
+    {
+      nixpkgs.pkgs = inputs.nixpkgs.legacyPackages.x86_64-linux;
+    }
+  ];
+}
+```
+
+```{=include=} options
+id-prefix: module-readOnlyPkgs-opt-
+list-id: module-readOnlyPkgs-options
+source: @OPTIONS_JSON_readOnlyPkgs@
+```
