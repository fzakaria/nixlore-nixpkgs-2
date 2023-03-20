From: "LiGoldragon" <LiGoldragon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] (appliedSuggestionsFrom roberth (renamed flakeMOdule.nix))
Date: Mon, 20 Mar 2023 09:01:49 +0000
Message-ID: <222155.patch.2613e69a8342@nixpkgs.nixlore.dev>
In-Reply-To: <222155@nixpkgs.nixlore.dev>
References: <222155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222155/commits/2613e69a8342346363a391ad5e4a3fedfb948d7d
X-GitHub-Login: LiGoldragon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 flake.nix                      |  2 +-
 flakeModule.nix                | 84 ----------------------------------
 pkgs/top-level/flakeModule.nix | 84 ++++++++++++++++++++++++++++++++++
 3 files changed, 85 insertions(+), 85 deletions(-)
 delete mode 100644 flakeModule.nix
 create mode 100644 pkgs/top-level/flakeModule.nix

diff --git a/flake.nix b/flake.nix
index 3051d3e4ebdb..cf22af70d91f 100644
--- a/flake.nix
+++ b/flake.nix
@@ -59,6 +59,6 @@
         notDetected = ./nixos/modules/installer/scan/not-detected.nix;
       };
 
-      flakeModules.default = ./flakeModule.nix;
+      flakeModules.default = ./pkgs/top-level/flakeModule.nix;
     };
 }
diff --git a/flakeModule.nix b/flakeModule.nix
deleted file mode 100644
index 1d2854bc83a2..000000000000
--- a/flakeModule.nix
+++ /dev/null
@@ -1,84 +0,0 @@
-{ lib, config, ... }:
-let
-  inherit (lib) mkOption types;
-
-  nixpkgsOverlayType = types.mkOptionType {
-    name = "nixpkgsOverlay";
-    description = "A nixpkgs overlay function";
-    descriptionClass = "noun";
-    check = lib.isFunction;
-    merge = _loc: defs:
-      let
-        logWarning =
-          # TODO: do not warn when lib.mkOrder/mkBefore/mkAfter are used unambiguously
-          if builtins.length defs > 1
-          then builtins.trace "WARNING[nixpkgs.flakeModule]: Multiple overlays are applied in arbitrary order." null
-          else null;
-        overlays =
-          map (x: x.value)
-            # TODO: lib.warnIf to replace the seq + if
-            (builtins.seq
-              logWarning
-              defs);
-      in
-      lib.composeManyExtensions overlays;
-  };
-
-  mkPkgsFromArgsType = types.mkOptionType {
-    name = "mkPkgsFromArgs";
-    description = "A function that returns `pkgs` from a set of arguments";
-    descriptionClass = "noun";
-    check = lib.isFunction;
-  };
-
-  pkgsType = types.mkOptionType {
-    name = "nixpkgs";
-    description = "An evaluation of Nixpkgs; the top level attribute set of packages";
-    check = builtins.isAttrs;
-  };
-
-  nixpkgsSubmodule = with types; submodule {
-    options = {
-      overlays = mkOption {
-        type = listOf nixpkgsOverlayType;
-        description = "Nixpkgs overlays";
-        default = [ ];
-      };
-
-      mkPkgsFromArgs = mkOption {
-        type = mkPkgsFromArgsType;
-        description = "Returns `pkgs` from `system";
-        internal = true;
-        default = args@{ system, overlays ? config.nixpkgs.overlays, ... }:
-          import ./. args;
-      };
-
-      allPkgsPerSystem = mkOption {
-        type = types.lazyAttrsOf types.unspecified;
-        description = "Attribute set of `pkgs` named by `system`";
-        internal = true;
-        default =
-          let
-            mkPkgsFromSystem = system: mkPkgsFromArgs { inherit system; };
-          in
-          lib.genAttrs lib.systems.flakeExposed config.nixpkgs.mkPkgsFromSystem;
-      };
-
-      # TODO: develop or eliminate
-      pkgs = mkOption {
-        internal = true;
-        type = pkgsType;
-      };
-    };
-  };
-
-in
-{
-  options = {
-    nixpkgs = lib.mkOption {
-      type = nixpkgsSubmodule;
-      description = "Configuration of nixpkgs";
-      default = { };
-    };
-  };
-}
diff --git a/pkgs/top-level/flakeModule.nix b/pkgs/top-level/flakeModule.nix
new file mode 100644
index 000000000000..1d2854bc83a2
--- /dev/null
+++ b/pkgs/top-level/flakeModule.nix
@@ -0,0 +1,84 @@
+{ lib, config, ... }:
+let
+  inherit (lib) mkOption types;
+
+  nixpkgsOverlayType = types.mkOptionType {
+    name = "nixpkgsOverlay";
+    description = "A nixpkgs overlay function";
+    descriptionClass = "noun";
+    check = lib.isFunction;
+    merge = _loc: defs:
+      let
+        logWarning =
+          # TODO: do not warn when lib.mkOrder/mkBefore/mkAfter are used unambiguously
+          if builtins.length defs > 1
+          then builtins.trace "WARNING[nixpkgs.flakeModule]: Multiple overlays are applied in arbitrary order." null
+          else null;
+        overlays =
+          map (x: x.value)
+            # TODO: lib.warnIf to replace the seq + if
+            (builtins.seq
+              logWarning
+              defs);
+      in
+      lib.composeManyExtensions overlays;
+  };
+
+  mkPkgsFromArgsType = types.mkOptionType {
+    name = "mkPkgsFromArgs";
+    description = "A function that returns `pkgs` from a set of arguments";
+    descriptionClass = "noun";
+    check = lib.isFunction;
+  };
+
+  pkgsType = types.mkOptionType {
+    name = "nixpkgs";
+    description = "An evaluation of Nixpkgs; the top level attribute set of packages";
+    check = builtins.isAttrs;
+  };
+
+  nixpkgsSubmodule = with types; submodule {
+    options = {
+      overlays = mkOption {
+        type = listOf nixpkgsOverlayType;
+        description = "Nixpkgs overlays";
+        default = [ ];
+      };
+
+      mkPkgsFromArgs = mkOption {
+        type = mkPkgsFromArgsType;
+        description = "Returns `pkgs` from `system";
+        internal = true;
+        default = args@{ system, overlays ? config.nixpkgs.overlays, ... }:
+          import ./. args;
+      };
+
+      allPkgsPerSystem = mkOption {
+        type = types.lazyAttrsOf types.unspecified;
+        description = "Attribute set of `pkgs` named by `system`";
+        internal = true;
+        default =
+          let
+            mkPkgsFromSystem = system: mkPkgsFromArgs { inherit system; };
+          in
+          lib.genAttrs lib.systems.flakeExposed config.nixpkgs.mkPkgsFromSystem;
+      };
+
+      # TODO: develop or eliminate
+      pkgs = mkOption {
+        internal = true;
+        type = pkgsType;
+      };
+    };
+  };
+
+in
+{
+  options = {
+    nixpkgs = lib.mkOption {
+      type = nixpkgsSubmodule;
+      description = "Configuration of nixpkgs";
+      default = { };
+    };
+  };
+}
