From: "David Arnold" <david.arnold@iohk.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] fixup! 6549d8213f68248cf3be71246ba45ee794fffaa1
Date: Tue, 14 Mar 2023 03:48:56 +0000
Message-ID: <221109.patch.ded13d30e517@nixpkgs.nixlore.dev>
In-Reply-To: <221109@nixpkgs.nixlore.dev>
References: <221109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221109/commits/ded13d30e517773f5b108e2bf772daec9033a786
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/eval-config-system.nix | 35 ++++++++++++++++++++------------
 1 file changed, 22 insertions(+), 13 deletions(-)

diff --git a/nixos/lib/eval-config-system.nix b/nixos/lib/eval-config-system.nix
index 9bc4a4347c4d..4aab5dae3322 100644
--- a/nixos/lib/eval-config-system.nix
+++ b/nixos/lib/eval-config-system.nix
@@ -29,26 +29,35 @@ let
     locatedModules = if modulesLocation == null then modules
       else map (lib.setDefaultModuleLocation modulesLocation) modules;
 
-    # `noUserModules` is a contract consumed by
-    # modules/system/activation/specialisation.nix
-    # TODO (during review): critically revise & discuss! (and then remove this line :-)
-    noUserModules = standardModules;
-
-    # Standard Modules: Gather standard modules that are always part of a standard
-    #                   configuration and place them into extra arguments so that
-    #                   a configuration can reproduce a variant of itself inside
-    #                   the module system.
-    standardModules = let
-      # Extra arguments that are useful for constructing a similar configuration.
+    # Evaluate Base System Configuration:
+    #      1. Add modulesModule which implements _module.args contracts that
+    #         inform the module sets at the time of evaluation.
+    #      2. evaluate the resulting module set
+    noUserModules = let
       modulesModule = {
-        config._module.args = { modules = locatedModules; inherit baseModules noUserModules; };
+        config._module.args = {
+          # can be used to create a new variant of any given configuration
+          modules = locatedModules;
+          # noUserModules is a contract consumed by
+          # modules/system/activation/specialisation.nix
+          # a better name would be: baseSystemConfiguration
+          # as it represents an `evalSystemConfiguration` of
+          # `baseModules` + [`modulesModule`], but w/o `locatedModules`
+          inherit noUserModules;
+          # typically used for rendering the nixos documentation
+          # can also be used to create a new variant of any given
+          # configuration
+          inherit baseModules;
+        };
       };
     in evalModulesMinimal {
       inherit prefix specialArgs;
       modules = baseModules ++ [modulesModule];
     };
 
-  in standardModules.extendModules { modules = locatedModules; };
+  # Note: extendModules bears no cost, here, since evalModulesMinimal
+  #       not actually evaluate eagerly.
+  in noUserModules.extendModules { modules = locatedModules; };
 
 in
 {
