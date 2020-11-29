From: "Marc 'risson' Schmitt" <marc.schmitt@risson.space>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/23] security.pam.lib: move it to utils.pam
Date: Sun, 29 Nov 2020 05:05:59 +0000
Message-ID: <105319.patch.9a32f6b1c96e@nixpkgs.nixlore.dev>
In-Reply-To: <105319@nixpkgs.nixlore.dev>
References: <105319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105319/commits/9a32f6b1c96e224b66f8cb6ec4a7f7cadd98ae7f
X-GitHub-Login: rissson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marc 'risson' Schmitt <marc.schmitt@risson.space>
---
 nixos/lib/utils.nix                           | 18 ++++++++++++++++
 nixos/modules/security/pam/default.nix        | 17 ++-------------
 nixos/modules/security/pam/lib.nix            | 21 -------------------
 nixos/modules/security/pam/modules/p11.nix    |  5 ++---
 nixos/modules/security/pam/modules/u2f.nix    |  5 ++---
 nixos/modules/security/pam/modules/yubico.nix |  5 ++---
 6 files changed, 26 insertions(+), 45 deletions(-)
 delete mode 100644 nixos/modules/security/pam/lib.nix

diff --git a/nixos/lib/utils.nix b/nixos/lib/utils.nix
index c9dfdbed99a3..351e35929a30 100644
--- a/nixos/lib/utils.nix
+++ b/nixos/lib/utils.nix
@@ -143,4 +143,22 @@ rec {
       ${builtins.toJSON set}
       EOF
     '';
+
+  pam = rec {
+    returnCode = types.enum [
+      "success" "open_err" "symbol_err" "service_err" "system_err" "buf_err"
+      "perm_denied" "auth_err" "cred_insufficient" "authinfo_unavail"
+      "user_unknown" "maxtries" "new_authtok_reqd" "acct_expired" "session_err"
+      "cred_unavail" "cred_expired" "cred_err" "no_module_data" "conv_err"
+      "authtok_err" "authtok_recover_err" "authtok_lock_busy"
+      "authtok_disable_aging" "try_again" "ignore" "abort" "authtok_expired"
+      "module_unknown" "bad_item" "conv_again" "incomplete" "default"
+    ];
+
+    action = types.either types.int (types.enum ["ignore" "bad" "die" "ok" "done" "reset"]);
+
+    controlType = types.either
+      (types.enum [ "required" "requisite" "sufficient" "optional" "include" "substack" ])
+      (types.addCheck (types.attrsOf action) (x: all returnCode.check (attrNames x)));
+  };
 }
diff --git a/nixos/modules/security/pam/default.nix b/nixos/modules/security/pam/default.nix
index 940d2385e0cb..0a5add13c9d7 100644
--- a/nixos/modules/security/pam/default.nix
+++ b/nixos/modules/security/pam/default.nix
@@ -1,13 +1,12 @@
 # This module provides configuration for the PAM (Pluggable
 # Authentication Modules) system.
 
-{ config, lib, pkgs, ... }:
+{ config, lib, pkgs, utils, ... }:
 
 with lib;
 
 let
   cfg = config.security.pam;
-  pamLib = cfg.lib;
 
   pamEntryModule = entryType: { config, ... }: {
     options = {
@@ -21,7 +20,7 @@ let
       };
 
       control = mkOption {
-        type = pamLib.controlType;
+        type = utils.pam.controlType;
         description = ''
           The PAM control for this entry. It can be either on of the
           historical basic control keywords, of a set of result-actions pairs.
@@ -126,22 +125,10 @@ in
           name defining the name of the service.
         '';
       };
-
-      lib = mkOption {
-        default = {};
-        type = types.attrs;
-        internal = true;
-        description = ''
-          PAM specific functions that are used throughout modules hooking into
-          the PAM one.
-        '';
-      };
     };
   };
 
   config = {
-    security.pam.lib = import ./lib.nix { inherit lib; };
-
     environment.systemPackages = [ pkgs.pam ];
 
     security.wrappers = {
diff --git a/nixos/modules/security/pam/lib.nix b/nixos/modules/security/pam/lib.nix
deleted file mode 100644
index e970cfe02642..000000000000
--- a/nixos/modules/security/pam/lib.nix
+++ /dev/null
@@ -1,21 +0,0 @@
-{ lib }:
-
-with lib;
-
-rec {
-  returnCode = types.enum [
-    "success" "open_err" "symbol_err" "service_err" "system_err" "buf_err"
-    "perm_denied" "auth_err" "cred_insufficient" "authinfo_unavail"
-    "user_unknown" "maxtries" "new_authtok_reqd" "acct_expired" "session_err"
-    "cred_unavail" "cred_expired" "cred_err" "no_module_data" "conv_err"
-    "authtok_err" "authtok_recover_err" "authtok_lock_busy"
-    "authtok_disable_aging" "try_again" "ignore" "abort" "authtok_expired"
-    "module_unknown" "bad_item" "conv_again" "incomplete" "default"
-  ];
-
-  action = types.either types.int (types.enum ["ignore" "bad" "die" "ok" "done" "reset"]);
-
-  controlType = types.either
-    (types.enum [ "required" "requisite" "sufficient" "optional" "include" "substack" ])
-    (types.addCheck (types.attrsOf action) (x: all returnCode.check (attrNames x)));
-}
diff --git a/nixos/modules/security/pam/modules/p11.nix b/nixos/modules/security/pam/modules/p11.nix
index aa3599f08bd9..c864eca01cee 100644
--- a/nixos/modules/security/pam/modules/p11.nix
+++ b/nixos/modules/security/pam/modules/p11.nix
@@ -1,10 +1,9 @@
-{ config, pkgs, lib, ... }:
+{ config, pkgs, lib, utils, ... }:
 
 with lib;
 
 let
   pamCfg = config.security.pam;
-  pamLib = pamCfg.lib;
   cfg = pamCfg.modules.p11;
 
   anyEnable = any (attrByPath [ "modules" "p11" "enable" ] false) (attrValues pamCfg.services);
@@ -25,7 +24,7 @@ let
 
     control = mkOption {
       default = if global then "sufficient" else cfg.control;
-      type = pamLib.controlType;
+      type = utils.pam.controlType;
       description = ''
         This option sets pam "control".
         If you want to have multi factor authentication, use "required".
diff --git a/nixos/modules/security/pam/modules/u2f.nix b/nixos/modules/security/pam/modules/u2f.nix
index c100efed99dd..d73e59e594e1 100644
--- a/nixos/modules/security/pam/modules/u2f.nix
+++ b/nixos/modules/security/pam/modules/u2f.nix
@@ -1,10 +1,9 @@
-{ config, pkgs, lib, ... }:
+{ config, pkgs, lib, utils, ... }:
 
 with lib;
 
 let
   pamCfg = config.security.pam;
-  pamLib = pamCfg.lib;
   cfg = pamCfg.modules.u2f;
 
   anyEnable = any (attrByPath [ "modules" "u2f" "enable" ] false) (attrValues pamCfg.services);
@@ -63,7 +62,7 @@ let
 
     control = mkOption {
       default = if global then "sufficient" else cfg.control;
-      type = pamLib.controlType;
+      type = utils.pam.controlType;
       description = ''
         This option sets pam "control".
         If you want to have multi factor authentication, use "required".
diff --git a/nixos/modules/security/pam/modules/yubico.nix b/nixos/modules/security/pam/modules/yubico.nix
index 69147403af67..78dc341a446a 100644
--- a/nixos/modules/security/pam/modules/yubico.nix
+++ b/nixos/modules/security/pam/modules/yubico.nix
@@ -1,10 +1,9 @@
-{ config, pkgs, lib, ... }:
+{ config, pkgs, lib, utils, ... }:
 
 with lib;
 
 let
   pamCfg = config.security.pam;
-  pamLib = pamCfg.lib;
   cfg = pamCfg.modules.yubico;
 
   moduleOptions = global: {
@@ -24,7 +23,7 @@ let
     };
     control = mkOption {
       default = if global then "sufficient" else cfg.control;
-      type = pamLib.controlType;
+      type = utils.pam.controlType;
       description = ''
         This option sets pam "control".
         If you want to have multi factor authentication, use "required".
