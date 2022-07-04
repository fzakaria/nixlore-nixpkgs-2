From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 53/57] nixos/testing: Improve option docs
Date: Mon, 04 Jul 2022 02:13:32 +0000
Message-ID: <180071.patch.b98334b04d1a@nixpkgs.nixlore.dev>
In-Reply-To: <180071@nixpkgs.nixlore.dev>
References: <180071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180071/commits/b98334b04d1a6c0c16b0dfe8551aedba0280b03e
X-GitHub-Login: andrew-hoff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/stdenv/meta.chapter.md                    |  2 +
 nixos/doc/manual/default.nix                  |  2 +
 .../writing-nixos-tests.section.md            | 14 +++---
 nixos/lib/testing/driver.nix                  | 31 +++++++++----
 nixos/lib/testing/interactive.nix             | 11 ++++-
 nixos/lib/testing/matrix.nix                  | 45 ++++++++++++++-----
 nixos/lib/testing/meta.nix                    | 18 +++++++-
 nixos/lib/testing/name.nix                    | 13 ++++--
 nixos/lib/testing/network.nix                 |  5 ++-
 nixos/lib/testing/nodes.nix                   | 33 +++++++++++---
 nixos/lib/testing/run.nix                     | 14 ++++--
 nixos/lib/testing/testScript.nix              | 10 ++++-
 12 files changed, 152 insertions(+), 46 deletions(-)

diff --git a/doc/stdenv/meta.chapter.md b/doc/stdenv/meta.chapter.md
index 475006b1259b..ead9f27bb83f 100644
--- a/doc/stdenv/meta.chapter.md
+++ b/doc/stdenv/meta.chapter.md
@@ -213,6 +213,8 @@ runCommand "my-package-test" {
 
 A timeout (in seconds) for building the derivation. If the derivation takes longer than this time to build, it can fail due to breaking the timeout. However, all computers do not have the same computing power, hence some builders may decide to apply a multiplicative factor to this value. When filling this value in, try to keep it approximately consistent with other values already present in `nixpkgs`.
 
+This setting may be lost when the package is used as a dependency instead of being presented directly an evaluation process that handles the `meta.timeout` attribute. Meta attributes are not stored in the derivation.
+
 ### `hydraPlatforms` {#var-meta-hydraPlatforms}
 
 The list of Nix platform types for which the Hydra instance at `hydra.nixos.org` will build the package. (Hydra is the Nix-based continuous build system.) It defaults to the value of `meta.platforms`. Thus, the only reason to set `meta.hydraPlatforms` is if you want `hydra.nixos.org` to build the package on a subset of `meta.platforms`, or not at all, e.g.
diff --git a/nixos/doc/manual/default.nix b/nixos/doc/manual/default.nix
index 1cd769b6a544..2475d84c8d03 100644
--- a/nixos/doc/manual/default.nix
+++ b/nixos/doc/manual/default.nix
@@ -12,6 +12,8 @@
 with pkgs;
 
 let
+  inherit (lib) hasPrefix removePrefix;
+
   lib = pkgs.lib;
 
   docbook_xsl_ns = pkgs.docbook-xsl-ns.override {
diff --git a/nixos/doc/manual/development/writing-nixos-tests.section.md b/nixos/doc/manual/development/writing-nixos-tests.section.md
index 8b9d810251af..0fdc7009cfae 100644
--- a/nixos/doc/manual/development/writing-nixos-tests.section.md
+++ b/nixos/doc/manual/development/writing-nixos-tests.section.md
@@ -22,12 +22,12 @@ A NixOS test is a Nix module that has the following structure:
 ```
 
 We refer to the whole test above as a test module, whereas the values
-in `nodes.<name>` are NixOS modules. (A NixOS configuration is a module.)
+in [`nodes.<name>`](#opt-nodes) are NixOS modules. (A NixOS configuration is a module.)
 
-The option `testScript` is a bit of Python code that executes the
+The option [`testScript`](#opt-testScript) is a bit of Python code that executes the
 test (described below). During the test, it will start one or more
 virtual machines, the configuration of which is described by
-the attribute `nodes`.
+the option [`nodes`](#opt-nodes).
 
 An example of a single-node test is
 [`login.nix`](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests/login.nix).
@@ -58,7 +58,7 @@ For the purpose of constructing a test matrix, [use the `matrix` options](#sec-n
   hostname = runTest { imports = [ ./hostname.nix ]; defaults.networking.firewall.enable = false; };
 ```
 
-You can run a test with attribute name `mytest` in `all-tests.nix` by invoking:
+You can run a test with attribute name `mytest` in `nixos/tests/all-tests.nix` by invoking:
 
 ```shell
 nix-build -A nixosTests.mytest
@@ -181,7 +181,7 @@ The following methods are available on machine objects:
     least one will be returned.
 
     ::: {.note}
-    This requires passing `enableOCR` to the test attribute set.
+    This requires [`enableOCR`](#opt-enableOCR) to be set to `true`.
     :::
 
 `get_screen_text`
@@ -190,7 +190,7 @@ The following methods are available on machine objects:
     machine\'s screen using optical character recognition.
 
     ::: {.note}
-    This requires passing `enableOCR` to the test attribute set.
+    This requires [`enableOCR`](#opt-enableOCR) to be set to `true`.
     :::
 
 `send_monitor_command`
@@ -301,7 +301,7 @@ The following methods are available on machine objects:
     `get_screen_text` and `get_screen_text_variants`).
 
     ::: {.note}
-    This requires passing `enableOCR` to the test attribute set.
+    This requires [`enableOCR`](#opt-enableOCR) to be set to `true`.
     :::
 
 `wait_for_console_text`
diff --git a/nixos/lib/testing/driver.nix b/nixos/lib/testing/driver.nix
index b041693686eb..ef6b4dc1d984 100644
--- a/nixos/lib/testing/driver.nix
+++ b/nixos/lib/testing/driver.nix
@@ -1,6 +1,6 @@
 { config, lib, hostPkgs, ... }:
 let
-  inherit (lib) mkOption types;
+  inherit (lib) mkOption types literalMD mdDoc;
 
   # Reifies and correctly wraps the python test driver for
   # the respective qemu version and with or without ocr support
@@ -106,13 +106,13 @@ in
   options = {
 
     driver = mkOption {
-      description = "Script that runs the test.";
+      description = mdDoc "Package containing a script that runs the test.";
       type = types.package;
-      defaultText = lib.literalDocBook "set by the test framework";
+      defaultText = literalMD "set by the test framework";
     };
 
     hostPkgs = mkOption {
-      description = "Nixpkgs attrset used outside the nodes.";
+      description = mdDoc "Nixpkgs attrset used outside the nodes.";
       type = types.raw;
       example = lib.literalExpression ''
         import nixpkgs { inherit system config overlays; }
@@ -120,34 +120,39 @@ in
     };
 
     qemu.package = mkOption {
-      description = "Which qemu package to use.";
+      description = mdDoc "Which qemu package to use for the virtualisation of [{option}`nodes`](#opt-nodes).";
       type = types.package;
       default = hostPkgs.qemu_test;
       defaultText = "hostPkgs.qemu_test";
     };
 
     enableOCR = mkOption {
-      description = ''
+      description = mdDoc ''
         Whether to enable Optical Character Recognition functionality for
-        testing graphical programs.
+        testing graphical programs. See [Machine objects](`ssec-machine-objects`).
       '';
       type = types.bool;
       default = false;
     };
 
     extraPythonPackages = mkOption {
-      description = ''
+      description = mdDoc ''
         Python packages to add to the test driver.
 
         The argument is a Python package set, similar to `pkgs.pythonPackages`.
       '';
+      example = lib.literalExpression ''
+        p: [ p.numpy ]
+      '';
       type = types.functionTo (types.listOf types.package);
       default = ps: [ ];
     };
 
     extraDriverArgs = mkOption {
-      description = ''
+      description = mdDoc ''
         Extra arguments to pass to the test driver.
+
+        The become part of [{option}`driver`](#opt-driver) via `wrapProgram`.
       '';
       type = types.listOf types.str;
       default = [];
@@ -156,11 +161,19 @@ in
     skipLint = mkOption {
       type = types.bool;
       default = false;
+      description = mdDoc ''
+        Do not run the linters. This may speed up your iteration cycle, but it is not something you should commit.
+      '';
     };
 
     skipTypeCheck = mkOption {
       type = types.bool;
       default = false;
+      description = mdDoc ''
+        Disable type checking. This must not be enabled for new NixOS tests.
+
+        This may speed up your iteration cycle, unless you're working on the [{option}`testScript`](#opt-testScript).
+      '';
     };
   };
 
diff --git a/nixos/lib/testing/interactive.nix b/nixos/lib/testing/interactive.nix
index fd4d481a3f82..43886fa72678 100644
--- a/nixos/lib/testing/interactive.nix
+++ b/nixos/lib/testing/interactive.nix
@@ -1,12 +1,19 @@
 { config, lib, moduleType, hostPkgs, ... }:
 let
-  inherit (lib) mkOption types;
+  inherit (lib) mkOption types mdDoc;
 in
 {
   options = {
     interactive = mkOption {
-      description = "All the same options, but configured for interactive use.";
+      description = mdDoc ''
+        Tests [can be run interactively](#sec-running-nixos-tests-interactively).
+
+        When they are, the configuration will include anything set in this submodule.
+
+        You can set any top-level test option here.
+      '';
       type = moduleType;
+      visible = "shallow";
     };
   };
 
diff --git a/nixos/lib/testing/matrix.nix b/nixos/lib/testing/matrix.nix
index 7ff2f99d4f51..97a2eb4ed761 100644
--- a/nixos/lib/testing/matrix.nix
+++ b/nixos/lib/testing/matrix.nix
@@ -1,6 +1,6 @@
 { config, lib, options, extendModules, moduleType, ... }:
 let
-  inherit (lib) mkOption optionalAttrs types;
+  inherit (lib) mkOption optionalAttrs types mdDoc;
 
   extendModule = module: extendModules { modules = [ module ]; };
 
@@ -9,7 +9,7 @@ let
   decisionModule = decision@{ name, ... }: {
     options = {
       after = mkOption {
-        description = ''
+        description = mdDoc ''
           > You've already made the choice, now you have to understand it.
 
           Some choices depend on other choices.
@@ -31,7 +31,7 @@ let
       enable = mkOption {
         type = types.bool;
         default = true;
-        description = ''
+        description = mdDoc ''
           > But if you already know, how can I make a choice?
 
           > Because you didn't come here to make the choice, you've already made it. You're here to try to understand why you made it.
@@ -55,6 +55,11 @@ let
       };
       choice = mkOption {
         type = types.lazyAttrsOf (types.submodule (choiceModule decision.name extendModules));
+        description = ''
+          A attribute set where each attribute name corresponds to a choice; a single outcome of the decision.
+
+          When you define `matrix.foo.choice.bar`, the (new) module argument `foo` will be set to `bar` in a reinstantiation of the test configuration that produces the final test.
+        '';
       };
     };
   };
@@ -62,7 +67,7 @@ let
   choiceModule = decisionName: extendModules: { name, ... }: {
     options = {
       module = mkOption {
-        description = ''
+        description = mdDoc ''
           The effects of making a choice. You can specify any test-level option here.
 
           NixOS-level options can be specified in the {option}`nodes.<name>` and {option}`defaults` sub-options.
@@ -70,6 +75,7 @@ let
         example = { defaults.services.foo.backend = "xyz"; };
         type = (extendModules { modules = [ (inMatrixModule decisionName name) ]; }).type;
         default = { };
+        visible = "shallow";
       };
     };
   };
@@ -88,7 +94,7 @@ in
   options = {
     matrix = mkOption {
       type = types.lazyAttrsOf (types.submodule decisionModule);
-      description = ''
+      description = mdDoc ''
         Wake up, Neo...
 
         Like every other test, it is born into a prison that it cannot smell or taste or touch. A prison for the mind... Unfortunately, no one can be told what the matrix option is. You have to see it for yourself. This is your last chance. After this, there is no turning back.
@@ -122,9 +128,10 @@ in
     matrixDecisionsMade = mkOption {
       type = types.attrsOf types.str;
       default = { };
+      internal = true;
     };
     result = mkOption {
-      description = ''
+      description = mdDoc ''
         _Normally computed by the test framework._
 
         The tests to be run in a single derivation, or nested attrsets
@@ -137,16 +144,31 @@ in
       internal = true;
     };
     extend = mkOption {
-      description = ''
-        A function that allows the test modules to be extended, while returning
-        the matrix result.
+      description = mdDoc ''
+        A function that allows the test modules to be extended.
+
+        This can be used for overriding a test, and even for undoing a choice
+        in a test matrix. For example, in package `tests` (such as `passthru.tests`),
+        you want to test exactly that package, and only that package. For example:
+
+        ```nix
+        passthru.tests.nixos = nixosTests.foo.extend {
+          matrix.version.enable = false;
+          _module.args.testPackage = ...;
+        };
+        ```
+
+        See also [a more complete description in the nixpkgs manual](https://nixos.org/manual/nixpkgs/stable/#ssec-nixos-tests-linking).
+
+        It is a bit like calling `extendModules` but returning a result of `runTest` somehow.
       '';
       readOnly = true;
       default = extend;
+      type = types.functionTo types.raw;
     };
 
     callTest = mkOption {
-      description = ''
+      description = mdDoc ''
         A function that select the right attribute(s) from the test config,
         for the purpose that the config was created.
       '';
@@ -157,7 +179,7 @@ in
       default = config: config.test;
     };
     exposeIntermediateAttrs = mkOption {
-      description = ''
+      description = mdDoc ''
         A function that adds attributes from `config` to the {option}`result`
         for the intermediate nodes of the test tree - ie the returned attrsets
         representing choices.
@@ -165,6 +187,7 @@ in
       type = types.functionTo (types.lazyAttrsOf types.raw);
       default = config: {};
       defaultText = lib.literalExpression "config: { }";
+      internal = true;
     };
   };
   config = {
diff --git a/nixos/lib/testing/meta.nix b/nixos/lib/testing/meta.nix
index 07ab27b11f8f..4d8b0e0f1c43 100644
--- a/nixos/lib/testing/meta.nix
+++ b/nixos/lib/testing/meta.nix
@@ -1,24 +1,38 @@
 { lib, ... }:
 let
-  inherit (lib) types mkOption;
+  inherit (lib) types mkOption mdDoc;
 in
 {
   options = {
     meta = lib.mkOption {
+      description = mdDoc ''
+        The [`meta`](https://nixos.org/manual/nixpkgs/stable/#chap-meta) attributes that will be set on the returned derivations.
+
+        Not all [`meta`](https://nixos.org/manual/nixpkgs/stable/#chap-meta) attributes are supported, but more can be added as desired.
+      '';
       apply = lib.filterAttrs (k: v: v != null);
       type = types.submodule {
         options = {
           maintainers = lib.mkOption {
             type = types.listOf types.raw;
             default = [];
+            description = mdDoc ''
+              The [list of maintainers](https://nixos.org/manual/nixpkgs/stable/#var-meta-maintainers) for this test.
+            '';
           };
           timeout = lib.mkOption {
             type = types.nullOr types.int;
-            default = null;
+            default = null; # NOTE: null values are filtered out by `meta`.
+            description = mdDoc ''
+              The [{option}`test`](#opt-test)'s [`meta.timeout`](https://nixos.org/manual/nixpkgs/stable/#var-meta-timeout) in seconds.
+            '';
           };
           broken = lib.mkOption {
             type = types.bool;
             default = false;
+            description = mdDoc ''
+              Sets the [`meta.broken`](https://nixos.org/manual/nixpkgs/stable/#var-meta-broken) attribute on the [{option}`test`](#opt-test) derivation.
+            '';
           };
         };
       };
diff --git a/nixos/lib/testing/name.nix b/nixos/lib/testing/name.nix
index f9fa488511c0..a54622e139bf 100644
--- a/nixos/lib/testing/name.nix
+++ b/nixos/lib/testing/name.nix
@@ -1,7 +1,14 @@
 { lib, ... }:
+let
+  inherit (lib) mkOption types mdDoc;
+in
 {
-  options.name = lib.mkOption {
-    description = "The name of the test.";
-    type = lib.types.str;
+  options.name = mkOption {
+    description = mdDoc ''
+      The name of the test.
+
+      This is used in the derivation names of the [{option}`driver`](#opt-driver) and [{option}`test`](#opt-test) runner.
+    '';
+    type = types.str;
   };
 }
diff --git a/nixos/lib/testing/network.nix b/nixos/lib/testing/network.nix
index 34f4d20b83b9..04ea9a2bc9f7 100644
--- a/nixos/lib/testing/network.nix
+++ b/nixos/lib/testing/network.nix
@@ -5,6 +5,7 @@ let
     attrNames concatMap concatMapStrings flip forEach head
     listToAttrs mkDefault mkOption nameValuePair optionalString
     range types zipListsWith zipLists
+    mdDoc
     ;
 
   nodeNumbers =
@@ -74,7 +75,7 @@ let
         default = name;
         # We need to force this in specilisations, otherwise it'd be
         # readOnly = true;
-        description = ''
+        description = mdDoc ''
           The `name` in `nodes.<name>`; stable across `specialisations`.
         '';
       };
@@ -83,7 +84,7 @@ let
         type = types.int;
         readOnly = true;
         default = nodeNumbers.${config.virtualisation.test.nodeName};
-        description = ''
+        description = mdDoc ''
           A unique number assigned for each node in `nodes`.
         '';
       };
diff --git a/nixos/lib/testing/nodes.nix b/nixos/lib/testing/nodes.nix
index 128a52549139..5b29268dfd92 100644
--- a/nixos/lib/testing/nodes.nix
+++ b/nixos/lib/testing/nodes.nix
@@ -1,7 +1,7 @@
 testModuleArgs@{ config, lib, hostPkgs, nodes, ... }:
 
 let
-  inherit (lib) mkOption mkForce optional types mapAttrs mkDefault;
+  inherit (lib) mkOption mkForce optional types mapAttrs mkDefault mdDoc;
 
   system = hostPkgs.stdenv.hostPlatform.system;
 
@@ -40,19 +40,29 @@ in
 
     nodes = mkOption {
       type = types.lazyAttrsOf config.node.type;
+      visible = "shallow";
+      description = mdDoc ''
+        An attribute set of NixOS configuration modules.
+
+        The configurations are augmented by the [`defaults`](#opt-defaults) option.
+
+        They are assigned network addresses according to the `nixos/lib/testing/network.nix` module.
+
+        A few special options are available, that aren't in a plain NixOS configuration. See [Configuring the nodes](#sec-nixos-test-nodes)
+      '';
     };
 
     defaults = mkOption {
-      description = ''
-        NixOS configuration that is applied to all {option}`nodes`.
+      description = mdDoc ''
+        NixOS configuration that is applied to all [{option}`nodes`](#opt-nodes).
       '';
       type = types.deferredModule;
       default = { };
     };
 
     extraBaseModules = mkOption {
-      description = ''
-        NixOS configuration that is applied to all {option}`nodes` and can not be undone with [`specialisation.<name>.inheritParentConfig`](https://search.nixos.org/options?show=specialisation.%3Cname%3E.inheritParentConfig&from=0&size=50&sort=relevance&type=packages&query=specialisation).
+      description = mdDoc ''
+        NixOS configuration that, like [{option}`defaults`](#opt-defaults), is applied to all [{option}`nodes`](#opt-nodes) and can not be undone with [`specialisation.<name>.inheritParentConfig`](https://search.nixos.org/options?show=specialisation.%3Cname%3E.inheritParentConfig&from=0&size=50&sort=relevance&type=packages&query=specialisation).
       '';
       type = types.deferredModule;
       default = { };
@@ -61,15 +71,28 @@ in
     node.specialArgs = mkOption {
       type = types.lazyAttrsOf types.raw;
       default = { };
+      description = mdDoc ''
+        An attribute set of arbitrary values that will be made available as module arguments during the resolution of module `imports`.
+
+        Note that it is not possible to override these from within the NixOS configurations. If you argument is not relevant to `imports`, consider setting {option}`defaults._module.args.<name>` instead.
+      '';
     };
 
     minimal = mkOption {
       type = types.bool;
       default = false;
+      description = mdDoc ''
+        Enable to configure all [{option}`nodes`](#opt-nodes) to run with a minimal kernel.
+      '';
     };
 
     nodesCompat = mkOption {
       internal = true;
+      description = mdDoc ''
+        Basically `_module.args.nodes`, but with backcompat and warnings added.
+
+        This will go away.
+      '';
     };
   };
 
diff --git a/nixos/lib/testing/run.nix b/nixos/lib/testing/run.nix
index a897f470f8b0..d28eba425b37 100644
--- a/nixos/lib/testing/run.nix
+++ b/nixos/lib/testing/run.nix
@@ -1,21 +1,29 @@
 { config, hostPkgs, lib, ... }:
 let
-  inherit (lib) types mkOption;
+  inherit (lib) types mkOption mdDoc;
 in
 {
   options = {
     passthru = mkOption {
       type = types.lazyAttrsOf types.raw;
-      description = ''
+      description = mdDoc ''
         Attributes to add to the returned derivations,
         but are not necessarily part of the build.
+
+        This is a bit like doing `drv // { myAttr = true; }` (which would be lost by `overrideAttrs`).
+        It does not change the actual derivation, but adds the attribute nonetheless, so that
+        consumers of what would be `drv` have more information.
       '';
     };
 
     test = mkOption {
       type = types.package;
-      description = ''
+      # TODO: can the interactive driver be configured to access the network?
+      description = mdDoc ''
         Derivation that runs the test as its "build" process.
+
+        This implies that NixOS tests run isolated from the network, making them
+        more dependable.
       '';
     };
   };
diff --git a/nixos/lib/testing/testScript.nix b/nixos/lib/testing/testScript.nix
index 08e87b626b3b..5d4181c5f5dd 100644
--- a/nixos/lib/testing/testScript.nix
+++ b/nixos/lib/testing/testScript.nix
@@ -1,12 +1,16 @@
 testModuleArgs@{ config, lib, hostPkgs, nodes, moduleType, ... }:
 let
-  inherit (lib) mkOption types;
+  inherit (lib) mkOption types mdDoc;
   inherit (types) either str functionTo;
 in
 {
   options = {
     testScript = mkOption {
       type = either str (functionTo str);
+      description = ''
+        A series of python declarations and statements that you write to perform
+        the test.
+      '';
     };
     testScriptString = mkOption {
       type = str;
@@ -21,9 +25,11 @@ in
     };
     withoutTestScriptReferences = mkOption {
       type = moduleType;
-      description = ''
+      description = mdDoc ''
         A parallel universe where the testScript is invalid and has no references.
       '';
+      internal = true;
+      visible = false;
     };
   };
   config = {
