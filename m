From: "David Arnold" <david.arnold@iohk.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos: clean up the eval-config interface
Date: Sat, 11 Mar 2023 22:01:29 +0000
Message-ID: <220743.patch.f3a021120099@nixpkgs.nixlore.dev>
In-Reply-To: <220743@nixpkgs.nixlore.dev>
References: <220743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220743/commits/f3a021120099f2e4e6851bd196a8e7aec45c6461
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Problem: the NixOS eval-config has been undergoing a long-lasting
transformation from away from specifying function inputs towards
having all possible setting self-contained within the module system.
As a result, the interface of eval-config has confused a many nixos
users. "Should I set lib here? What's the impact if I do?" - "What
happens if I set pkgs here? I also can set it self-contained in the
module system. What's the difference?"

Solution: In order to dial back on this confusion, mark the excess
interfaces as clearly deprecated for another very long time.
This gives clarity to users how the module system is supposed to be
configured and in 5-10 years, we'll eventually be able to pay off
this techincal debt and remove the interface and more closely
align with lib.evalModules.
---
 flake.nix                        |  5 --
 nixos/lib/eval-config-legacy.nix | 39 ++++++++++++++++
 nixos/lib/eval-config.nix        | 79 ++++++++++++++------------------
 3 files changed, 74 insertions(+), 49 deletions(-)
 create mode 100644 nixos/lib/eval-config-legacy.nix

diff --git a/flake.nix b/flake.nix
index f9442d8ea2d2..27d69fd87983 100644
--- a/flake.nix
+++ b/flake.nix
@@ -26,11 +26,6 @@
                   ".${final.substring 0 8 (self.lastModifiedDate or self.lastModified or "19700101")}.${self.shortRev or "dirty"}";
                 system.nixos.revision = final.mkIf (self ? rev) self.rev;
               }];
-            } // lib.optionalAttrs (! args?system) {
-              # Allow system to be set modularly in nixpkgs.system.
-              # We set it to null, to remove the "legacy" entrypoint's
-              # non-hermetic default.
-              system = null;
             }
           );
       });
diff --git a/nixos/lib/eval-config-legacy.nix b/nixos/lib/eval-config-legacy.nix
new file mode 100644
index 000000000000..9aeb66caad68
--- /dev/null
+++ b/nixos/lib/eval-config-legacy.nix
@@ -0,0 +1,39 @@
+# This module encapsulates the legacy nixos eval entrypoint
+# in order to clean up the main entrypoint and make
+# a small step towards actual deprecation
+{ lib, evalConfigArgs }: let
+  _file = ./eval-config-legacy.nix;
+  key = _file;
+in {
+
+  legacyModules =
+    lib.optional (evalConfigArgs?extraArgs) {
+      config._module.args = evalConfigArgs.extraArgs;
+      inherit key _file;
+    }
+    ++ lib.optional (evalConfigArgs?check) {
+      config._module.check = lib.mkDefault evalConfigArgs.check;
+      inherit key _file;
+    };
+
+  legacyPkgsModules = let
+    # Explicit `nixpkgs.system` or `nixpkgs.localSystem` should override
+    # this.  Since the latter defaults to the former, the former should
+    # default to the argument. That way this new default could propagate all
+    # they way through, but has the last priority behind everything else.
+    mkDefaultSystem = lib.mkDefault;
+  in
+    lib.optional (evalConfigArgs?system) {
+      config.nixpkgs.system = mkDefaultSystem evalConfigArgs.system;
+      inherit key _file;
+    }
+    # legacy impure entrypoint shim
+    ++ lib.optional (!evalConfigArgs?system && builtins?currentSystem) {
+      config.nixpkgs.system = mkDefaultSystem builtins.currentSystem;
+      inherit key _file;
+    }
+    ++ lib.optional (evalConfigArgs?pkgs) {
+      _module.args.pkgs = lib.mkForce evalConfigArgs.pkgs;
+      inherit key _file;
+    };
+}
diff --git a/nixos/lib/eval-config.nix b/nixos/lib/eval-config.nix
index 1e086271e523..70939cd27baa 100644
--- a/nixos/lib/eval-config.nix
+++ b/nixos/lib/eval-config.nix
@@ -9,10 +9,20 @@
 # expressions are ever made modular at the top level) can just use
 # types.submodule instead of using eval-config.nix
 evalConfigArgs@
-{ # !!! system can be set modularly, would be nice to remove,
-  #     however, removing or changing this default is too much
-  #     of a breaking change. To set it modularly, pass `null`.
-  system ? builtins.currentSystem
+{
+  modules
+, modulesLocation ? (builtins.unsafeGetAttrPos "modules" evalConfigArgs).file or null
+, prefix ? []
+
+, # !!! See comment about args in lib/modules.nix
+  specialArgs ? {}
+
+  # --- deprecated arguments ----------
+  # them being set emits warnings below
+, # !!! See comment about args in lib/modules.nix
+  extraArgs ? null
+, # !!! See comment about check in lib/modules.nix
+  check ? null
 , # !!! is this argument needed any more? The pkgs argument can
   # be set modularly anyway.
   pkgs ? null
@@ -20,23 +30,21 @@ evalConfigArgs@
   #     we can add modules that are included in specialisations, regardless
   #     of inheritParentConfig.
   baseModules ? import ../modules/module-list.nix
-, # !!! See comment about args in lib/modules.nix
-  extraArgs ? {}
-, # !!! See comment about args in lib/modules.nix
-  specialArgs ? {}
-, modules
-, modulesLocation ? (builtins.unsafeGetAttrPos "modules" evalConfigArgs).file or null
-, # !!! See comment about check in lib/modules.nix
-  check ? true
-, prefix ? []
-, lib ? import ../../lib
 , extraModules ? let e = builtins.getEnv "NIXOS_EXTRA_MODULE_PATH";
                  in if e == "" then [] else [(import e)]
+, # !!! system can be set modularly, would be nice to remove,
+  #     however, removing or changing this default is too much
+  #     of a breaking change. To set it modularly, don't define it.
+  system ? null
+, # !!! the nixos lib eval shims already use the minmial necessary lib
+  #     for bootstrapping the module evaluation itself.
+  #     This evaluation bootstrapping should be endogenous
+  #     to the lib eval shim and not be changed under its feet via
+  #     intransparent lib overloading. For all the rest, i.e. pass
+  #     a custom lib to the module system, use _module.args.lib.
+  lib ? import ../../lib
+  # -----------------------------------
 }:
-
-let pkgs_ = pkgs;
-in
-
 let
   evalModulesMinimal = (import ./default.nix {
     inherit lib;
@@ -44,37 +52,20 @@ let
     featureFlags.minimalModules = { };
   }).evalModules;
 
-  pkgsModule = rec {
-    _file = ./eval-config.nix;
-    key = _file;
-    config = {
-      # Explicit `nixpkgs.system` or `nixpkgs.localSystem` should override
-      # this.  Since the latter defaults to the former, the former should
-      # default to the argument. That way this new default could propagate all
-      # they way through, but has the last priority behind everything else.
-      nixpkgs.system = lib.mkIf (system != null) (lib.mkDefault system);
-
-      _module.args.pkgs = lib.mkIf (pkgs_ != null) (lib.mkForce pkgs_);
-    };
-  };
+  inherit (import ./eval-config-legacy.nix { inherit lib evalConfigArgs; })
+    legacyModules
+    legacyPkgsModules;
 
   withWarnings = x:
     lib.warnIf (evalConfigArgs?extraArgs) "The extraArgs argument to eval-config.nix is deprecated. Please set config._module.args instead."
     lib.warnIf (evalConfigArgs?check) "The check argument to eval-config.nix is deprecated. Please set config._module.check instead."
+    lib.warnIf (evalConfigArgs?pkgs) "The pkgs argument to eval-config.nix is deprecated. Please set config.pkgs instead."
+    lib.warnIf (evalConfigArgs?system) "The system argument to eval-config.nix is deprecated. Please set config.nixpkgs.system instead."
+    lib.warnIf (evalConfigArgs?baseModules) "The baseModules argument to eval-config.nix is deprecated."
+    lib.warnIf (evalConfigArgs?extraModules) "The extraModules argument to eval-config.nix is deprecated."
+    lib.warnIf (evalConfigArgs?lib) "The lib argument to eval-config.nix is deprecated. Please set config._module.args.lib instead."
     x;
 
-  legacyModules =
-    lib.optional (evalConfigArgs?extraArgs) {
-      config = {
-        _module.args = extraArgs;
-      };
-    }
-    ++ lib.optional (evalConfigArgs?check) {
-      config = {
-        _module.check = lib.mkDefault check;
-      };
-    };
-
   allUserModules =
     let
       # Add the invoking file (or specified modulesLocation) as error message location
@@ -89,7 +80,7 @@ let
 
   noUserModules = evalModulesMinimal ({
     inherit prefix specialArgs;
-    modules = baseModules ++ extraModules ++ [ pkgsModule modulesModule ];
+    modules = baseModules ++ extraModules ++ legacyPkgsModules ++ [ modulesModule ];
   });
 
   # Extra arguments that are useful for constructing a similar configuration.
