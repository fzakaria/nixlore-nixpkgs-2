From: "Marc 'risson' Schmitt" <marc.schmitt@risson.space>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/23] nixos/pam: modules: move duosec to its NixOS module
Date: Sun, 29 Nov 2020 05:06:11 +0000
Message-ID: <105319.patch.56b994ec5154@nixpkgs.nixlore.dev>
In-Reply-To: <105319@nixpkgs.nixlore.dev>
References: <105319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105319/commits/56b994ec51540d9f3adbd2bd44a13f4ca29009a3
X-GitHub-Login: rissson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marc 'risson' Schmitt <marc.schmitt@risson.space>
---
 nixos/modules/security/duosec.nix             | 33 ++++++++++++++++-
 .../modules/security/pam/modules/default.nix  |  1 -
 .../security/pam/modules/duo-security.nix     | 37 -------------------
 3 files changed, 32 insertions(+), 39 deletions(-)
 delete mode 100644 nixos/modules/security/pam/modules/duo-security.nix

diff --git a/nixos/modules/security/duosec.nix b/nixos/modules/security/duosec.nix
index c47be80b9dc3..6166733cc4ac 100644
--- a/nixos/modules/security/duosec.nix
+++ b/nixos/modules/security/duosec.nix
@@ -1,4 +1,4 @@
-{ config, lib, pkgs, ... }:
+{ config, lib, pkgs, utils, ... }:
 
 with lib;
 
@@ -181,6 +181,37 @@ in
         '';
       };
     };
+
+    security.pam =
+      let
+        name = "duosec";
+        pamCfg = config.security.pam;
+        modCfg = pamCfg.modules.${name};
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
+              If set, use the Duo Security pam module
+              <literal>pam_duo</literal> for authentication.  Requires
+              configuration of <option>security.duosec</option> options.
+            '';
+          };
+        };
+
+        mkAuthConfig = svcCfg: {
+          ${name} = {
+            control = "required";
+            path = "${pkgs.duo-unix}/lib/security/pam_duo.so";
+            order = 28000;
+          };
+        };
+      };
   };
 
   config = mkIf (cfg.ssh.enable || cfg.pam.enable) {
diff --git a/nixos/modules/security/pam/modules/default.nix b/nixos/modules/security/pam/modules/default.nix
index c38fc08dadb7..0a241136eff6 100644
--- a/nixos/modules/security/pam/modules/default.nix
+++ b/nixos/modules/security/pam/modules/default.nix
@@ -170,7 +170,6 @@ in
   };
 
   imports = [
-    ./duo-security.nix
     ./ecryptfs.nix
     ./gnome-keyring.nix
     ./gnupg.nix
diff --git a/nixos/modules/security/pam/modules/duo-security.nix b/nixos/modules/security/pam/modules/duo-security.nix
deleted file mode 100644
index cbb4107ad8d1..000000000000
--- a/nixos/modules/security/pam/modules/duo-security.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{ config, pkgs, lib, utils, ... }:
-
-with lib;
-
-let
-  name = "duosec";
-  pamCfg = config.security.pam;
-  modCfg = pamCfg.modules.${name};
-
-  mkModuleOptions = global: {
-    enable = mkOption {
-      default = if global then false else modCfg.enable;
-      type = types.bool;
-      description = ''
-        If set, use the Duo Security pam module
-        <literal>pam_duo</literal> for authentication.  Requires
-        configuration of <option>security.duosec</option> options.
-      '';
-    };
-  };
-
-  mkAuthConfig = svcCfg: {
-    ${name} = {
-      control = "required";
-      path = "${pkgs.duo-unix}/lib/security/pam_duo.so";
-      order = 28000;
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
