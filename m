From: "LiGoldragon" <LiGoldragon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] (movedToFile (flake.nix outputs.flakeModule))
Date: Mon, 20 Mar 2023 09:01:43 +0000
Message-ID: <222155.patch.4dc2aea21797@nixpkgs.nixlore.dev>
In-Reply-To: <222155@nixpkgs.nixlore.dev>
References: <222155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222155/commits/4dc2aea217972b6ac1bc4770eda4e8c345d0dc99
X-GitHub-Login: LiGoldragon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 flake.nix       | 58 +------------------------------------------------
 flakeModule.nix | 58 +++++++++++++++++++++++++++++++++++++++++++++++++
 2 files changed, 59 insertions(+), 57 deletions(-)
 create mode 100644 flakeModule.nix

diff --git a/flake.nix b/flake.nix
index cfb52b109210..e84ab1c06719 100644
--- a/flake.nix
+++ b/flake.nix
@@ -59,62 +59,6 @@
         notDetected = ./nixos/modules/installer/scan/not-detected.nix;
       };
 
-      flakeModule = { config, system, ... }:
-        let
-          inherit (lib) mkOption types;
-          nixpkgsOverlaySubmodule = lib.types.mkOptionType {
-            name = "nixpkgsOverlay";
-            description = "A nixpkgs overlay function";
-            descriptionClass = "noun";
-            # NOTE: This check is not exhaustive, as there is no way
-            # to check that the function takes two arguments, and
-            # returns an attrset.
-            check = lib.isFunction;
-            merge = _loc: defs:
-              let
-                logWarning =
-                  if builtins.length defs > 1
-                  then builtins.trace "WARNING[nixpkgs.flakeModule]: Multiple overlays are applied in arbitrary order." null
-                  else null;
-                overlays =
-                  map (x: x.value)
-                    (builtins.seq
-                      logWarning
-                      defs);
-              in
-              lib.composeManyExtensions overlays;
-          };
-          nixpkgsSubmodule = with types; submodule {
-            options = {
-              overlays = mkOption {
-                type = listOf nixpkgsOverlaySubmodule;
-                description = "Nixpkgs overlay";
-                default = self: super: { };
-                defaultText = lib.literalExpression "self: super: { }";
-              };
-            };
-          };
-
-        in
-        {
-          options = {
-            nixpkgs = lib.mkOption {
-              type = nixpkgsSubmodule;
-              description = ''
-                Configuration of nixpkgs
-              '';
-              default.overlays = [ ];
-            };
-          };
-
-          config = {
-            perSystem = { lib, ... }: {
-              config = {
-                _module.args.pkgs = import ./.
-                  { inherit system; inherit (config.nixpkgs) overlays; };
-              };
-            };
-          };
-        };
+      flakeModule = import ./flakeModule.nix;
     };
 }
diff --git a/flakeModule.nix b/flakeModule.nix
new file mode 100644
index 000000000000..2fafb1260049
--- /dev/null
+++ b/flakeModule.nix
@@ -0,0 +1,58 @@
+{ lib, config, system, ... }:
+let
+  inherit (lib) mkOption types;
+  nixpkgsOverlaySubmodule = lib.types.mkOptionType {
+    name = "nixpkgsOverlay";
+    description = "A nixpkgs overlay function";
+    descriptionClass = "noun";
+    # NOTE: This check is not exhaustive, as there is no way
+    # to check that the function takes two arguments, and
+    # returns an attrset.
+    check = lib.isFunction;
+    merge = _loc: defs:
+      let
+        logWarning =
+          if builtins.length defs > 1
+          then builtins.trace "WARNING[nixpkgs.flakeModule]: Multiple overlays are applied in arbitrary order." null
+          else null;
+        overlays =
+          map (x: x.value)
+            (builtins.seq
+              logWarning
+              defs);
+      in
+      lib.composeManyExtensions overlays;
+  };
+  nixpkgsSubmodule = with types; submodule {
+    options = {
+      overlays = mkOption {
+        type = listOf nixpkgsOverlaySubmodule;
+        description = "Nixpkgs overlay";
+        default = self: super: { };
+        defaultText = lib.literalExpression "self: super: { }";
+      };
+      output = mkOption { };
+    };
+  };
+
+in
+{
+  options = {
+    nixpkgs = lib.mkOption {
+      type = nixpkgsSubmodule;
+      description = ''
+        Configuration of nixpkgs
+      '';
+      default.overlays = [ ];
+    };
+  };
+
+  config = {
+    perSystem = { lib, ... }: {
+      config = {
+        _module.args.pkgs = import ./.
+          { inherit system; inherit (config.nixpkgs) overlays; };
+      };
+    };
+  };
+}
