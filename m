From: "David Arnold" <david.arnold@iohk.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] nixos: implement `evalSystemConfiguration`
Date: Tue, 14 Mar 2023 03:48:50 +0000
Message-ID: <221109.patch.6549d8213f68@nixpkgs.nixlore.dev>
In-Reply-To: <221109@nixpkgs.nixlore.dev>
References: <221109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221109/commits/6549d8213f68248cf3be71246ba45ee794fffaa1
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/default.nix            | 11 +++++++
 nixos/lib/eval-config-system.nix | 56 ++++++++++++++++++++++++++++++++
 nixos/lib/eval-config.nix        |  2 +-
 3 files changed, 68 insertions(+), 1 deletion(-)
 create mode 100644 nixos/lib/eval-config-system.nix

diff --git a/nixos/lib/default.nix b/nixos/lib/default.nix
index 65d91342d4d1..95b931fb3384 100644
--- a/nixos/lib/default.nix
+++ b/nixos/lib/default.nix
@@ -21,6 +21,7 @@ let
   seqAttrsIf = cond: a: lib.mapAttrs (_: v: seqIf cond a v);
 
   eval-config-minimal = import ./eval-config-minimal.nix { inherit lib; };
+  eval-config-system = import ./eval-config-system.nix { inherit lib; };
 
   testing-lib = import ./testing/default.nix { inherit lib; };
 in
@@ -29,10 +30,20 @@ in
   using a binding like `nixosLib = import (nixpkgs + "/nixos/lib") { }`.
 */
 {
+
+  # experimental
+
   inherit (seqAttrsIf (!featureFlags?minimalModules) minimalModulesWarning eval-config-minimal)
     evalModules
     ;
 
+  # not experimental
+
+  inherit (eval-config-system)
+    evalSystemConfiguration
+    baseModules
+    ;
+
   inherit (testing-lib)
     evalTest
     runTest
diff --git a/nixos/lib/eval-config-system.nix b/nixos/lib/eval-config-system.nix
new file mode 100644
index 000000000000..9bc4a4347c4d
--- /dev/null
+++ b/nixos/lib/eval-config-system.nix
@@ -0,0 +1,56 @@
+# DO NOT IMPORT. Use nixpkgsFlake.lib.nixos, or import (nixpkgs + "/nixos/lib")
+{ lib }: # read -^
+
+let
+
+  # Base: Use the miminal module evaluation
+  evalModulesMinimal = (import ./default.nix {
+    inherit lib;
+    # Implicit use of feature is noted in implementation.
+    featureFlags.minimalModules = { };
+  }).evalModules;
+
+  baseModules = import ../modules/module-list.nix;
+
+  # See nixos/doc/manual/development/lib-modules-eval.section.md
+  # or https://nixos.org/manual/nixos/unstable/index.html#sec-modules-evaluation
+  # NOTE: We keep this interface simple, because almost everything can and should be done through `modules`!
+  evalSystemConfiguration = args@{ prefix ? [], modules ? [], specialArgs ? {} }: let
+
+    # Locate Modules: Ensure custom modules are located to guarantee a better user experience.
+    #                 Non-located modules are inline modules and ones imported from value instead
+    #                 of a file reference from which the importer could infer the location.
+    #                 For example when idiomatically consuming a public interface via
+    #                 `flake.nixosModules.my-module` instead of a private one via - say -
+    #                 `(flake + /modules/my-module.nix)`.
+    # Note: `setDefaultModuleLocation` only sets a location, if not set. So if you want to configure
+    #       this yourself, just ensure that all modules in the `modules` list already have one set.
+    modulesLocation = (builtins.unsafeGetAttrPos "modules" args).file or null;
+    locatedModules = if modulesLocation == null then modules
+      else map (lib.setDefaultModuleLocation modulesLocation) modules;
+
+    # `noUserModules` is a contract consumed by
+    # modules/system/activation/specialisation.nix
+    # TODO (during review): critically revise & discuss! (and then remove this line :-)
+    noUserModules = standardModules;
+
+    # Standard Modules: Gather standard modules that are always part of a standard
+    #                   configuration and place them into extra arguments so that
+    #                   a configuration can reproduce a variant of itself inside
+    #                   the module system.
+    standardModules = let
+      # Extra arguments that are useful for constructing a similar configuration.
+      modulesModule = {
+        config._module.args = { modules = locatedModules; inherit baseModules noUserModules; };
+      };
+    in evalModulesMinimal {
+      inherit prefix specialArgs;
+      modules = baseModules ++ [modulesModule];
+    };
+
+  in standardModules.extendModules { modules = locatedModules; };
+
+in
+{
+  inherit evalSystemConfiguration baseModules;
+}
diff --git a/nixos/lib/eval-config.nix b/nixos/lib/eval-config.nix
index 1e086271e523..a5aedb2c8058 100644
--- a/nixos/lib/eval-config.nix
+++ b/nixos/lib/eval-config.nix
@@ -19,7 +19,7 @@ evalConfigArgs@
 , # !!! what do we gain by making this configurable?
   #     we can add modules that are included in specialisations, regardless
   #     of inheritParentConfig.
-  baseModules ? import ../modules/module-list.nix
+  baseModules ? (import ./default.nix { inherit lib; }).baseModules
 , # !!! See comment about args in lib/modules.nix
   extraArgs ? {}
 , # !!! See comment about args in lib/modules.nix
