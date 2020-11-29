From: "Marc 'risson' Schmitt" <marc.schmitt@risson.space>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/23] nixos/pam: modules: move googleOsLogin to its NixOS module
Date: Sun, 29 Nov 2020 05:06:08 +0000
Message-ID: <105319.patch.c40e618a8405@nixpkgs.nixlore.dev>
In-Reply-To: <105319@nixpkgs.nixlore.dev>
References: <105319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105319/commits/c40e618a84058172c721109174449aaf1f67bc51
X-GitHub-Login: rissson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marc 'risson' Schmitt <marc.schmitt@risson.space>
---
 nixos/modules/security/google_oslogin.nix     | 60 ++++++++++++++++-
 .../modules/security/pam/modules/default.nix  |  1 -
 .../security/pam/modules/google-os-login.nix  | 65 -------------------
 3 files changed, 59 insertions(+), 67 deletions(-)
 delete mode 100644 nixos/modules/security/pam/modules/google-os-login.nix

diff --git a/nixos/modules/security/google_oslogin.nix b/nixos/modules/security/google_oslogin.nix
index a8cdbe5b7fa4..2264999126ad 100644
--- a/nixos/modules/security/google_oslogin.nix
+++ b/nixos/modules/security/google_oslogin.nix
@@ -1,4 +1,4 @@
-{ config, lib, pkgs, ... }:
+{ config, lib, pkgs, utils, ... }:
 
 with lib;
 
@@ -30,6 +30,64 @@ in
       '';
     };
 
+    security.pam =
+      let
+        name = "googleOsLogin";
+        pamCfg = config.security.pam;
+        modCfg = pamCfg.modules.${name};
+        path = "${package}/lib/pam_oslogin_login.so";
+      in
+      utils.pam.mkPamModule {
+        inherit name;
+
+        mkModuleOptions = global: {
+          enableAccountVerification = mkOption {
+            default = if global then false else modCfg.enableAccountVerification;
+            type = types.bool;
+            description = ''
+              If true, will use the Google OS Login PAM modules
+              (<literal>pam_oslogin_login</literal>,
+              <literal>pam_oslogin_admin</literal>) to verify possible OS Login
+              users and set sudoers configuration accordingly.
+              This only makes sense to enable for the <literal>sshd</literal> PAM
+              service.
+            '';
+          };
+
+          enableAuthentication = mkOption {
+            default = if global then false else modCfg.enableAuthentication;
+            type = types.bool;
+            description = ''
+              If true, will use the <literal>pam_oslogin_login</literal>'s user
+              authentication methods to authenticate users using 2FA.
+              This only makes sense to enable for the <literal>sshd</literal> PAM
+              service.
+            '';
+          };
+        };
+
+        mkAccountConfig = svcCfg: mkIf svcCfg.modules.${name}.enableAccountVerification {
+          "${name}Die" = {
+            inherit path;
+            control = { success = "ok"; ignore = "ignore"; default = "die"; };
+            order = 10000;
+          };
+          "${name}Ignore" = {
+            inherit path;
+            control = { success = "ok"; default = "ignore"; };
+            order = 10500;
+          };
+        };
+
+        mkAuthConfig = svcCfg: mkIf svcCfg.modules.${name}.enableAuthentication {
+          ${name} = {
+            inherit path;
+            control = { success = "done";  perm_denied = "bad";  default = "ignore"; };
+            order = 10000;
+          };
+        };
+      };
+
   };
 
   config = mkIf cfg.enable {
diff --git a/nixos/modules/security/pam/modules/default.nix b/nixos/modules/security/pam/modules/default.nix
index 6979ba8526a4..b16450e3f8a6 100644
--- a/nixos/modules/security/pam/modules/default.nix
+++ b/nixos/modules/security/pam/modules/default.nix
@@ -177,7 +177,6 @@ in
     ./gnome-keyring.nix
     ./gnupg.nix
     ./google-authenticator.nix
-    ./google-os-login.nix
     ./kwallet.nix
     ./limits.nix
     ./make-home-dir.nix
diff --git a/nixos/modules/security/pam/modules/google-os-login.nix b/nixos/modules/security/pam/modules/google-os-login.nix
deleted file mode 100644
index 754fdbd3fda4..000000000000
--- a/nixos/modules/security/pam/modules/google-os-login.nix
+++ /dev/null
@@ -1,65 +0,0 @@
-{ config, pkgs, lib, utils, ... }:
-
-with lib;
-
-let
-  name = "googleOsLogin";
-  pamCfg = config.security.pam;
-  modCfg = pamCfg.modules.${name};
-
-  mkModuleOptions = global: {
-    enableAccountVerification = mkOption {
-      default = if global then false else modCfg.enableAccountVerification;
-      type = types.bool;
-      description = ''
-        If true, will use the Google OS Login PAM modules
-        (<literal>pam_oslogin_login</literal>,
-        <literal>pam_oslogin_admin</literal>) to verify possible OS Login
-        users and set sudoers configuration accordingly.
-        This only makes sense to enable for the <literal>sshd</literal> PAM
-        service.
-      '';
-    };
-
-    enableAuthentication = mkOption {
-      default = if global then false else modCfg.enableAuthentication;
-      type = types.bool;
-      description = ''
-        If true, will use the <literal>pam_oslogin_login</literal>'s user
-        authentication methods to authenticate users using 2FA.
-        This only makes sense to enable for the <literal>sshd</literal> PAM
-        service.
-      '';
-    };
-  };
-
-  path = "${pkgs.google-compute-engine-oslogin}/lib/pam_oslogin_login.so";
-
-  mkAccountConfig = svcCfg: let cond = svcCfg.modules.${name}.enableAccountVerification; in {
-    "${name}Die" = mkIf cond {
-      inherit path;
-      control = { success = "ok"; ignore = "ignore"; default = "die"; };
-      order = 10000;
-    };
-    "${name}Ignore" = mkIf cond {
-      inherit path;
-      control = { success = "ok"; default = "ignore"; };
-      order = 10500;
-    };
-  };
-
-  mkAuthConfig = svcCfg: {
-    ${name} = mkIf svcCfg.modules.${name}.enableAuthentication {
-      inherit path;
-      control = { success = "done";  perm_denied = "bad";  default = "ignore"; };
-      order = 10000;
-    };
-  };
-in
-{
-  options = {
-    security.pam = utils.pam.mkPamModule {
-      inherit name mkModuleOptions mkAccountConfig mkAuthConfig;
-    };
-  };
-}
