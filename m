From: "Marc 'risson' Schmitt" <marc.schmitt@risson.space>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/23] nixos/pam: modules: move gnome-keyring to its NixOS module
Date: Sun, 29 Nov 2020 05:06:12 +0000
Message-ID: <105319.patch.aaf38777ef0b@nixpkgs.nixlore.dev>
In-Reply-To: <105319@nixpkgs.nixlore.dev>
References: <105319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105319/commits/aaf38777ef0b473ce06f85da634898913f771cdc
X-GitHub-Login: rissson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marc 'risson' Schmitt <marc.schmitt@risson.space>
---
 .../modules/security/pam/modules/default.nix  |  1 -
 .../security/pam/modules/gnome-keyring.nix    | 56 -------------------
 .../desktops/gnome3/gnome-keyring.nix         | 52 ++++++++++++++++-
 3 files changed, 51 insertions(+), 58 deletions(-)
 delete mode 100644 nixos/modules/security/pam/modules/gnome-keyring.nix

diff --git a/nixos/modules/security/pam/modules/default.nix b/nixos/modules/security/pam/modules/default.nix
index 0a241136eff6..bc6ff397666e 100644
--- a/nixos/modules/security/pam/modules/default.nix
+++ b/nixos/modules/security/pam/modules/default.nix
@@ -171,7 +171,6 @@ in
 
   imports = [
     ./ecryptfs.nix
-    ./gnome-keyring.nix
     ./gnupg.nix
     ./google-authenticator.nix
     ./kwallet.nix
diff --git a/nixos/modules/security/pam/modules/gnome-keyring.nix b/nixos/modules/security/pam/modules/gnome-keyring.nix
deleted file mode 100644
index 11dde6f5ad8a..000000000000
--- a/nixos/modules/security/pam/modules/gnome-keyring.nix
+++ /dev/null
@@ -1,56 +0,0 @@
-{ config, pkgs, lib, utils, ... }:
-
-with lib;
-
-let
-  name = "gnome-keyring";
-  pamCfg = config.security.pam;
-  modCfg = pamCfg.modules.${name};
-
-  mkModuleOptions = global: {
-    enable = mkOption {
-      default = if global then false else modCfg.enable;
-      type = types.bool;
-      description = ''
-        If enabled, pam_gnome_keyring will attempt to automatically unlock the
-        user's default Gnome keyring upon login. If the user login password
-        does not match their keyring password, Gnome Keyring will prompt
-        separately after login.
-      '';
-    };
-  };
-
-  control = "optional";
-  path = "${pkgs.gnome3.gnome-keyring}/lib/security/pam_gnome_keyring.so";
-
-  mkAuthConfig = svcCfg: {
-    ${name} = {
-      inherit control path;
-      order = 25000;
-    };
-  };
-
-  mkPasswordConfig = svcCfg: {
-    ${name} = {
-      inherit control path;
-      args = [ "use_authtok" ];
-      order = 10000;
-    };
-  };
-
-  mkSessionConfig = svcCfg: {
-    ${name} = {
-      inherit control path;
-      args = [ "auto_start" ];
-      order = 17000;
-    };
-  };
-in
-{
-  options = {
-    security.pam = utils.pam.mkPamModule {
-      inherit name mkModuleOptions mkAuthConfig mkPasswordConfig mkSessionConfig;
-      mkSvcConfigCondition = svcCfg: svcCfg.modules.${name}.enable;
-    };
-  };
-}
diff --git a/nixos/modules/services/desktops/gnome3/gnome-keyring.nix b/nixos/modules/services/desktops/gnome3/gnome-keyring.nix
index 57334d4df9b3..ea49afefdcb8 100644
--- a/nixos/modules/services/desktops/gnome3/gnome-keyring.nix
+++ b/nixos/modules/services/desktops/gnome3/gnome-keyring.nix
@@ -1,6 +1,6 @@
 # GNOME Keyring daemon.
 
-{ config, pkgs, lib, ... }:
+{ config, pkgs, lib, utils, ... }:
 
 with lib;
 
@@ -28,6 +28,56 @@ with lib;
 
     };
 
+    security.pam =
+      let
+        name = "gnome-keyring";
+        pamCfg = config.security.pam;
+        modCfg = pamCfg.modules.${name};
+
+        control = "optional";
+        path = "${pkgs.gnome3.gnome-keyring}/lib/security/pam_gnome_keyring.so";
+      in
+      utils.pam.mkPamModule {
+        inherit name;
+        mkSvcConfigCondition = svcCfg: svcCfg.modules.${name}.enable;
+
+        mkModuleOptions = global: {
+          enable = mkOption {
+            default = if global then false else modCfg.enable;
+            type = types.bool;
+            description = ''
+              If enabled, pam_gnome_keyring will attempt to automatically unlock the
+              user's default Gnome keyring upon login. If the user login password
+              does not match their keyring password, Gnome Keyring will prompt
+              separately after login.
+            '';
+          };
+        };
+
+        mkAuthConfig = svcCfg: {
+          ${name} = {
+            inherit control path;
+            order = 25000;
+          };
+        };
+
+        mkPasswordConfig = svcCfg: {
+          ${name} = {
+            inherit control path;
+            args = [ "use_authtok" ];
+            order = 10000;
+          };
+        };
+
+        mkSessionConfig = svcCfg: {
+          ${name} = {
+            inherit control path;
+            args = [ "auto_start" ];
+            order = 17000;
+          };
+        };
+      };
+
   };
 
 
