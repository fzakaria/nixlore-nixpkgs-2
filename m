From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/33] nixos/environment-variables.nix: Extract module
Date: Fri, 03 Dec 2021 16:06:56 +0000
Message-ID: <148456.patch.2f3e9f4dde8d@nixpkgs.nixlore.dev>
In-Reply-To: <148456@nixpkgs.nixlore.dev>
References: <148456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148456/commits/2f3e9f4dde8d95254e9e2cfe08857dcde8356384
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/config/environment-variables.nix  | 27 +++++++++++++++++++
 nixos/modules/config/shells-environment.nix   | 16 ++---------
 2 files changed, 29 insertions(+), 14 deletions(-)
 create mode 100644 nixos/modules/config/environment-variables.nix

diff --git a/nixos/modules/config/environment-variables.nix b/nixos/modules/config/environment-variables.nix
new file mode 100644
index 000000000000..a708dd7a0386
--- /dev/null
+++ b/nixos/modules/config/environment-variables.nix
@@ -0,0 +1,27 @@
+{ config, lib, ... }:
+let
+  inherit (lib)
+    mkOption
+    types
+    isList
+    mapAttrs
+    concatStringsSep
+    ;
+in
+{
+  options = {
+    environment.variables = mkOption {
+      default = { };
+      example = { EDITOR = "nvim"; VISUAL = "nvim"; };
+      description = ''
+        A set of environment variables used in the global environment.
+        These variables will be set on shell initialisation (e.g. in /etc/profile).
+        The value of each variable can be either a string or a list of
+        strings.  The latter is concatenated, interspersed with colon
+        characters.
+      '';
+      type = with types; attrsOf (either str (listOf str));
+      apply = mapAttrs (n: v: if isList v then concatStringsSep ":" v else v);
+    };
+  };
+}
diff --git a/nixos/modules/config/shells-environment.nix b/nixos/modules/config/shells-environment.nix
index 3687debeb925..8b18d9e40b2e 100644
--- a/nixos/modules/config/shells-environment.nix
+++ b/nixos/modules/config/shells-environment.nix
@@ -30,21 +30,9 @@ in
 
 {
 
-  options = {
+  imports = [ ./environment-variables.nix ];
 
-    environment.variables = mkOption {
-      default = {};
-      example = { EDITOR = "nvim"; VISUAL = "nvim"; };
-      description = ''
-        A set of environment variables used in the global environment.
-        These variables will be set on shell initialisation (e.g. in /etc/profile).
-        The value of each variable can be either a string or a list of
-        strings.  The latter is concatenated, interspersed with colon
-        characters.
-      '';
-      type = with types; attrsOf (either str (listOf str));
-      apply = mapAttrs (n: v: if isList v then concatStringsSep ":" v else v);
-    };
+  options = {
 
     environment.profiles = mkOption {
       default = [];
