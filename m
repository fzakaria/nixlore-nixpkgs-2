From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/13] nixos: flakes.nix -> nix-flakes.nix
Date: Tue, 18 Jul 2023 14:14:23 +0000
Message-ID: <244167.patch.aba2f0dc782d@nixpkgs.nixlore.dev>
In-Reply-To: <244167@nixpkgs.nixlore.dev>
References: <244167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244167/commits/aba2f0dc782dd96ce2ec6041c937da94b46bf3e7
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess this is what people expect to find. Thanks Sandro.

(cherry picked from commit 12cb2b0b4034f0df7cd575a0a547b9f3f56dae63)
---
 nixos/modules/config/flakes.nix      | 95 ----------------------------
 nixos/modules/config/nix-channel.nix |  2 +-
 nixos/modules/config/nix-flakes.nix  | 95 ++++++++++++++++++++++++++++
 nixos/modules/config/nix.nix         |  2 +-
 nixos/modules/module-list.nix        |  2 +-
 5 files changed, 98 insertions(+), 98 deletions(-)
 delete mode 100644 nixos/modules/config/flakes.nix
 create mode 100644 nixos/modules/config/nix-flakes.nix

diff --git a/nixos/modules/config/flakes.nix b/nixos/modules/config/flakes.nix
deleted file mode 100644
index 242d8d3b82b7..000000000000
--- a/nixos/modules/config/flakes.nix
+++ /dev/null
@@ -1,95 +0,0 @@
-/*
-  Manages the flake registry.
-
-  See also
-   - ./nix.nix
-   - ./nix-channel.nix
- */
-{ config, lib, ... }:
-let
-  inherit (lib)
-    filterAttrs
-    literalExpression
-    mapAttrsToList
-    mkDefault
-    mkIf
-    mkOption
-    types
-    ;
-
-  cfg = config.nix;
-
-in
-{
-  options = {
-    nix = {
-      registry = mkOption {
-        type = types.attrsOf (types.submodule (
-          let
-            referenceAttrs = with types; attrsOf (oneOf [
-              str
-              int
-              bool
-              path
-              package
-            ]);
-          in
-          { config, name, ... }:
-          {
-            options = {
-              from = mkOption {
-                type = referenceAttrs;
-                example = { type = "indirect"; id = "nixpkgs"; };
-                description = lib.mdDoc "The flake reference to be rewritten.";
-              };
-              to = mkOption {
-                type = referenceAttrs;
-                example = { type = "github"; owner = "my-org"; repo = "my-nixpkgs"; };
-                description = lib.mdDoc "The flake reference {option}`from` is rewritten to.";
-              };
-              flake = mkOption {
-                type = types.nullOr types.attrs;
-                default = null;
-                example = literalExpression "nixpkgs";
-                description = lib.mdDoc ''
-                  The flake input {option}`from` is rewritten to.
-                '';
-              };
-              exact = mkOption {
-                type = types.bool;
-                default = true;
-                description = lib.mdDoc ''
-                  Whether the {option}`from` reference needs to match exactly. If set,
-                  a {option}`from` reference like `nixpkgs` does not
-                  match with a reference like `nixpkgs/nixos-20.03`.
-                '';
-              };
-            };
-            config = {
-              from = mkDefault { type = "indirect"; id = name; };
-              to = mkIf (config.flake != null) (mkDefault (
-                {
-                  type = "path";
-                  path = config.flake.outPath;
-                } // filterAttrs
-                  (n: _: n == "lastModified" || n == "rev" || n == "revCount" || n == "narHash")
-                  config.flake
-              ));
-            };
-          }
-        ));
-        default = { };
-        description = lib.mdDoc ''
-          A system-wide flake registry.
-        '';
-      };
-    };
-  };
-
-  config = mkIf cfg.enable {
-    environment.etc."nix/registry.json".text = builtins.toJSON {
-      version = 2;
-      flakes = mapAttrsToList (n: v: { inherit (v) from to exact; }) cfg.registry;
-    };
-  };
-}
diff --git a/nixos/modules/config/nix-channel.nix b/nixos/modules/config/nix-channel.nix
index fb724d3f98d4..5af90c6548b1 100644
--- a/nixos/modules/config/nix-channel.nix
+++ b/nixos/modules/config/nix-channel.nix
@@ -4,7 +4,7 @@
 
   See also
    - ./nix.nix
-   - ./flakes.nix
+   - ./nix-flakes.nix
  */
 { config, lib, ... }:
 let
diff --git a/nixos/modules/config/nix-flakes.nix b/nixos/modules/config/nix-flakes.nix
new file mode 100644
index 000000000000..242d8d3b82b7
--- /dev/null
+++ b/nixos/modules/config/nix-flakes.nix
@@ -0,0 +1,95 @@
+/*
+  Manages the flake registry.
+
+  See also
+   - ./nix.nix
+   - ./nix-channel.nix
+ */
+{ config, lib, ... }:
+let
+  inherit (lib)
+    filterAttrs
+    literalExpression
+    mapAttrsToList
+    mkDefault
+    mkIf
+    mkOption
+    types
+    ;
+
+  cfg = config.nix;
+
+in
+{
+  options = {
+    nix = {
+      registry = mkOption {
+        type = types.attrsOf (types.submodule (
+          let
+            referenceAttrs = with types; attrsOf (oneOf [
+              str
+              int
+              bool
+              path
+              package
+            ]);
+          in
+          { config, name, ... }:
+          {
+            options = {
+              from = mkOption {
+                type = referenceAttrs;
+                example = { type = "indirect"; id = "nixpkgs"; };
+                description = lib.mdDoc "The flake reference to be rewritten.";
+              };
+              to = mkOption {
+                type = referenceAttrs;
+                example = { type = "github"; owner = "my-org"; repo = "my-nixpkgs"; };
+                description = lib.mdDoc "The flake reference {option}`from` is rewritten to.";
+              };
+              flake = mkOption {
+                type = types.nullOr types.attrs;
+                default = null;
+                example = literalExpression "nixpkgs";
+                description = lib.mdDoc ''
+                  The flake input {option}`from` is rewritten to.
+                '';
+              };
+              exact = mkOption {
+                type = types.bool;
+                default = true;
+                description = lib.mdDoc ''
+                  Whether the {option}`from` reference needs to match exactly. If set,
+                  a {option}`from` reference like `nixpkgs` does not
+                  match with a reference like `nixpkgs/nixos-20.03`.
+                '';
+              };
+            };
+            config = {
+              from = mkDefault { type = "indirect"; id = name; };
+              to = mkIf (config.flake != null) (mkDefault (
+                {
+                  type = "path";
+                  path = config.flake.outPath;
+                } // filterAttrs
+                  (n: _: n == "lastModified" || n == "rev" || n == "revCount" || n == "narHash")
+                  config.flake
+              ));
+            };
+          }
+        ));
+        default = { };
+        description = lib.mdDoc ''
+          A system-wide flake registry.
+        '';
+      };
+    };
+  };
+
+  config = mkIf cfg.enable {
+    environment.etc."nix/registry.json".text = builtins.toJSON {
+      version = 2;
+      flakes = mapAttrsToList (n: v: { inherit (v) from to exact; }) cfg.registry;
+    };
+  };
+}
diff --git a/nixos/modules/config/nix.nix b/nixos/modules/config/nix.nix
index aa1a2c3c6a8e..cee4f54db0cb 100644
--- a/nixos/modules/config/nix.nix
+++ b/nixos/modules/config/nix.nix
@@ -3,7 +3,7 @@
 
   See also
    - ./nix-channel.nix
-   - ./flakes.nix
+   - ./nix-flakes.nix
    - ./nix-remote-build.nix
    - nixos/modules/services/system/nix-daemon.nix
  */
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index dd6dad72cbf1..a34558f870fa 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -2,7 +2,6 @@
   ./config/appstream.nix
   ./config/console.nix
   ./config/debug-info.nix
-  ./config/flakes.nix
   ./config/fonts/fontconfig.nix
   ./config/fonts/fontdir.nix
   ./config/fonts/fonts.nix
@@ -19,6 +18,7 @@
   ./config/networking.nix
   ./config/nix.nix
   ./config/nix-channel.nix
+  ./config/nix-flakes.nix
   ./config/nix-remote-build.nix
   ./config/no-x-libs.nix
   ./config/nsswitch.nix
