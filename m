From: "Marc 'risson' Schmitt" <marc.schmitt@risson.space>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/23] nixos/pam: modules: move fprintd to its NixOS module
Date: Sun, 29 Nov 2020 05:06:09 +0000
Message-ID: <105319.patch.213a75b890a9@nixpkgs.nixlore.dev>
In-Reply-To: <105319@nixpkgs.nixlore.dev>
References: <105319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105319/commits/213a75b890a9a2cd4689577a8b1386355cc387bc
X-GitHub-Login: rissson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marc 'risson' Schmitt <marc.schmitt@risson.space>
---
 .../modules/security/pam/modules/default.nix  |  1 -
 .../modules/security/pam/modules/fprintd.nix  | 36 -------------------
 nixos/modules/services/security/fprintd.nix   | 32 ++++++++++++++++-
 3 files changed, 31 insertions(+), 38 deletions(-)
 delete mode 100644 nixos/modules/security/pam/modules/fprintd.nix

diff --git a/nixos/modules/security/pam/modules/default.nix b/nixos/modules/security/pam/modules/default.nix
index b16450e3f8a6..3311d8f00a2a 100644
--- a/nixos/modules/security/pam/modules/default.nix
+++ b/nixos/modules/security/pam/modules/default.nix
@@ -173,7 +173,6 @@ in
     ./app-armor.nix
     ./duo-security.nix
     ./ecryptfs.nix
-    ./fprintd.nix
     ./gnome-keyring.nix
     ./gnupg.nix
     ./google-authenticator.nix
diff --git a/nixos/modules/security/pam/modules/fprintd.nix b/nixos/modules/security/pam/modules/fprintd.nix
deleted file mode 100644
index 1c03eb017db0..000000000000
--- a/nixos/modules/security/pam/modules/fprintd.nix
+++ /dev/null
@@ -1,36 +0,0 @@
-{ config, pkgs, lib, utils, ... }:
-
-with lib;
-
-let
-  name = "fprintd";
-  pamCfg = config.security.pam;
-  modCfg = pamCfg.modules.${name};
-
-  mkModuleOptions = global: {
-    enable = mkOption {
-      default = if global then config.services.fprintd.enable else modCfg.enable;
-      type = types.bool;
-      description = ''
-        If true, fingerprint reader will be used (if exists and
-        your fingerprints are enrolled).
-      '';
-    };
-  };
-
-  mkAuthConfig = svcCfg: {
-    ${name} = {
-      control = "sufficient";
-      path = "${config.services.fprintd.package}/lib/security/pam_fprintd.so";
-      order = 15000;
-    };
-  };
-in
-{
-  options = {
-    security.pam = utils.pam.mkPamModule {
-      inherit name mkModuleOptions mkAuthConfig;
-      mkSvcConfigCondition = svcCfg: svcCfg.modules.${name}.enable;
-    };
-  };
-}
diff --git a/nixos/modules/services/security/fprintd.nix b/nixos/modules/services/security/fprintd.nix
index cbac4ef05b8d..3197b8ca9559 100644
--- a/nixos/modules/services/security/fprintd.nix
+++ b/nixos/modules/services/security/fprintd.nix
@@ -1,4 +1,4 @@
-{ config, lib, pkgs, ... }:
+{ config, lib, pkgs, utils, ... }:
 
 with lib;
 
@@ -36,6 +36,36 @@ in
 
     };
 
+    security.pam =
+      let
+        name = "fprintd";
+        pamCfg = config.security.pam;
+        modCfg = pamCfg.modules.${name};
+      in
+      utils.pam.mkPamModule {
+        inherit name;
+        mkSvcConfigCondition = svcCfg: svcCfg.modules.${name}.enable;
+
+        mkModuleOptions = global: {
+          enable = mkOption {
+            default = if global then cfg.enable else modCfg.enable;
+            type = types.bool;
+            description = ''
+              If true, fingerprint reader will be used (if exists and
+              your fingerprints are enrolled).
+            '';
+          };
+        };
+
+        mkAuthConfig = svcCfg: {
+          ${name} = {
+            control = "sufficient";
+            path = "${cfg.package}/lib/security/pam_fprintd.so";
+            order = 15000;
+          };
+        };
+      };
+
   };
 
 
