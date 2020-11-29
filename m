From: "Marc 'risson' Schmitt" <marc.schmitt@risson.space>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/23] nixos/pam: modules: move apparmor to its NixOS module
Date: Sun, 29 Nov 2020 05:06:10 +0000
Message-ID: <105319.patch.3bc53bd93591@nixpkgs.nixlore.dev>
In-Reply-To: <105319@nixpkgs.nixlore.dev>
References: <105319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105319/commits/3bc53bd93591713ddefca515f33fba48354e2655
X-GitHub-Login: rissson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marc 'risson' Schmitt <marc.schmitt@risson.space>
---
 nixos/modules/security/apparmor.nix           | 75 ++++++++++++++-----
 .../security/pam/modules/app-armor.nix        | 41 ----------
 .../modules/security/pam/modules/default.nix  |  1 -
 3 files changed, 55 insertions(+), 62 deletions(-)
 delete mode 100644 nixos/modules/security/pam/modules/app-armor.nix

diff --git a/nixos/modules/security/apparmor.nix b/nixos/modules/security/apparmor.nix
index cfc65b347bc6..957cf9073e05 100644
--- a/nixos/modules/security/apparmor.nix
+++ b/nixos/modules/security/apparmor.nix
@@ -1,4 +1,4 @@
-{ config, lib, pkgs, ... }:
+{ config, lib, pkgs, utils, ... }:
 
 let
   inherit (lib) mkIf mkOption types concatMapStrings;
@@ -6,25 +6,60 @@ let
 in
 
 {
-   options = {
-     security.apparmor = {
-       enable = mkOption {
-         type = types.bool;
-         default = false;
-         description = "Enable the AppArmor Mandatory Access Control system.";
-       };
-       profiles = mkOption {
-         type = types.listOf types.path;
-         default = [];
-         description = "List of files containing AppArmor profiles.";
-       };
-       packages = mkOption {
-         type = types.listOf types.package;
-         default = [];
-         description = "List of packages to be added to apparmor's include path";
-       };
-     };
-   };
+  options = {
+    security.apparmor = {
+      enable = mkOption {
+        type = types.bool;
+        default = false;
+        description = "Enable the AppArmor Mandatory Access Control system.";
+      };
+      profiles = mkOption {
+        type = types.listOf types.path;
+        default = [];
+        description = "List of files containing AppArmor profiles.";
+      };
+      packages = mkOption {
+        type = types.listOf types.package;
+        default = [];
+        description = "List of packages to be added to apparmor's include path";
+      };
+    };
+
+    security.pam =
+      let
+        name = "apparmor";
+        pamCfg = config.security.pam;
+        modCfg = pamCfg.modules.${name};
+      in
+      utils.pam.mkPamModule {
+        inherit name;
+        mkSvcConfigCondition = svcCfg: svcCfg.modules.${name}.enable && cfg.enable;
+
+        mkModuleOptions = global: {
+          enable = mkOption {
+            default = if global then false else modCfg.enable;
+            type = types.bool;
+            description = ''
+              Enable support for attaching AppArmor profiles at the
+              user/group level, e.g., as part of a role based access
+              control scheme.
+            '';
+          };
+        };
+
+        mkSessionConfig = svcCfg: {
+          ${name} = {
+            control = "optional";
+            path = "${pkgs.apparmor-pam}/lib/security/pam_apparmor.so";
+            args = [
+              "order=user,group,default"
+              "debug"
+            ];
+            order = 15000;
+          };
+        };
+      };
+  };
 
    config = mkIf cfg.enable {
      environment.systemPackages = [ pkgs.apparmor-utils ];
diff --git a/nixos/modules/security/pam/modules/app-armor.nix b/nixos/modules/security/pam/modules/app-armor.nix
deleted file mode 100644
index 20bf7072246f..000000000000
--- a/nixos/modules/security/pam/modules/app-armor.nix
+++ /dev/null
@@ -1,41 +0,0 @@
-{ config, pkgs, lib, utils, ... }:
-
-with lib;
-
-let
-  name = "apparmor";
-  pamCfg = config.security.pam;
-  modCfg = pamCfg.modules.${name};
-
-  mkModuleOptions = global: {
-    enable = mkOption {
-      default = if global then false else modCfg.enable;
-      type = types.bool;
-      description = ''
-        Enable support for attaching AppArmor profiles at the
-        user/group level, e.g., as part of a role based access
-        control scheme.
-      '';
-    };
-  };
-
-  mkSessionConfig = svcCfg: {
-    ${name} = {
-      control = "optional";
-      path = "${pkgs.apparmor-pam}/lib/security/pam_apparmor.so";
-      args = [
-        "order=user,group,default"
-        "debug"
-      ];
-      order = 15000;
-    };
-  };
-in
-{
-  options = {
-    security.pam = utils.pam.mkPamModule {
-      inherit name mkModuleOptions mkSessionConfig;
-      mkSvcConfigCondition = svcCfg: svcCfg.modules.${name}.enable && config.security.apparmor.enable;
-    };
-  };
-}
diff --git a/nixos/modules/security/pam/modules/default.nix b/nixos/modules/security/pam/modules/default.nix
index 3311d8f00a2a..c38fc08dadb7 100644
--- a/nixos/modules/security/pam/modules/default.nix
+++ b/nixos/modules/security/pam/modules/default.nix
@@ -170,7 +170,6 @@ in
   };
 
   imports = [
-    ./app-armor.nix
     ./duo-security.nix
     ./ecryptfs.nix
     ./gnome-keyring.nix
