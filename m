From: "Marc 'risson' Schmitt" <marc.schmitt@risson.space>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/23] security.pam.modules: refactor the way modules are added
Date: Sun, 29 Nov 2020 05:06:00 +0000
Message-ID: <105319.patch.c4f6ea697c48@nixpkgs.nixlore.dev>
In-Reply-To: <105319@nixpkgs.nixlore.dev>
References: <105319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105319/commits/c4f6ea697c483fbe440ca9bbcceefaaa1bbabfcb
X-GitHub-Login: rissson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marc 'risson' Schmitt <marc.schmitt@risson.space>
---
 nixos/lib/utils.nix                           |  44 +++++
 nixos/modules/config/krb5/default.nix         | 122 ++++++------
 nixos/modules/config/ldap.nix                 |  99 +++++-----
 nixos/modules/security/pam/default.nix        |   8 +-
 .../security/pam/modules/app-armor.nix        |  51 ++---
 .../modules/security/pam/modules/default.nix  | 187 +++++++++---------
 .../security/pam/modules/duo-security.nix     |  42 ++--
 .../modules/security/pam/modules/ecryptfs.nix |  75 +++----
 .../modules/security/pam/modules/fprintd.nix  |  44 ++---
 .../security/pam/modules/gnome-keyring.nix    |  77 ++++----
 nixos/modules/security/pam/modules/gnupg.nix  |  68 +++----
 .../pam/modules/google-authenticator.nix      |  44 ++---
 .../security/pam/modules/google-os-login.nix  |  73 +++----
 .../modules/security/pam/modules/kwallet.nix  |  72 +++----
 nixos/modules/security/pam/modules/limits.nix |  48 ++---
 .../security/pam/modules/make-home-dir.nix    |  54 +++--
 nixos/modules/security/pam/modules/motd.nix   |  48 ++---
 nixos/modules/security/pam/modules/oath.nix   |  62 +++---
 nixos/modules/security/pam/modules/otpw.nix   |  64 +++---
 nixos/modules/security/pam/modules/p11.nix    |  48 ++---
 .../security/pam/modules/pam_mount.nix        |  86 ++++----
 .../security/pam/modules/ssh-agent.nix        |  49 ++---
 nixos/modules/security/pam/modules/u2f.nix    |  70 +++----
 nixos/modules/security/pam/modules/unix.nix   | 159 +++++++--------
 nixos/modules/security/pam/modules/usb.nix    |  46 ++---
 nixos/modules/security/pam/modules/yubico.nix |  56 +++---
 nixos/modules/services/misc/sssd.nix          |  96 +++++----
 27 files changed, 838 insertions(+), 1054 deletions(-)

diff --git a/nixos/lib/utils.nix b/nixos/lib/utils.nix
index 351e35929a30..3425e8090210 100644
--- a/nixos/lib/utils.nix
+++ b/nixos/lib/utils.nix
@@ -160,5 +160,49 @@ rec {
     controlType = types.either
       (types.enum [ "required" "requisite" "sufficient" "optional" "include" "substack" ])
       (types.addCheck (types.attrsOf action) (x: all returnCode.check (attrNames x)));
+
+    anyEnable = pamCfg: name: any (attrByPath [ "modules" name "enable" ] false) (attrValues pamCfg.services);
+
+    # See nixos/modules/security/pam/modules/motd.nix for a simple example
+    # See nixos/modules/security/pam/modules/unix.nix for a more complex one
+    mkPamModule =
+      { name
+      , mkModuleOptions ? (global: {})
+      , mkSvcConfigCondition ? (svcCfg: true)
+      , mkAccountConfig ? (svcCfg: {})
+      , mkAuthConfig ? (svcCfg: {})
+      , mkPasswordConfig ? (svcCfg: {})
+      , mkSessionConfig ? (svcCfg: {})
+      , extraSubmodules ? []
+      }:
+      {
+        services = mkOption {
+          type = with types; attrsOf (submoduleWith {
+            shorthandOnlyDefinesConfig = true;
+            modules = extraSubmodules ++ [
+              ({ config, ... }: {
+                options = if name != null then {
+                  modules."${name}" = mkModuleOptions false;
+                } else {
+                  modules = mkModuleOptions false;
+                };
+
+                config = mkIf (mkSvcConfigCondition config) {
+                  # TODO: remove those mkDefaults and replace them with the
+                  # include/exclude logic
+                  account = mkDefault (mkAccountConfig config);
+                  auth = mkDefault (mkAuthConfig config);
+                  password = mkDefault (mkPasswordConfig config);
+                  session = mkDefault (mkSessionConfig config);
+                };
+              })
+            ];
+          });
+        };
+
+        modules = if name != null then {
+          "${name}" = mkModuleOptions true;
+        } else mkModuleOptions true;
+      };
   };
 }
diff --git a/nixos/modules/config/krb5/default.nix b/nixos/modules/config/krb5/default.nix
index fdc744c57d3f..03a60017677b 100644
--- a/nixos/modules/config/krb5/default.nix
+++ b/nixos/modules/config/krb5/default.nix
@@ -1,4 +1,4 @@
-{ config, lib, pkgs, ... }:
+{ config, lib, pkgs, utils, ... }:
 
 with lib;
 
@@ -72,9 +72,8 @@ let
             (mapAttrsToList mkRelation value)
         else value));
 
+  pamModName = "krb5";
   pamCfg = config.security.pam;
-  pamModuleCfg = pamCfg.modules.krb5;
-  pamAnyEnable = any (attrByPath [ "modules" "krb5" "enable" ] false) (attrValues pamCfg.services);
 
 in {
 
@@ -293,76 +292,69 @@ in {
 
     security.pam =
       let
-        moduleOptions = global: {
+        pamModCfg = pamCfg.modules.${pamModName};
+        path = "${pkgs.pam_krb5}/lib/security/pam_krb5.so";
+        ccreds_path = "${pkgs.pam_ccreds}/lib/security/pam_ccreds.so";
+      in
+      utils.pam.mkPamModule {
+        name = pamModName;
+        mkSvcConfigCondition = svcCfg: cfg.enable && svcCfg.modules.${pamModName}.enable;
+
+        mkModuleOptions = global: {
           enable = mkOption {
             type = types.bool;
-            default = if global then true else pamModuleCfg.enable;
+            default = if global then true else pamModCfg.enable;
             description = ''
               Whether to include authentication against krb5 in login PAM
             '';
           };
         };
-      in
-      {
-        services = mkOption {
-          type = with types; attrsOf (submodule
-            ({ config, ... }: {
-              options = {
-                modules.krb5 = moduleOptions false;
-              };
-
-              config = mkIf (cfg.enable && config.modules.krb5.enable) {
-                account = mkDefault {
-                  krb5 = {
-                    control = "sufficient";
-                    path = "${pkgs.pam_krb5}/lib/security/pam_krb5.so";
-                    order = 4000;
-                  };
-                };
-
-                auth = mkDefault {
-                  krb5 = {
-                    control = { default = "ignore"; success = 1; service_err = "reset"; };
-                    path = "${pkgs.pam_krb5}/lib/security/pam_krb5.so";
-                    args = [ "use_first_pass" ];
-                    order = 34000;
-                  };
-                  ccredsValidate = {
-                    control = { default = "die"; success = "done"; };
-                    path = "${pkgs.pam_ccreds}/lib/security/pam_ccreds.so";
-                    args = [ "action=validate" "use_first_pass" ];
-                    order = 34250;
-                  };
-                  ccredsStore = {
-                    control = "sufficient";
-                    path = "${pkgs.pam_ccreds}/lib/security/pam_ccreds.so";
-                    args = [ "action=store" "use_first_pass" ];
-                    order = 34750;
-                  };
-                };
-
-                password = mkDefault {
-                  krb5 = {
-                    control = "sufficient";
-                    path = "${pkgs.pam_krb5}/lib/security/pam_krb5.so";
-                    args = [ "use_first_pass" ];
-                    order = 6000;
-                  };
-                };
-
-                session = mkDefault {
-                  krb5 = {
-                    control = "optional";
-                    path = "${pkgs.pam_krb5}/lib/security/pam_krb5.so";
-                    order = 9000;
-                  };
-                };
-              };
-            })
-          );
+
+        mkAccountConfig = svcCfg: {
+          ${pamModName} = {
+            inherit path;
+            control = "sufficient";
+            order = 4000;
+          };
         };
 
-        modules.krb5 = moduleOptions true;
+        mkAuthConfig = svcCfg: {
+          ${pamModName} = {
+            inherit path;
+            control = { default = "ignore"; success = 1; service_err = "reset"; };
+            args = [ "use_first_pass" ];
+            order = 34000;
+          };
+          ccredsValidate = {
+            control = { default = "die"; success = "done"; };
+            path = ccreds_path;
+            args = [ "action=validate" "use_first_pass" ];
+            order = 34250;
+          };
+          ccredsStore = {
+            control = "sufficient";
+            path = ccreds_path;
+            args = [ "action=store" "use_first_pass" ];
+            order = 34750;
+          };
+        };
+
+        mkPasswordConfig = svcCfg: {
+          ${pamModName} = {
+            inherit path;
+            control = "sufficient";
+            args = [ "use_first_pass" ];
+            order = 6000;
+          };
+        };
+
+        mkSessionConfig = svcCfg: {
+          ${pamModName} = {
+            inherit path;
+            control = "optional";
+            order = 9000;
+          };
+        };
       };
   };
 
@@ -372,7 +364,7 @@ in {
 
     environment.systemPackages = [
       cfg.kerberos
-    ] ++ (optionals pamAnyEnable [ pkgs.pam_krb5 pkgs.pam_ccreds ]);
+    ] ++ (optionals (utils.pam.anyEnable pamCfg pamModName) [ pkgs.pam_krb5 pkgs.pam_ccreds ]);
 
     environment.etc."krb5.conf".text = if isString cfg.config
       then cfg.config
diff --git a/nixos/modules/config/ldap.nix b/nixos/modules/config/ldap.nix
index e7c1e93babbe..d7844a5de982 100644
--- a/nixos/modules/config/ldap.nix
+++ b/nixos/modules/config/ldap.nix
@@ -1,4 +1,4 @@
-{ config, lib, pkgs, ... }:
+{ config, lib, pkgs, utils, ... }:
 
 with pkgs;
 with lib;
@@ -49,10 +49,8 @@ let
       --set NIX_REDIRECTS "/etc/nslcd.conf=/run/nslcd/nslcd.conf"
   '';
 
+  pamModName = "ldap";
   pamCfg = config.security.pam;
-  pamModuleCfg = pamCfg.modules.ldap;
-  pamAnyEnable = any (attrByPath [ "modules" "ldap" "enable" ] false) (attrValues pamCfg.services);
-  pam_ldap = if config.users.ldap.daemon.enable then pkgs.nss_pam_ldapd else pkgs.pam_ldap;
 
 in
 
@@ -219,63 +217,56 @@ in
 
     security.pam =
       let
-        moduleOptions = global: {
+        pam_ldap = if config.users.ldap.daemon.enable then pkgs.nss_pam_ldapd else pkgs.pam_ldap;
+        path = "${pam_ldap}/lib/security/pam_ldap.so";
+        pamModCfg = pamCfg.modules.${pamModName};
+      in
+      utils.pam.mkPamModule {
+        name = pamModName;
+        mkSvcConfigCondition = svcCfg: cfg.enable && svcCfg.modules.${pamModName}.enable;
+
+        mkModuleOptions = global: {
           enable = mkOption {
             type = types.bool;
-            default = if global then true else pamModuleCfg.enable;
+            default = if global then true else pamModCfg.enable;
             description = ''
               Whether to include authentication against LDAP in login PAM
             '';
           };
         };
-      in
-      {
-        services = mkOption {
-          type = with types; attrsOf (submodule
-            ({ config, ... }: {
-              options = {
-                modules.ldap = moduleOptions false;
-              };
-
-              config = mkIf (cfg.enable && config.modules.ldap.enable) {
-                account = mkDefault {
-                  ldap = {
-                    control = "sufficient";
-                    path = "${pam_ldap}/lib/security/pam_ldap.so";
-                    order = 2000;
-                  };
-                };
-
-                auth = mkDefault {
-                  ldap = {
-                    control = "sufficient";
-                    path = "${pam_ldap}/lib/security/pam_ldap.so";
-                    args = [ "use_first_pass" ];
-                    order = 32000;
-                  };
-                };
-
-                password = mkDefault {
-                  ldap = {
-                    control = "sufficient";
-                    path = "${pam_ldap}/lib/security/pam_ldap.so";
-                    order = 4000;
-                  };
-                };
-
-                session = mkDefault {
-                  ldap = {
-                    control = "optional";
-                    path = "${pam_ldap}/lib/security/pam_ldap.so";
-                    order = 7000;
-                  };
-                };
-              };
-            })
-          );
+
+        mkAccountConfig = svcCfg: {
+          ${pamModName} = {
+            inherit path;
+            control = "sufficient";
+            order = 2000;
+          };
         };
 
-        modules.ldap = moduleOptions true;
+        mkAuthConfig = svcCfg: {
+          ${pamModName} = {
+            inherit path;
+            control = "sufficient";
+            args = [ "use_first_pass" ];
+            order = 32000;
+          };
+        };
+
+        mkPasswordConfig = svcCfg: {
+          ${pamModName} = {
+            inherit path;
+            control = "sufficient";
+            order = 4000;
+          };
+        };
+
+        mkSessionConfig = svcCfg: {
+          ${pamModName} = {
+            inherit path;
+            control = "optional";
+            order = 7000;
+          };
+        };
       };
 
   };
@@ -284,7 +275,7 @@ in
 
   config = mkIf cfg.enable {
 
-    #environment.systemPackages = optional pamAnyEnable pam_ldap;
+    environment.systemPackages = optional (utils.pam.anyEnable pamCfg pamModName) pam_ldap;
 
     environment.etc = optionalAttrs (!cfg.daemon.enable) {
       "ldap.conf" = ldapConfig;
@@ -358,6 +349,6 @@ in
 
   imports = [
     (mkRenamedOptionModule [ "users" "ldap" "bind" "password" ] [ "users" "ldap" "bind" "passwordFile" ])
-    #(mkRenamedOptionModule [ "users" "ldap" "loginPam" ] [ "security" "pam" "modules" "ldap" "enable" ])
+    (mkRenamedOptionModule [ "users" "ldap" "loginPam" ] [ "security" "pam" "modules" pamModName "enable" ])
   ];
 }
diff --git a/nixos/modules/security/pam/default.nix b/nixos/modules/security/pam/default.nix
index 0a5add13c9d7..dc29642ba2e2 100644
--- a/nixos/modules/security/pam/default.nix
+++ b/nixos/modules/security/pam/default.nix
@@ -64,13 +64,13 @@ let
     };
   };
 
-  entriesType = moduleName: types.orderOf {
+  entriesType = entryType: types.orderOf {
     before = a: b: a.value.order < b.value.order;
-    elemType = with types; (submodule (pamEntryModule moduleName));
+    elemType = with types; (submodule (pamEntryModule entryType));
   };
 
-  mkEntriesOption = moduleType: mkOption {
-    type = entriesType moduleType;
+  mkEntriesOption = entryType: mkOption {
+    type = entriesType entryType;
     description = ''
       The ${moduleType}-type entries of this service.
     '';
diff --git a/nixos/modules/security/pam/modules/app-armor.nix b/nixos/modules/security/pam/modules/app-armor.nix
index 44985746ea34..20bf7072246f 100644
--- a/nixos/modules/security/pam/modules/app-armor.nix
+++ b/nixos/modules/security/pam/modules/app-armor.nix
@@ -1,15 +1,15 @@
-{ config, pkgs, lib, ... }:
+{ config, pkgs, lib, utils, ... }:
 
 with lib;
 
 let
-  topCfg = config;
+  name = "apparmor";
   pamCfg = config.security.pam;
-  cfg = pamCfg.modules.appArmor;
+  modCfg = pamCfg.modules.${name};
 
-  moduleOptions = global: {
+  mkModuleOptions = global: {
     enable = mkOption {
-      default = if global then false else cfg.enable;
+      default = if global then false else modCfg.enable;
       type = types.bool;
       description = ''
         Enable support for attaching AppArmor profiles at the
@@ -18,35 +18,24 @@ let
       '';
     };
   };
+
+  mkSessionConfig = svcCfg: {
+    ${name} = {
+      control = "optional";
+      path = "${pkgs.apparmor-pam}/lib/security/pam_apparmor.so";
+      args = [
+        "order=user,group,default"
+        "debug"
+      ];
+      order = 15000;
+    };
+  };
 in
 {
   options = {
-    security.pam = {
-      services = mkOption {
-        type = with types; attrsOf (submodule
-          ({ config, ... }: {
-            options = {
-              modules.appArmor = moduleOptions false;
-            };
-
-            config = mkIf (config.modules.appArmor.enable && topCfg.security.apparmor.enable) {
-              session = mkDefault {
-                appArmor = {
-                  control = "optional";
-                  path = "${pkgs.apparmor-pam}/lib/security/pam_apparmor.so";
-                  args = [
-                    "order=user,group,default"
-                    "debug"
-                  ];
-                  order = 15000;
-                };
-              };
-            };
-          })
-        );
-      };
-
-      modules.appArmor = moduleOptions true;
+    security.pam = utils.pam.mkPamModule {
+      inherit name mkModuleOptions mkSessionConfig;
+      mkSvcConfigCondition = svcCfg: svcCfg.modules.${name}.enable && config.security.apparmor.enable;
     };
   };
 }
diff --git a/nixos/modules/security/pam/modules/default.nix b/nixos/modules/security/pam/modules/default.nix
index 94d7564790df..bbd09371e31a 100644
--- a/nixos/modules/security/pam/modules/default.nix
+++ b/nixos/modules/security/pam/modules/default.nix
@@ -1,16 +1,15 @@
-{ config, pkgs, lib, ... }:
+{ config, pkgs, lib, utils, ... }:
 
 with lib;
 
 let
-  topCfg = config;
   pamCfg = config.security.pam;
-  cfg = pamCfg.modules;
+  modCfg = pamCfg.modules;
 
-  moduleOptions = global: {
+  mkModuleOptions = global: {
     rootOK = mkOption {
       type = types.bool;
-      default = if global then false else cfg.rootOK;
+      default = if global then false else modCfg.rootOK;
       description = ''
       If true, root doesn't need to authenticate (e.g. for the
       <command>useradd</command> service).
@@ -18,7 +17,7 @@ let
     };
 
     startSession = mkOption {
-      default = if global then false else cfg.startSession;
+      default = if global then false else modCfg.startSession;
       type = types.bool;
       description = ''
         If set, the service will register a new session with
@@ -31,7 +30,7 @@ let
 
     setEnvironment = mkOption {
       type = types.bool;
-      default = if global then true else cfg.setEnvironment;
+      default = if global then true else modCfg.setEnvironment;
       description = ''
         Whether the service should set the environment variables
         listed in <option>environment.sessionVariables</option>
@@ -41,7 +40,7 @@ let
 
     setLoginUid = mkOption {
       type = types.bool;
-      default = if global then cfg.startSession else cfg.setLoginUid;
+      default = if global then modCfg.startSession else modCfg.setLoginUid;
       description = ''
         Set the login uid of the process
         (<filename>/proc/self/loginuid</filename>) for auditing
@@ -52,7 +51,7 @@ let
     };
 
     forwardXAuth = mkOption {
-      default = if global then false else cfg.forwardXAuth;
+      default = if global then false else modCfg.forwardXAuth;
       type = types.bool;
       description = ''
         Whether X authentication keys should be passed from the
@@ -62,7 +61,7 @@ let
     };
 
     requireWheel = mkOption {
-      default = if global then false else cfg.requireWheel;
+      default = if global then false else modCfg.requireWheel;
       type = types.bool;
       description = ''
         Whether to permit root access only to members of group wheel.
@@ -70,13 +69,13 @@ let
     };
 
     updateWtmp = mkOption {
-      default = if global then false else cfg.updateWtmp;
+      default = if global then false else modCfg.updateWtmp;
       type = types.bool;
       description = "Whether to update <filename>/var/log/wtmp</filename>.";
     };
 
     logFailures = mkOption {
-      default = if global then false else cfg.logFailures;
+      default = if global then false else modCfg.logFailures;
       type = types.bool;
       description = ''
         Whether to log authentication failures in
@@ -84,93 +83,89 @@ let
       '';
     };
   };
+
+  mkAuthConfig = svcCfg: {
+    deny = {
+      control = "required";
+      path = "pam_deny.so";
+      order = 100000;
+    };
+
+    logFailures = mkIf svcCfg.modules.logFailures {
+      control = "required";
+      path = "pam_tally.so";
+      order = 13000;
+    };
+
+    requireWheel = mkIf svcCfg.modules.requireWheel {
+      control = "required";
+      path = "pam_wheel.so";
+      args = [ "use_uid" ];
+      order = 12000;
+    };
+
+    rootOK = mkIf svcCfg.modules.rootOK {
+      control = "sufficient";
+      path = "pam_rootok.so";
+      order = 11000;
+    };
+  };
+
+  mkSessionConfig = svcCfg: {
+    forwardXAuth = mkIf svcCfg.modules.forwardXAuth {
+      control = "optional";
+      path = "pam_xauth.so";
+      args = [
+        "xauthpath=${pkgs.xorg.xauth}/bin/xauth"
+        "systemuser=99"
+      ];
+      order = 12000;
+    };
+
+    setEnvironment = mkIf svcCfg.modules.setEnvironment {
+      control = "required";
+      path = "pam_env.so";
+      args = [
+        "conffile=${config.system.build.pamEnvironment}"
+        "readenv=0"
+      ];
+      order = 500;
+    };
+
+    setLoginUid = mkIf svcCfg.modules.setLoginUid {
+      control = if config.boot.isContainer then "optional" else "required";
+      path = "pam_loginuid.so";
+      order = 2000;
+    };
+
+    startSession = mkIf svcCfg.modules.startSession {
+      control = "optional";
+      path = "${pkgs.systemd}/lib/security/pam_systemd.so";
+      order = 11000;
+    };
+
+    updateWtmp = mkIf svcCfg.modules.updateWtmp {
+      control = "required";
+      path = "${pkgs.pam}/lib/security/pam_lastlog.so";
+      args = [ "silent" ];
+      order = 4000;
+    };
+  };
 in
 {
   options = {
-    security.pam = {
-      services = mkOption {
-        type = with types; attrsOf (submodule
-          ({ config, ... }: {
-            options = {
-              modules = moduleOptions false;
-            };
-
-            config = {
-              modules.setLoginUid = mkDefault config.modules.startSession;
-
-              auth = mkDefault {
-                deny = {
-                  control = "required";
-                  path = "pam_deny.so";
-                  order = 100000;
-                };
-
-                logFailures = mkIf config.modules.logFailures {
-                  control = "required";
-                  path = "pam_tally.so";
-                  order = 13000;
-                };
-
-                requireWheel = mkIf config.modules.requireWheel {
-                  control = "required";
-                  path = "pam_wheel.so";
-                  args = [ "use_uid" ];
-                  order = 12000;
-                };
-
-                rootOK = mkIf config.modules.rootOK {
-                  control = "sufficient";
-                  path = "pam_rootok.so";
-                  order = 11000;
-                };
-              };
-
-              session = mkDefault {
-                forwardXAuth = mkIf config.modules.forwardXAuth {
-                  control = "optional";
-                  path = "pam_xauth.so";
-                  args = [
-                    "xauthpath=${pkgs.xorg.xauth}/bin/xauth"
-                    "systemuser=99"
-                  ];
-                  order = 12000;
-                };
-
-                setEnvironment = mkIf config.modules.setEnvironment {
-                  control = "required";
-                  path = "pam_env.so";
-                  args = [
-                    "conffile=${topCfg.system.build.pamEnvironment}"
-                    "readenv=0"
-                  ];
-                  order = 500;
-                };
-
-                setLoginUid = mkIf config.modules.setLoginUid {
-                  control = if topCfg.boot.isContainer then "optional" else "required";
-                  path = "pam_loginuid.so";
-                  order = 2000;
-                };
-
-                startSession = mkIf config.modules.startSession {
-                  control = "optional";
-                  path = "${pkgs.systemd}/lib/security/pam_systemd.so";
-                  order = 11000;
-                };
-
-                updateWtmp = mkIf config.modules.updateWtmp {
-                  control = "required";
-                  path = "${pkgs.pam}/lib/security/pam_lastlog.so";
-                  args = [ "silent" ];
-                  order = 4000;
-                };
-              };
-            };
-          })
-        );
-      };
-
-      modules = moduleOptions true;
+    security.pam = utils.pam.mkPamModule {
+      # Those options should be directly under the modules option and not
+      # grouped under a name.
+      name = null;
+      inherit mkModuleOptions mkAuthConfig mkSessionConfig;
+      extraSubmodules = [(
+        { config, ... }: {
+          config = {
+            modules.setLoginUid = mkDefault config.modules.startSession;
+          };
+        }
+      )];
     };
   };
 
diff --git a/nixos/modules/security/pam/modules/duo-security.nix b/nixos/modules/security/pam/modules/duo-security.nix
index 0efb022f0879..cbb4107ad8d1 100644
--- a/nixos/modules/security/pam/modules/duo-security.nix
+++ b/nixos/modules/security/pam/modules/duo-security.nix
@@ -1,14 +1,15 @@
-{ config, pkgs, lib, ... }:
+{ config, pkgs, lib, utils, ... }:
 
 with lib;
 
 let
+  name = "duosec";
   pamCfg = config.security.pam;
-  cfg = pamCfg.modules.duoSecurity;
+  modCfg = pamCfg.modules.${name};
 
-  moduleOptions = global: {
+  mkModuleOptions = global: {
     enable = mkOption {
-      default = if global then false else cfg.enable;
+      default = if global then false else modCfg.enable;
       type = types.bool;
       description = ''
         If set, use the Duo Security pam module
@@ -17,31 +18,20 @@ let
       '';
     };
   };
+
+  mkAuthConfig = svcCfg: {
+    ${name} = {
+      control = "required";
+      path = "${pkgs.duo-unix}/lib/security/pam_duo.so";
+      order = 28000;
+    };
+  };
 in
 {
   options = {
-    security.pam = {
-      services = mkOption {
-        type = with types; attrsOf (submodule
-          ({ config, ... }: {
-            options = {
-              modules.duoSecurity = moduleOptions false;
-            };
-
-            config = mkIf config.modules.duoSecurity.enable {
-              auth = mkDefault {
-                duoSecurity = {
-                  control = "required";
-                  path = "${pkgs.duo-unix}/lib/security/pam_duo.so";
-                  order = 28000;
-                };
-              };
-            };
-          })
-        );
-      };
-
-      modules.duoSecurity = moduleOptions true;
+    security.pam = utils.pam.mkPamModule {
+      inherit name mkModuleOptions mkAuthConfig;
+      mkSvcConfigCondition = svcCfg: svcCfg.modules.${name}.enable;
     };
   };
 }
diff --git a/nixos/modules/security/pam/modules/ecryptfs.nix b/nixos/modules/security/pam/modules/ecryptfs.nix
index e008e80fe286..ab0e3c13ae1e 100644
--- a/nixos/modules/security/pam/modules/ecryptfs.nix
+++ b/nixos/modules/security/pam/modules/ecryptfs.nix
@@ -1,16 +1,15 @@
-{ config, pkgs, lib, ... }:
+{ config, pkgs, lib, utils, ... }:
 
 with lib;
 
 let
+  name = "ecryptfs";
   pamCfg = config.security.pam;
-  cfg = pamCfg.modules.ecryptfs;
+  modCfg = pamCfg.modules.${name};
 
-  anyEnable = any (attrByPath [ "modules" "ecryptfs" "enable" ] false) (attrValues pamCfg.services);
-
-  moduleOptions = global: {
+  mkModuleOptions = global: {
     enable = mkOption {
-      default = if global then false else cfg.enable;
+      default = if global then false else modCfg.enable;
       type = types.bool;
       description = ''
         Whether to enable the eCryptfs (one-time password) PAM module (mounting
@@ -19,50 +18,40 @@ let
     };
   };
 
-  commonEntryConfig = {
-    control = "optional";
-    path = "${pkgs.ecryptfs}/lib/security/pam_ecryptfs.so";
+  control = "optional";
+  path = "${pkgs.ecryptfs}/lib/security/pam_ecryptfs.so";
+
+  mkAuthConfig = svcCfg: {
+    ${name} = {
+      inherit control path;
+      args = [ "unwrap" ];
+      order = 22000;
+    };
+  };
+
+  mkPasswordConfig = svcCfg: {
+    ${name} = {
+      inherit control path;
+      order = 2000;
+    };
+  };
+
+  mkSessionConfig = svcCfg: {
+    ${name} = {
+      inherit control path;
+      order = 5000;
+    };
   };
 in
 {
   options = {
-    security.pam = {
-      services = mkOption {
-        type = with types; attrsOf (submodule
-          ({ config, ... }: {
-            options = {
-              modules.ecryptfs = moduleOptions false;
-            };
-
-            config = mkIf config.modules.ecryptfs.enable {
-              auth = mkDefault {
-                ecryptfs = commonEntryConfig // {
-                  args = [ "unwrap" ];
-                  order = 22000;
-                };
-              };
-
-              password = mkDefault {
-                ecryptfs = commonEntryConfig // {
-                  order = 2000;
-                };
-              };
-
-              session = mkDefault {
-                ecryptfs = commonEntryConfig // {
-                  order = 5000;
-                };
-              };
-            };
-          })
-        );
-      };
-
-      modules.ecryptfs = moduleOptions true;
+    security.pam = utils.pam.mkPamModule {
+      inherit name mkModuleOptions mkAuthConfig mkPasswordConfig mkSessionConfig;
+      mkSvcConfigCondition = svcCfg: svcCfg.modules.${name}.enable;
     };
   };
 
-  config = mkIf (cfg.enable || anyEnable) {
+  config = mkIf (modCfg.enable || (utils.pam.anyEnable pamCfg name)) {
     boot.supportedFilesystems = [ "ecryptfs" ];
   };
 }
diff --git a/nixos/modules/security/pam/modules/fprintd.nix b/nixos/modules/security/pam/modules/fprintd.nix
index 651de6ac5e02..1c03eb017db0 100644
--- a/nixos/modules/security/pam/modules/fprintd.nix
+++ b/nixos/modules/security/pam/modules/fprintd.nix
@@ -1,16 +1,15 @@
-{ config, pkgs, lib, ... }:
+{ config, pkgs, lib, utils, ... }:
 
 with lib;
 
-# TODO: move this to its module
-
 let
+  name = "fprintd";
   pamCfg = config.security.pam;
-  cfg = pamCfg.modules.fprintd;
+  modCfg = pamCfg.modules.${name};
 
-  moduleOptions = global: {
+  mkModuleOptions = global: {
     enable = mkOption {
-      default = if global then config.services.fprintd.enable else cfg.enable;
+      default = if global then config.services.fprintd.enable else modCfg.enable;
       type = types.bool;
       description = ''
         If true, fingerprint reader will be used (if exists and
@@ -18,31 +17,20 @@ let
       '';
     };
   };
+
+  mkAuthConfig = svcCfg: {
+    ${name} = {
+      control = "sufficient";
+      path = "${config.services.fprintd.package}/lib/security/pam_fprintd.so";
+      order = 15000;
+    };
+  };
 in
 {
   options = {
-    security.pam = {
-      services = mkOption {
-        type = with types; attrsOf (submodule
-          ({ config, ... }: {
-            options = {
-              modules.fprintd = moduleOptions false;
-            };
-
-            config = mkIf config.modules.fprintd.enable {
-              auth = mkDefault {
-                fprintd = {
-                  control = "sufficient";
-                  path = "${pkgs.fprintd}/lib/security/pam_fprintd.so";
-                  order = 15000;
-                };
-              };
-            };
-          })
-        );
-      };
-
-      modules.fprintd = moduleOptions true;
+    security.pam = utils.pam.mkPamModule {
+      inherit name mkModuleOptions mkAuthConfig;
+      mkSvcConfigCondition = svcCfg: svcCfg.modules.${name}.enable;
     };
   };
 }
diff --git a/nixos/modules/security/pam/modules/gnome-keyring.nix b/nixos/modules/security/pam/modules/gnome-keyring.nix
index 3bc8cfa0667b..11dde6f5ad8a 100644
--- a/nixos/modules/security/pam/modules/gnome-keyring.nix
+++ b/nixos/modules/security/pam/modules/gnome-keyring.nix
@@ -1,15 +1,15 @@
-{ config, pkgs, lib, ... }:
+{ config, pkgs, lib, utils, ... }:
 
 with lib;
 
 let
-  topCfg = config;
+  name = "gnome-keyring";
   pamCfg = config.security.pam;
-  cfg = pamCfg.modules.gnomeKeyring;
+  modCfg = pamCfg.modules.${name};
 
-  moduleOptions = global: {
+  mkModuleOptions = global: {
     enable = mkOption {
-      default = if global then false else cfg.enable;
+      default = if global then false else modCfg.enable;
       type = types.bool;
       description = ''
         If enabled, pam_gnome_keyring will attempt to automatically unlock the
@@ -19,49 +19,38 @@ let
       '';
     };
   };
-in
-{
-  options = {
-    security.pam = {
-      services = mkOption {
-        type = with types; attrsOf (submodule
-          ({ config, ... }: {
-            options = {
-              modules.gnomeKeyring = moduleOptions false;
-            };
 
-            config = mkIf config.modules.gnomeKeyring.enable {
-              auth = mkDefault {
-                gnomeKeyring = {
-                  control = "optional";
-                  path = "${pkgs.gnome3.gnome-keyring}/lib/security/pam_gnome_keyring.so";
-                  order = 25000;
-                };
-              };
+  control = "optional";
+  path = "${pkgs.gnome3.gnome-keyring}/lib/security/pam_gnome_keyring.so";
 
-              password = mkDefault {
-                gnomeKeyring = {
-                  control = "optional";
-                  path = "${pkgs.gnome3.gnome-keyring}/lib/security/pam_gnome_keyring.so";
-                  args = [ "use_authtok" ];
-                  order = 10000;
-                };
-              };
+  mkAuthConfig = svcCfg: {
+    ${name} = {
+      inherit control path;
+      order = 25000;
+    };
+  };
 
-              session = mkDefault {
-                gnomeKeyring = {
-                  control = "optional";
-                  path = "${pkgs.gnome3.gnome-keyring}/lib/security/pam_gnome_keyring.so";
-                  args = [ "auto_start" ];
-                  order = 17000;
-                };
-              };
-            };
-          })
-        );
-      };
+  mkPasswordConfig = svcCfg: {
+    ${name} = {
+      inherit control path;
+      args = [ "use_authtok" ];
+      order = 10000;
+    };
+  };
 
-      modules.gnomeKeyring = moduleOptions true;
+  mkSessionConfig = svcCfg: {
+    ${name} = {
+      inherit control path;
+      args = [ "auto_start" ];
+      order = 17000;
+    };
+  };
+in
+{
+  options = {
+    security.pam = utils.pam.mkPamModule {
+      inherit name mkModuleOptions mkAuthConfig mkPasswordConfig mkSessionConfig;
+      mkSvcConfigCondition = svcCfg: svcCfg.modules.${name}.enable;
     };
   };
 }
diff --git a/nixos/modules/security/pam/modules/gnupg.nix b/nixos/modules/security/pam/modules/gnupg.nix
index 1a1c81411f1e..525cbf8303fc 100644
--- a/nixos/modules/security/pam/modules/gnupg.nix
+++ b/nixos/modules/security/pam/modules/gnupg.nix
@@ -1,16 +1,16 @@
-{ config, pkgs, lib, ... }:
+{ config, pkgs, lib, utils, ... }:
 
 with lib;
 
 let
-  topCfg = config;
+  name = "gnupg";
   pamCfg = config.security.pam;
-  cfg = pamCfg.modules.gnupg;
+  modCfg = pamCfg.modules.${name};
 
-  moduleOptions = global: {
+  mkModuleOptions = global: {
     enable = mkOption {
       type = types.bool;
-      default = if global then false else cfg.enable;
+      default = if global then false else modCfg.enable;
       description = ''
         If enabled, pam_gnupg will attempt to automatically unlock the
         user's GPG keys with the login password via
@@ -25,7 +25,7 @@ let
 
     noAutostart = mkOption {
       type = types.bool;
-      default = if global then false else cfg.noAutostart;
+      default = if global then false else modCfg.noAutostart;
       description = ''
         Don't start <command>gpg-agent</command> if it is not running.
         Useful in conjunction with starting <command>gpg-agent</command> as
@@ -35,48 +35,38 @@ let
 
     storeOnly = mkOption {
       type = types.bool;
-      default = if global then false else cfg.storeOnly;
+      default = if global then false else modCfg.storeOnly;
       description = ''
         Don't send the password immediately after login, but store for PAM
         <literal>session</literal>.
       '';
     };
   };
-in
-{
-  options = {
-    security.pam = {
-      services = mkOption {
-        type = with types; attrsOf (submodule
-          ({ config, ... }: {
-            options = {
-              modules.gnupg = moduleOptions false;
-            };
 
-            config = mkIf config.modules.gnupg.enable {
-              auth = mkDefault {
-                gnupg = {
-                  control = "optional";
-                  path = "${pkgs.pam_gnupg}/lib/security/pam_gnupg.so";
-                  args = optional config.modules.gnupg.storeOnly "store-only";
-                  order = 26000;
-                };
-              };
+  control = "optional";
+  path = "${pkgs.pam_gnupg}/lib/security/pam_gnupg.so";
 
-              session = mkDefault {
-                gnupg = {
-                  control = "optional";
-                  path = "${pkgs.pam_gnupg}/lib/security/pam_gnupg.so";
-                  args = optional config.modules.gnupg.noAutostart "no-autostart";
-                  order = 18000;
-                };
-              };
-            };
-          })
-        );
-      };
+  mkAuthConfig = svcCfg: {
+    ${name} = {
+      inherit control path;
+      args = optional svcCfg.modules.${name}.storeOnly "store-only";
+      order = 26000;
+    };
+  };
 
-      modules.gnupg = moduleOptions true;
+  mkSessionConfig = svcCfg: {
+    ${name} = {
+      inherit control path;
+      args = optional config.modules.gnupg.noAutostart "no-autostart";
+      order = 18000;
+    };
+  };
+in
+{
+  options = {
+    security.pam = utils.pam.mkPamModule {
+      inherit name mkModuleOptions mkAuthConfig mkSessionConfig;
+      mkSvcConfigCondition = svcCfg: svcCfg.modules.${name}.enable;
     };
   };
 }
diff --git a/nixos/modules/security/pam/modules/google-authenticator.nix b/nixos/modules/security/pam/modules/google-authenticator.nix
index 9585260c8300..3dd389641265 100644
--- a/nixos/modules/security/pam/modules/google-authenticator.nix
+++ b/nixos/modules/security/pam/modules/google-authenticator.nix
@@ -1,14 +1,15 @@
-{ config, pkgs, lib, ... }:
+{ config, pkgs, lib, utils, ... }:
 
 with lib;
 
 let
+  name = "googleAuthenticator";
   pamCfg = config.security.pam;
-  cfg = pamCfg.modules.googleAuthenticator;
+  modCfg = pamCfg.modules.${name};
 
-  moduleOptions = global: {
+  mkModuleOptions = global: {
     enable = mkOption {
-      default = if global then false else cfg.enable;
+      default = if global then false else modCfg.enable;
       type = types.bool;
       description = ''
         If set, users with enabled Google Authenticator (created
@@ -17,32 +18,21 @@ let
       '';
     };
   };
+
+  mkAuthConfig = svcCfg: {
+    ${name} = {
+      control = "required";
+      path = "${pkgs.googleAuthenticator}/lib/security/pam_google_authenticator.so";
+      args = [ "no_increment_hotp" ];
+      order = 27000;
+    };
+  };
 in
 {
   options = {
-    security.pam = {
-      services = mkOption {
-        type = with types; attrsOf (submodule
-          ({ config, ... }: {
-            options = {
-              modules.googleAuthenticator = moduleOptions false;
-            };
-
-            config = mkIf config.modules.googleAuthenticator.enable {
-              auth = mkDefault {
-                googleAuthenticator = {
-                  control = "required";
-                  path = "${pkgs.googleAuthenticator}/lib/security/pam_google_authenticator.so";
-                  args = [ "no_increment_hotp" ];
-                  order = 27000;
-                };
-              };
-            };
-          })
-        );
-      };
-
-      modules.googleAuthenticator = moduleOptions true;
+    security.pam = utils.pam.mkPamModule {
+      inherit name mkModuleOptions mkAuthConfig;
+      mkSvcConfigCondition = svcCfg: svcCfg.modules.${name}.enable;
     };
   };
 }
diff --git a/nixos/modules/security/pam/modules/google-os-login.nix b/nixos/modules/security/pam/modules/google-os-login.nix
index 826ea6c7678b..754fdbd3fda4 100644
--- a/nixos/modules/security/pam/modules/google-os-login.nix
+++ b/nixos/modules/security/pam/modules/google-os-login.nix
@@ -1,16 +1,15 @@
-{ config, pkgs, lib, ... }:
-
-# TODO: move this to google-os-login
+{ config, pkgs, lib, utils, ... }:
 
 with lib;
 
 let
+  name = "googleOsLogin";
   pamCfg = config.security.pam;
-  cfg = pamCfg.modules.googleOsLogin;
+  modCfg = pamCfg.modules.${name};
 
-  moduleOptions = global: {
+  mkModuleOptions = global: {
     enableAccountVerification = mkOption {
-      default = if global then false else cfg.enableAccountVerification;
+      default = if global then false else modCfg.enableAccountVerification;
       type = types.bool;
       description = ''
         If true, will use the Google OS Login PAM modules
@@ -23,7 +22,7 @@ let
     };
 
     enableAuthentication = mkOption {
-      default = if global then false else cfg.enableAuthentication;
+      default = if global then false else modCfg.enableAuthentication;
       type = types.bool;
       description = ''
         If true, will use the <literal>pam_oslogin_login</literal>'s user
@@ -33,44 +32,34 @@ let
       '';
     };
   };
-in
-{
-  options = {
-    security.pam = {
-      services = mkOption {
-        type = with types; attrsOf (submodule
-          ({ config, ... }: {
-            options = {
-              modules.googleOsLogin = moduleOptions false;
-            };
 
-            config = {
-              account = mkIf config.modules.googleOsLogin.enableAccountVerification (mkDefault {
-                googleOsLoginDie = {
-                  control = { success = "ok"; ignore = "ignore"; default = "die"; };
-                  path = "${pkgs.google-compute-engine-oslogin}/lib/pam_oslogin_login.so";
-                  order = 10000;
-                };
-                googleOsLoginIgnore = {
-                  control = { success = "ok"; default = "ignore"; };
-                  path = "${pkgs.google-compute-engine-oslogin}/lib/pam_oslogin_admin.so";
-                  order = 10500;
-                };
-              });
+  path = "${pkgs.google-compute-engine-oslogin}/lib/pam_oslogin_login.so";
 
-              auth = mkDefault {
-                googleOsLogin = mkIf config.modules.googleOsLogin.enableAuthentication {
-                  control = { success = "done";  perm_denied = "bad";  default = "ignore"; };
-                  path = "${pkgs.google-compute-engine-oslogin}/lib/pam_oslogin_login.so";
-                  order = 10000;
-                };
-              };
-            };
-          })
-        );
-      };
+  mkAccountConfig = svcCfg: let cond = svcCfg.modules.${name}.enableAccountVerification; in {
+    "${name}Die" = mkIf cond {
+      inherit path;
+      control = { success = "ok"; ignore = "ignore"; default = "die"; };
+      order = 10000;
+    };
+    "${name}Ignore" = mkIf cond {
+      inherit path;
+      control = { success = "ok"; default = "ignore"; };
+      order = 10500;
+    };
+  };
 
-      modules.googleOsLogin = moduleOptions true;
+  mkAuthConfig = svcCfg: {
+    ${name} = mkIf svcCfg.modules.${name}.enableAuthentication {
+      inherit path;
+      control = { success = "done";  perm_denied = "bad";  default = "ignore"; };
+      order = 10000;
+    };
+  };
+in
+{
+  options = {
+    security.pam = utils.pam.mkPamModule {
+      inherit name mkModuleOptions mkAccountConfig mkAuthConfig;
     };
   };
 }
diff --git a/nixos/modules/security/pam/modules/kwallet.nix b/nixos/modules/security/pam/modules/kwallet.nix
index 6bdeeca4faaa..c1bdac8ef7f1 100644
--- a/nixos/modules/security/pam/modules/kwallet.nix
+++ b/nixos/modules/security/pam/modules/kwallet.nix
@@ -1,15 +1,15 @@
-{ config, pkgs, lib, ... }:
+{ config, pkgs, lib, utils, ... }:
 
 with lib;
 
 let
-  topCfg = config;
+  name = "kwallet";
   pamCfg = config.security.pam;
-  cfg = pamCfg.modules.kwallet;
+  modCfg = pamCfg.modules.${name};
 
-  moduleOptions = global: {
+  mkModuleOptions = global: {
     enable = mkOption {
-      default = if global then false else cfg.enable;
+      default = if global then false else modCfg.enable;
       type = types.bool;
       description = ''
         If enabled, pam_wallet will attempt to automatically unlock the user's
@@ -19,45 +19,35 @@ let
       '';
     };
   };
-in
-{
-  options = {
-    security.pam = {
-      services = mkOption {
-        type = with types; attrsOf (submodule
-          ({ config, ... }: {
-            options = {
-              modules.kwallet = moduleOptions false;
-            };
 
-            config = mkIf config.modules.kwallet.enable {
-              auth = mkDefault {
-                kwallet = {
-                  control = "optional";
-                  path = "${pkgs.plasma5.kwallet-pam}/lib/security/pam_kwallet5.so";
-                  args = [
-                    "kwalletd=${pkgs.kdeFrameworks.kwallet.bin}/bin/kwalletd5"
-                  ];
-                  order = 24000;
-                };
-              };
+  control = "optional";
+  path = "${pkgs.plasma5.kwallet-pam}/lib/security/pam_kwallet5.so";
 
-              session = mkDefault {
-                kwallet = {
-                  control = "optional";
-                  path = "${pkgs.plasma5.kwallet-pam}/lib/security/pam_kwallet5.so";
-                  args = [
-                    "kwalletd=${pkgs.kdeFrameworks.kwallet.bin}/bin/kwalletd5"
-                  ];
-                  order = 16000;
-                };
-              };
-            };
-          })
-        );
-      };
+  mkAuthConfig = svcCfg: {
+    ${name} = {
+      inherit control path;
+      args = [
+        "kwalletd=${pkgs.kdeFrameworks.kwallet.bin}/bin/kwalletd5"
+      ];
+      order = 24000;
+    };
+  };
 
-      modules.kwallet = moduleOptions true;
+  mkSessionConfig = svcCfg: {
+    ${name} = {
+      inherit control path;
+      args = [
+        "kwalletd=${pkgs.kdeFrameworks.kwallet.bin}/bin/kwalletd5"
+      ];
+      order = 16000;
+    };
+  };
+in
+{
+  options = {
+    security.pam = utils.pam.mkPamModule {
+      inherit name mkModuleOptions;
+      mkSvcConfigCondition = svcCfg: svcCfg.modules.${name}.enable;
     };
   };
 }
diff --git a/nixos/modules/security/pam/modules/limits.nix b/nixos/modules/security/pam/modules/limits.nix
index 2208db002e9a..428e40e248c8 100644
--- a/nixos/modules/security/pam/modules/limits.nix
+++ b/nixos/modules/security/pam/modules/limits.nix
@@ -1,10 +1,11 @@
-{ config, pkgs, lib, ... }:
+{ config, pkgs, lib, utils, ... }:
 
 with lib;
 
 let
+  name = "limits";
   pamCfg = config.security.pam;
-  cfg = pamCfg.modules.limits;
+  modCfg = pamCfg.modules.${name};
 
   limitSubmodule = {
     options = {
@@ -59,9 +60,9 @@ let
     };
   };
 
-  moduleOption = mkOption {
+  mkModuleOptions = global: mkOption {
     type = with types; attrsOf (submodule limitSubmodule);
-    default = {};
+    default = if global then {} else modCfg;
     description = ''
       Define resource limits that should apply to users or groups.
       Each item in the list should be an attribute set with a
@@ -80,36 +81,21 @@ let
     (concatMapStringsSep "\n" ({ domain, type, item, value }:
       "${domain} ${type} ${item} ${toString value}")
     (attrValues limits));
+
+  mkSessionConfig = svcCfg: {
+    ${name} = {
+      control = "required";
+      path = "${pkgs.pam}/lib/security/pam_limits.so";
+      args = [ "conf=${makeLimitsConf svcCfg.modules.${name}}" ];
+      order = 13000;
+    };
+  };
 in
 {
   options = {
-    security.pam = {
-      services = mkOption {
-        type = with types; attrsOf (submodule
-          ({ config, ... }: {
-            options = {
-              modules.limits = moduleOption;
-            };
-
-            config = {
-              modules.limits = mkDefault cfg;
-
-              session = mkDefault {
-                limits = mkIf (config.modules.limits != []) {
-                  control = "required";
-                  path = "${pkgs.pam}/lib/security/pam_limits.so";
-                  args = [
-                    "conf=${makeLimitsConf config.modules.limits}"
-                  ];
-                  order = 13000;
-                };
-              };
-            };
-          })
-        );
-      };
-
-      modules.limits = moduleOption;
+    security.pam = utils.pam.mkPamModule {
+      inherit name mkModuleOptions mkSessionConfig;
+      mkSvcConfigCondition = svcCfg: svcCfg.modules.${name} != {};
     };
   };
 }
diff --git a/nixos/modules/security/pam/modules/make-home-dir.nix b/nixos/modules/security/pam/modules/make-home-dir.nix
index bb1e7883d4aa..6586fa6269fc 100644
--- a/nixos/modules/security/pam/modules/make-home-dir.nix
+++ b/nixos/modules/security/pam/modules/make-home-dir.nix
@@ -1,14 +1,15 @@
-{ config, pkgs, lib, ... }:
+{ config, pkgs, lib, utils, ... }:
 
 with lib;
 
 let
+  name = "makeHomeDir";
   pamCfg = config.security.pam;
-  cfg = pamCfg.modules.makeHomeDir;
+  modCfg = pamCfg.modules.${name};
 
-  moduleOptions = global: {
+  mkModuleOptions = global: {
     enable = mkOption {
-      default = if global then false else cfg.enable;
+      default = if global then false else modCfg.enable;
       type = types.bool;
       description = ''
         Whether to try to create home directories for users
@@ -19,7 +20,7 @@ let
 
     skelDirectory = mkOption {
       type = types.str;
-      default = if global then "/var/empty" else cfg.skelDirectory;
+      default = if global then "/var/empty" else modCfg.skelDirectory;
       example =  "/etc/skel";
       description = ''
         Path to skeleton directory whose contents are copied to home
@@ -27,36 +28,25 @@ let
       '';
     };
   };
+
+  mkSessionConfig = svcCfg: {
+    ${name} = {
+      control = "required";
+      path = "${pkgs.pam}/lib/security/pam_mkhomedir.so";
+      args = [
+        "silent"
+        "skel=${svcCfg.modules.${name}.skelDirectory}"
+        "umask=0022"
+      ];
+      order = 3000;
+    };
+  };
 in
 {
   options = {
-    security.pam = {
-      services = mkOption {
-        type = with types; attrsOf (submodule
-          ({ config, ... }: {
-            options = {
-              modules.makeHomeDir = moduleOptions false;
-            };
-
-            config = mkIf config.modules.makeHomeDir.enable {
-              session = mkDefault {
-                makeHomeDir = {
-                  control = "required";
-                  path = "${pkgs.pam}/lib/security/pam_mkhomedir.so";
-                  args = [
-                    "silent"
-                    "skel=${config.modules.makeHomeDir.skelDirectory}"
-                    "umask=0022"
-                  ];
-                  order = 3000;
-                };
-              };
-            };
-          })
-        );
-      };
-
-      modules.makeHomeDir = moduleOptions true;
+    security.pam = utils.pam.mkPamModule {
+      inherit name mkModuleOptions;
+      mkSvcConfigCondition = svcCfg: svcCfg.modules.${name}.enable;
     };
   };
 }
diff --git a/nixos/modules/security/pam/modules/motd.nix b/nixos/modules/security/pam/modules/motd.nix
index 60d75e0d1575..cad513b3fd63 100644
--- a/nixos/modules/security/pam/modules/motd.nix
+++ b/nixos/modules/security/pam/modules/motd.nix
@@ -1,51 +1,41 @@
-{ config, pkgs, lib, ... }:
+{ config, pkgs, lib, utils, ... }:
 
 with lib;
 
 let
-  topCfg = config;
+  name = "motd";
   pamCfg = config.security.pam;
-  cfg = pamCfg.modules.motd;
+  modCfg = pamCfg.modules.${name};
 
-  moduleOptions = global: {
+  mkModuleOptions = global: {
     enable = mkOption {
-      default = if global then false else cfg.enable;
+      default = if global then false else modCfg.enable;
       type = types.bool;
       description = "Whether to show the message of the day.";
     };
 
     motdFile = mkOption {
       type = types.path;
-      default = pkgs.writeText "motd" config.users.motd;
+      default = if global then (pkgs.writeText "motd" config.users.motd) else modCfg.motdFile;
       description = "The path to the motd file.";
     };
   };
+
+  mkSessionConfig = svcCfg: {
+    ${name} = {
+      control = "optional";
+      path = "${pkgs.pam}/lib/security/pam_motd.so";
+      args = [ "motd=${svcCfg.modules.${name}.motdFile}" ];
+      order = 14000;
+    };
+  };
+
 in
 {
   options = {
-    security.pam = {
-      services = mkOption {
-        type = with types; attrsOf (submodule
-          ({ config, ... }: {
-            options = {
-              modules.motd = moduleOptions false;
-            };
-
-            config = mkIf (config.modules.motd.enable && topCfg.users.motd != null) {
-              session = mkDefault {
-                motd = {
-                  control = "optional";
-                  path = "${pkgs.pam}/lib/security/pam_motd.so";
-                  args = [ "motd=${config.motdFile}" ];
-                  order = 14000;
-                };
-              };
-            };
-          })
-        );
-      };
-
-      modules.motd = moduleOptions true;
+    security.pam = utils.pam.mkPamModule {
+      inherit name mkModuleOptions mkSessionConfig;
+      mkSvcConfigCondition = svcCfg: svcCfg.modules.${name}.enable && (config.users.motd != null);
     };
 
     users.motd = mkOption {
diff --git a/nixos/modules/security/pam/modules/oath.nix b/nixos/modules/security/pam/modules/oath.nix
index 36d057a1db19..040b5b723024 100644
--- a/nixos/modules/security/pam/modules/oath.nix
+++ b/nixos/modules/security/pam/modules/oath.nix
@@ -1,17 +1,16 @@
-{ config, pkgs, lib, ... }:
+{ config, pkgs, lib, utils, ... }:
 
 with lib;
 
 let
+  name = "oath";
   pamCfg = config.security.pam;
-  cfg = pamCfg.modules.oath;
+  modCfg = pamCfg.modules.${name};
 
-  anyEnable = any (attrByPath [ "modules" "oath" "enable" ] false) (attrValues pamCfg.services);
-
-  moduleOptions = global: {
+  mkModuleOptions = global: {
     enable = mkOption {
       type = types.bool;
-      default = if global then false else cfg.enable;
+      default = if global then false else modCfg.enable;
       description = ''
         Enable the OATH (one-time password) PAM module.
       '';
@@ -19,7 +18,7 @@ let
 
     digits = mkOption {
       type = types.enum [ 6 7 8 ];
-      default = if global then 6 else cfg.digits;
+      default = if global then 6 else modCfg.digits;
       description = ''
         Specify the length of the one-time password in number of
         digits.
@@ -28,7 +27,7 @@ let
 
     window = mkOption {
       type = types.int;
-      default = if global then 5 else cfg.window;
+      default = if global then 5 else modCfg.window;
       description = ''
         Specify the number of one-time passwords to check in order
         to accommodate for situations where the system and the
@@ -39,47 +38,36 @@ let
 
     usersFile = mkOption {
       type = types.path;
-      default = if global then "/etc/users.oath" else cfg.usersFile;
+      default = if global then "/etc/users.oath" else modCfg.usersFile;
       description = ''
         Set the path to file where the user's credentials are
         stored. This file must not be world readable!
       '';
     };
   };
+
+  mkAuthConfig = svcCfg: {
+    ${name} = {
+      control = "requisite";
+      path = "${pkgs.oathToolkit}/lib/security/pam_oath.so";
+      args = [
+        "window=${toString config.modules.oath.window}"
+        "usersfile=${toString config.modules.oath.usersFile}"
+        "digits=${toString config.modules.oath.digits}"
+      ];
+      order = 19000;
+    };
+  };
 in
 {
   options = {
-    security.pam = {
-      services = mkOption {
-        type = with types; attrsOf (submodule
-          ({ config, ... }: {
-            options = {
-              modules.oath = moduleOptions false;
-            };
-
-            config = mkIf config.modules.oath.enable {
-              auth = mkDefault {
-                oath = {
-                  control = "requisite";
-                  path = "${pkgs.oathToolkit}/lib/security/pam_oath.so";
-                  args = [
-                    "window=${toString config.modules.oath.window}"
-                    "usersfile=${toString config.modules.oath.usersFile}"
-                    "digits=${toString config.modules.oath.digits}"
-                  ];
-                  order = 19000;
-                };
-              };
-            };
-          })
-        );
-      };
-
-      modules.oath = moduleOptions true;
+    security.pam = utils.pam.mkPamModule {
+      inherit name mkModuleOptions;
+      mkSvcConfigCondition = svcCfg: svcCfg.modules.${name}.enable;
     };
   };
 
-  config = mkIf (cfg.enable || anyEnable) {
+  config = mkIf (modCfg.enable || (utils.pam.anyEnable pamCfg name)) {
     environment.systemPackages = [ pkgs.oathToolkit ];
   };
 }
diff --git a/nixos/modules/security/pam/modules/otpw.nix b/nixos/modules/security/pam/modules/otpw.nix
index 4a11b7c9d100..7485be768a2a 100644
--- a/nixos/modules/security/pam/modules/otpw.nix
+++ b/nixos/modules/security/pam/modules/otpw.nix
@@ -1,16 +1,15 @@
-{ config, pkgs, lib, ... }:
+{ config, pkgs, lib, utils, ... }:
 
 with lib;
 
 let
+  name = "otpw";
   pamCfg = config.security.pam;
-  cfg = pamCfg.modules.otpw;
+  modCfg = pamCfg.modules.${name};
 
-  anyEnable = any (attrByPath [ "modules" "otpw" "enable" ] false) (attrValues pamCfg.services);
-
-  moduleOptions = global: {
+  mkModuleOptions = global: {
     enable = mkOption {
-      default = if global then false else cfg.enable;
+      default = if global then false else modCfg.enable;
       type = types.bool;
       description = ''
         Whether to enable the OTPW (one-time password) PAM module.
@@ -19,43 +18,34 @@ let
       '';
     };
   };
-in
-{
-  options = {
-    security.pam = {
-      services = mkOption {
-        type = with types; attrsOf (submodule
-          ({ config, ... }: {
-            options = {
-              modules.otpw = moduleOptions false;
-            };
 
-            config = mkIf config.modules.otpw.enable {
-              auth = mkDefault {
-                otpw = {
-                  control = "sufficient";
-                  path = "${pkgs.otpw}/lib/security/pam_otpw.so";
-                  order = 31000;
-                };
-              };
+  path = "${pkgs.otpw}/lib/security/pam_otpw.so";
 
-              session = mkDefault {
-                otpw = {
-                  control = "optional";
-                  path = "${pkgs.otpw}/lib/security/pam_otpw.so";
-                  order = 10000;
-                };
-              };
-            };
-          })
-        );
-      };
+  mkAuthConfig = svcCfg: {
+    ${name} = {
+      inherit path;
+      control = "sufficient";
+      order = 31000;
+    };
+  };
 
-      modules.otpw = moduleOptions true;
+  mkSessionConfig = svcCfg: {
+    ${name} = {
+      inherit path;
+      control = "optional";
+      order = 10000;
+    };
+  };
+in
+{
+  options = {
+    security.pam = utils.pam.mkPamModule {
+      inherit name mkModuleOptions mkAuthConfig mkSessionConfig;
+      mkSvcConfigCondition = svcCfg: svcCfg.modules.${name}.enable;
     };
   };
 
-  config = mkIf (cfg.enable || anyEnable) {
+  config = mkIf (modCfg.enable || (utils.pam.anyEnable pamCfg name)) {
     environment.systemPackages = [ pkgs.otpw ];
   };
 }
diff --git a/nixos/modules/security/pam/modules/p11.nix b/nixos/modules/security/pam/modules/p11.nix
index c864eca01cee..bf7e155a163a 100644
--- a/nixos/modules/security/pam/modules/p11.nix
+++ b/nixos/modules/security/pam/modules/p11.nix
@@ -3,14 +3,13 @@
 with lib;
 
 let
+  name = "p11";
   pamCfg = config.security.pam;
-  cfg = pamCfg.modules.p11;
+  modCfg = pamCfg.modules.${name};
 
-  anyEnable = any (attrByPath [ "modules" "p11" "enable" ] false) (attrValues pamCfg.services);
-
-  moduleOptions = global: {
+  mkModuleOptions = global: {
     enable = mkOption {
-      default = if global then false else cfg.enable;
+      default = if global then false else modCfg.enable;
       type = types.bool;
       description = ''
         Enables P11 PAM (<literal>pam_p11</literal>) module.
@@ -23,7 +22,7 @@ let
     };
 
     control = mkOption {
-      default = if global then "sufficient" else cfg.control;
+      default = if global then "sufficient" else modCfg.control;
       type = utils.pam.controlType;
       description = ''
         This option sets pam "control".
@@ -40,36 +39,25 @@ let
       '';
     };
   };
+
+  mkAuthConfig = svcCfg: {
+    ${name} = {
+      inherit (svcCfg.modules.p11) control;
+      path = "${pkgs.pam_p11}/lib/security/pam_p11.so";
+      args = [ "${pkgs.opensc}/lib/opensc-pkcs11.so" ];
+      order = 16000;
+    };
+  };
 in
 {
   options = {
-    security.pam = {
-      services = mkOption {
-        type = with types; attrsOf (submodule
-          ({ config, ... }: {
-            options = {
-              modules.p11 = moduleOptions false;
-            };
-
-            config = mkIf config.modules.p11.enable {
-              auth = mkDefault {
-                p11 = {
-                  inherit (configmodules.p11) control;
-                  path = "${pkgs.pam_p11}/lib/security/pam_p11.so";
-                  args = [ "${pkgs.opensc}/lib/opensc-pkcs11.so" ];
-                  order = 16000;
-                };
-              };
-            };
-          })
-        );
-      };
-
-      modules.p11 = moduleOptions true;
+    security.pam = utils.pam.mkPamModule {
+      inherit name mkModuleOptions mkAuthConfig;
+      mkSvcConfigCondition = svcCfg: svcCfg.modules.${name}.enable;
     };
   };
 
-  config = mkIf (cfg.enable || anyEnable) {
+  config = mkIf (modCfg.enable || (utils.pam.anyEnable pamCfg name)) {
     environment.systemPackages = [ pkgs.pam_p11 ];
   };
 }
diff --git a/nixos/modules/security/pam/modules/pam_mount.nix b/nixos/modules/security/pam/modules/pam_mount.nix
index dacec3a4074c..d834ac643ddb 100644
--- a/nixos/modules/security/pam/modules/pam_mount.nix
+++ b/nixos/modules/security/pam/modules/pam_mount.nix
@@ -1,78 +1,66 @@
-{ config, pkgs, lib, ... }:
+{ config, pkgs, lib, utils, ... }:
 
 with lib;
 
 let
+  name = "pam_mount";
   pamCfg = config.security.pam;
-  cfg = pamCfg.modules.pam_mount;
+  modCfg = pamCfg.modules.${name};
 
-  anyEnable = any (attrByPath [ "modules" "pam_mount" "enable" ] false) (attrValues pamCfg.services);
-
-  moduleOptions = global: {
+  mkModuleOptions = global: {
     enable = mkOption {
       type = types.bool;
-      default = if global then false else cfg.enable;
+      default = if global then false else modCfg.enable;
       description = ''
         Enable PAM mount system to mount fileystems on user login.
       '';
     };
 
-    extraVolumes = mkOption {
+    # Extra volumes can only be defined globally
+    extraVolumes = if global then (mkOption {
       type = types.listOf types.str;
-      default = if global then [] else cfg.extraVolumes;
+      default = [];
       description = ''
         List of volume definitions for pam_mount.
         For more information, visit <link
         xlink:href="http://pam-mount.sourceforge.net/pam_mount.conf.5.html" />.
       '';
-    };
+    }) else {};
   };
-in
-{
-  options = {
-    security.pam = {
-      services = mkOption {
-        type = with types; attrsOf (submodule
-          ({ config, ... }: {
-            options = {
-              # Extra volumes can only be defined globally
-              modules.pam_mount = removeAttrs (moduleOptions false) [ "extraVolumes" ];
-            };
 
-            config = mkIf config.modules.pam_mount.enable {
-              auth = mkDefault {
-                pam_mount = {
-                  control = "optional";
-                  path = "${pkgs.pam_mount}/lib/security/pam_mount.so";
-                  order = 23000;
-                };
-              };
+  control = "optional";
+  path = "${pkgs.pam_mount}/lib/security/pam_mount.so";
 
-              password = mkDefault {
-                pam_mount = {
-                  control = "optional";
-                  path = "${pkgs.pam_mount}/lib/security/pam_mount.so";
-                  order = 3000;
-                };
-              };
+  mkAuthConfig = svcCfg: {
+    ${name} = {
+      inherit control path;
+      order = 23000;
+    };
+  };
 
-              session = mkDefault {
-                pam_mount = {
-                  control = "optional";
-                  path = "${pkgs.pam_mount}/lib/security/pam_mount.so";
-                  order = 6000;
-                };
-              };
-            };
-          })
-        );
-      };
+  mkPasswordConfig = svcCfg: {
+    ${name} = {
+      inherit control path;
+      order = 3000;
+    };
+  };
 
-      modules.pam_mount = moduleOptions true;
+  mkSessionConfig = svcCfg: {
+    ${name} = {
+      inherit control path;
+      order = 6000;
+    };
+  };
+in
+{
+  options = {
+    security.pam = utils.pam.mkPamModule {
+      inherit name mkModuleOptions mkAuthConfig mkPasswordConfig mkSessionConfig;
+      mkSvcConfigCondition = svcCfg: svcCfg.modules.${name}.enable;
     };
   };
 
-  config = mkIf (cfg.enable || anyEnable) {
+  config = mkIf (modCfg.enable || (utils.pam.anyEnable pamCfg name)) {
     environment.systemPackages = [ pkgs.pam_mount ];
     environment.etc."security/pam_mount.conf.xml" = {
       source =
@@ -100,7 +88,7 @@ in
           <pmvarrun>${pkgs.pam_mount}/bin/pmvarrun -u %(USER) -o %(OPERATION)</pmvarrun>
 
           ${concatStrings (map userVolumeEntry (attrValues extraUserVolumes))}
-          ${concatStringsSep "\n" cfg.extraVolumes}
+          ${concatStringsSep "\n" modCfg.extraVolumes}
           </pam_mount>
         '';
     };
diff --git a/nixos/modules/security/pam/modules/ssh-agent.nix b/nixos/modules/security/pam/modules/ssh-agent.nix
index b865ae548399..66a35e7e14b3 100644
--- a/nixos/modules/security/pam/modules/ssh-agent.nix
+++ b/nixos/modules/security/pam/modules/ssh-agent.nix
@@ -1,15 +1,15 @@
-{ config, pkgs, lib, ... }:
+{ config, pkgs, lib, utils, ... }:
 
 with lib;
 
 let
-  topCfg = config;
+  name = "sshAgent";
   pamCfg = config.security.pam;
-  cfg = pamCfg.modules.sshAgent;
+  modCfg = pamCfg.modules.${name};
 
-  moduleOptions = global: {
+  mkModuleOptions = global: {
     enable = mkOption {
-      default = if global then false else cfg.enable;
+      default = if global then false else modCfg.enable;
       type = types.bool;
       description = ''
         Enable sudo logins if the user's SSH agent provides a key
@@ -19,34 +19,23 @@ let
       '';
     };
   };
+
+  mkAuthConfig = svcCfg: {
+    ${name} = {
+      control = "sufficient";
+      path = "${pkgs.pam_ssh_agent_auth}/libexec/pam_ssh_agent_auth.so";
+      args = [
+        "file=${concatStringsSep ":" config.services.openssh.authorizedKeysFiles}"
+      ];
+      order = 14000;
+    };
+  };
 in
 {
   options = {
-    security.pam = {
-      services = mkOption {
-        type = with types; attrsOf (submodule
-          ({ config, ... }: {
-            options = {
-              modules.sshAgent = moduleOptions false;
-            };
-
-            config = mkIf config.modules.sshAgent.enable {
-              auth = mkDefault {
-                sshAgent = {
-                  control = "sufficient";
-                  path = "${pkgs.pam_ssh_agent_auth}/libexec/pam_ssh_agent_auth.so";
-                  args = [
-                    "file=${lib.concatStringsSep ":" topCfg.services.openssh.authorizedKeysFiles}"
-                  ];
-                  order = 14000;
-                };
-              };
-            };
-          })
-        );
-      };
-
-      modules.sshAgent = moduleOptions true;
+    security.pam = utils.pam.mkPamModule {
+      inherit name mkModuleOptions mkAuthConfig;
+      mkSvcConfigCondition = svcCfg: svcCfg.modules.${name}.enable;
     };
   };
 }
diff --git a/nixos/modules/security/pam/modules/u2f.nix b/nixos/modules/security/pam/modules/u2f.nix
index d73e59e594e1..45d7d3def1c4 100644
--- a/nixos/modules/security/pam/modules/u2f.nix
+++ b/nixos/modules/security/pam/modules/u2f.nix
@@ -3,14 +3,13 @@
 with lib;
 
 let
+  name = "u2f";
   pamCfg = config.security.pam;
-  cfg = pamCfg.modules.u2f;
+  modCfg = pamCfg.modules.${name};
 
-  anyEnable = any (attrByPath [ "modules" "u2f" "enable" ] false) (attrValues pamCfg.services);
-
-  moduleOptions = global: {
+  mkModuleOptions = global: {
     enable = mkOption {
-      default = if global then false else cfg.enable;
+      default = if global then false else modCfg.enable;
       type = types.bool;
       description = ''
         Enables U2F PAM (<literal>pam-u2f</literal>) module.
@@ -28,7 +27,7 @@ let
     };
 
     authFile = mkOption {
-      default = if global then null else cfg.authFile;
+      default = if global then null else modCfg.authFile;
       type = with types; nullOr path;
       description = ''
         By default <literal>pam-u2f</literal> module reads the keys from
@@ -47,7 +46,7 @@ let
     };
 
     appId = mkOption {
-      default = if global then null else cfg.appId;
+      default = if global then null else modCfg.appId;
       type = with types; nullOr str;
       description = ''
         By default <literal>pam-u2f</literal> module sets the application
@@ -61,7 +60,7 @@ let
     };
 
     control = mkOption {
-      default = if global then "sufficient" else cfg.control;
+      default = if global then "sufficient" else modCfg.control;
       type = utils.pam.controlType;
       description = ''
         This option sets pam "control".
@@ -77,7 +76,7 @@ let
     };
 
     debug = mkOption {
-      default = if global then false else cfg.debug;
+      default = if global then false else modCfg.debug;
       type = types.bool;
       description = ''
         Debug output to stderr.
@@ -85,7 +84,7 @@ let
     };
 
     interactive = mkOption {
-      default = if global then false else cfg.interactive;
+      default = if global then false else modCfg.interactive;
       type = types.bool;
       description = ''
         Set to prompt a message and wait before testing the presence of a U2F device.
@@ -94,7 +93,7 @@ let
     };
 
     cue = mkOption {
-      default = if global then false else cfg.cue;
+      default = if global then false else modCfg.cue;
       type = types.bool;
       description = ''
         By default <literal>pam-u2f</literal> module does not inform user
@@ -105,42 +104,31 @@ let
       '';
     };
   };
+
+  mkAuthConfig = svcCfg: {
+    ${name} = {
+      inherit (svcCfg.modules.${name}) control;
+      path = "${pkgs.pam_u2f}/lib/security/pam_u2f.so";
+      args = flatten [
+        (optional svcCfg.modules.${name}.debug "debug")
+        (optional (svcCfg.modules.${name}.authFile != null) "authFile=${svcCfg.modules.${name}.authFile}")
+        (optional svcCfg.modules.${name}.interactive "interactive")
+        (optional svcCfg.modules.${name}.cue "cue")
+        (optional (svcCfg.modules.${name}.appId != null) "appid=${svcCfg.modules.${name}.appId}")
+      ];
+      order = 17000;
+    };
+  };
 in
 {
   options = {
-    security.pam = {
-      services = mkOption {
-        type = with types; attrsOf (submodule
-          ({ config, ... }: {
-            options = {
-              modules.u2f = moduleOptions false;
-            };
-
-            config = mkIf config.modules.u2f.enable {
-              auth = mkDefault {
-                u2f = {
-                  inherit (config.modules.u2f) control;
-                  path = "${pkgs.pam_u2f}/lib/security/pam_u2f.so";
-                  args = flatten [
-                    (optional config.modules.u2f.debug "debug")
-                    (optional (config.modules.u2f.authFile != null) "authFile=${config.modules.u2f.authFile}")
-                    (optional config.modules.u2f.interactive "interactive")
-                    (optional config.modules.u2f.cue "cue")
-                    (optional (config.modules.u2f.appId != null) "appid=${config.modules.u2f.appId}")
-                  ];
-                  order = 17000;
-                };
-              };
-            };
-          })
-        );
-      };
-
-      modules.u2f = moduleOptions true;
+    security.pam = utils.pam.mkPamModule {
+      inherit name mkModuleOptions;
+      mkSvcConfigCondition = svcCfg: svcCfg.modules.${name}.enable;
     };
   };
 
-  config = mkIf (cfg.enable || anyEnable) {
+  config = mkIf (modCfg.enable || (utils.pam.anyEnable pamCfg name)) {
     environment.systemPackages = [ pkgs.pam_u2f ];
   };
 }
diff --git a/nixos/modules/security/pam/modules/unix.nix b/nixos/modules/security/pam/modules/unix.nix
index 0bfa6be4244b..c5ffc89c0a53 100644
--- a/nixos/modules/security/pam/modules/unix.nix
+++ b/nixos/modules/security/pam/modules/unix.nix
@@ -1,15 +1,15 @@
-{ config, pkgs, lib, ... }:
+{ config, pkgs, lib, utils, ... }:
 
 with lib;
 
 let
-  topCfg = config;
+  name = "unix";
   pamCfg = config.security.pam;
-  cfg = pamCfg.modules.unix;
+  modCfg = pamCfg.modules.${name};
 
-  moduleOptions = global: {
+  mkModuleOptions = global: {
     enableAuth = mkOption {
-      default = if global then true else cfg.enableAuth;
+      default = if global then true else modCfg.enableAuth;
       type = types.bool;
       description = ''
         Whether users can log in with passwords defined in
@@ -18,7 +18,7 @@ let
     };
 
     allowNullPassword = mkOption {
-      default = if global then false else cfg.allowNullPassword;
+      default = if global then false else modCfg.allowNullPassword;
       type = types.bool;
       description = ''
         Whether to allow logging into accounts that have no password
@@ -33,7 +33,7 @@ let
     };
 
     nodelay = mkOption {
-      default = if global then false else cfg.nodelay;
+      default = if global then false else modCfg.nodelay;
       type = types.bool;
       description = ''
         Whether the delay after typing a wrong password should be disabled.
@@ -41,7 +41,7 @@ let
     };
 
     debug = mkOption {
-      default = if global then false else cfg.debug;
+      default = if global then false else modCfg.debug;
       type = types.bool;
       description = ''
         Whether to enable the "debug" option of the pam_unix.so module.
@@ -55,88 +55,77 @@ let
   # prompts the user for password so we run it once with 'required' at an
   # earlier point and it will run again with 'sufficient' further down.
   # We use try_first_pass the second time to avoid prompting password twice
-  /*needRequired = moduleCfg: moduleCfg.ecryptfs.enable
-                         || moduleCfg.mount.enable
-                         || moduleCfg.kwallet.enable
-                         || moduleCfg.gnomeKeyring.enable
-                         || moduleCfg.googleAuthenticator.enable
-                         || moduleCfg.gnupg.enable
-                         || moduleCfg.duoSecurity.enable;*/
-  needRequired = _: false;
-in
-{
-  options = {
-    security.pam = {
-      services = mkOption {
-        type = with types; attrsOf (submodule
-          ({ config, ... }: {
-            options = {
-              modules.unix = moduleOptions false;
-            };
+  needRequired = modulesCfg: modulesCfg.ecryptfs.enable
+                          || modulesCfg.pam_mount.enable
+                          || modulesCfg.kwallet.enable
+                          || modulesCfg.gnome-keyring.enable
+                          || modulesCfg.googleAuthenticator.enable
+                          || modulesCfg.gnupg.enable
+                          || modulesCfg.duosec.enable;
 
-            config = {
-              account = mkDefault {
-                unix = {
-                  control = "required";
-                  path = "pam_unix.so";
-                  args = optional config.modules.unix.debug "debug";
-                  order = 1000;
-                };
-              };
+  mkAuthConfig = svcCfg: let cond = svcCfg.modules.${name}.enableAuth; in {
+    "${name}Required" = mkIf (cond && (needRequired svcCfg.modules)) {
+      control = "required";
+      path = "pam_unix.so";
+      args = flatten [
+        (optional svcCfg.modules.${name}.allowNullPassword "nullok")
+        (optionalString svcCfg.modules.${name}.nodelay "nodelay")
+        "likeauth"
+        (optional svcCfg.modules.${name}.debug "debug")
+      ];
+      order = 21000;
+    };
 
-              auth = mkIf config.modules.unix.enableAuth (mkDefault {
-                unixRequired = mkIf (needRequired config.modules) {
-                  control = "required";
-                  path = "pam_unix.so";
-                  args = flatten [
-                    (optional config.modules.unix.allowNullPassword "nullok")
-                    (optionalString config.modules.unix.nodelay "nodelay")
-                    "likeauth"
-                    (optional config.modules.unix.debug "debug")
-                  ];
-                  order = 21000;
-                };
-                unix = {
-                  control = "sufficient";
-                  path = "pam_unix.so";
-                  args = flatten [
-                    (optional config.modules.unix.allowNullPassword "nullok")
-                    (optional config.modules.unix.nodelay "nodelay")
-                    "likeauth"
-                    "try_first_pass"
-                    (optional config.modules.unix.debug "debug")
-                  ];
-                  order = 30000;
-                };
-              });
+    ${name} = mkIf cond {
+      control = "sufficient";
+      path = "pam_unix.so";
+      args = flatten [
+        (optional svcCfg.modules.${name}.allowNullPassword "nullok")
+        (optional svcCfg.modules.${name}.nodelay "nodelay")
+        "likeauth"
+        "try_first_pass"
+        (optional svcCfg.modules.${name}.debug "debug")
+      ];
+      order = 30000;
+    };
+  };
 
-              password = mkDefault {
-                unix = {
-                  control = "sufficient";
-                  path = "pam_unix.so";
-                  args = flatten [
-                    "nullok"
-                    "sha512"
-                    (optional config.modules.unix.debug "debug")
-                  ];
-                  order = 1000;
-                };
-              };
+  mkAccountConfig = svcCfg: {
+    ${name} = {
+      control = "required";
+      path = "pam_unix.so";
+      args = optional svcCfg.modules.${name}.debug "debug";
+      order = 1000;
+    };
+  };
 
-              session = mkDefault {
-                unix = {
-                  control = "required";
-                  path = "pam_unix.so";
-                  args = optional config.modules.unix.debug "debug";
-                  order = 1000;
-                };
-              };
-            };
-          })
-        );
-      };
+  mkPasswordConfig = svcCfg: {
+    ${name} = {
+      control = "sufficient";
+      path = "pam_unix.so";
+      args = flatten [
+        "nullok"
+        "sha512"
+        (optional svcCfg.modules.${name}.debug "debug")
+      ];
+      order = 1000;
+    };
+  };
 
-      modules.unix = moduleOptions true;
+  mkSessionConfig = svcCfg: {
+    ${name} = {
+      control = "required";
+      path = "pam_unix.so";
+      args = optional svcCfg.modules.${name}.debug "debug";
+      order = 1000;
+    };
+  };
+in
+{
+  options = {
+    security.pam = utils.pam.mkPamModule {
+      inherit name mkModuleOptions
+              mkAccountConfig mkAuthConfig mkPasswordConfig mkSessionConfig;
     };
   };
 }
diff --git a/nixos/modules/security/pam/modules/usb.nix b/nixos/modules/security/pam/modules/usb.nix
index 764243036aac..495290efae74 100644
--- a/nixos/modules/security/pam/modules/usb.nix
+++ b/nixos/modules/security/pam/modules/usb.nix
@@ -1,17 +1,16 @@
-{ config, pkgs, lib, ... }:
+{ config, pkgs, lib, utils, ... }:
 
 with lib;
 
 let
+  name = "usb";
   pamCfg = config.security.pam;
-  cfg = pamCfg.modules.usb;
+  modCfg = pamCfg.modules.${name};
 
-  anyEnable = any (attrByPath [ "modules" "usb" "enable" ] false) (attrValues pamCfg.services);
-
-  moduleOptions = global: {
+  mkModuleOptions = global: {
     enable = mkOption {
       type = types.bool;
-      default = if global then false else cfg.enable;
+      default = if global then false else modCfg.enable;
       description = ''
         Enable USB login for all login systems that support it. For more
         information, visit <link
@@ -19,35 +18,24 @@ let
       '';
     };
   };
+
+  mkAuthConfig = svcCfg: {
+    ${name} = {
+      control = "sufficient";
+      path = "${pkgs.pam_usb}/lib/security/pam_usb.so";
+      order = 18000;
+    };
+  };
 in
 {
   options = {
-    security.pam = {
-      services = mkOption {
-        type = with types; attrsOf (submodule
-          ({ config, ... }: {
-            options = {
-              modules.usb = moduleOptions false;
-            };
-
-            config = mkIf config.modules.usb.enable {
-              auth = mkDefault {
-                usb = {
-                  control = "sufficient";
-                  path = "${pkgs.pam_usb}/lib/security/pam_usb.so";
-                  order = 18000;
-                };
-              };
-            };
-          })
-        );
-      };
-
-      modules.usb = moduleOptions true;
+    security.pam = utils.pam.mkPamModule {
+      inherit name mkModuleOptions mkAuthConfig;
+      mkSvcConfigCondition = svcCfg: svcCfg.modules.${name}.enable;
     };
   };
 
-  config = mkIf (cfg.enable || anyEnable) {
+  config = mkIf (modCfg.enable || (utils.pam.anyEnable pamCfg name)) {
     # Make sure pmount and pumount are setuid wrapped.
     security.wrappers = {
       pmount.source = "${pkgs.pmount.out}/bin/pmount";
diff --git a/nixos/modules/security/pam/modules/yubico.nix b/nixos/modules/security/pam/modules/yubico.nix
index 78dc341a446a..bc6873c75cae 100644
--- a/nixos/modules/security/pam/modules/yubico.nix
+++ b/nixos/modules/security/pam/modules/yubico.nix
@@ -3,12 +3,13 @@
 with lib;
 
 let
+  name = "yubico";
   pamCfg = config.security.pam;
-  cfg = pamCfg.modules.yubico;
+  modCfg = pamCfg.modules.${name};
 
-  moduleOptions = global: {
+  mkModuleOptions = global: {
     enable = mkOption {
-      default = if global then false else cfg.enable;
+      default = if global then false else modCfg.enable;
       type = types.bool;
       description = ''
         Enables Yubico PAM (<literal>yubico-pam</literal>) module.
@@ -22,7 +23,7 @@ let
       '';
     };
     control = mkOption {
-      default = if global then "sufficient" else cfg.control;
+      default = if global then "sufficient" else modCfg.control;
       type = utils.pam.controlType;
       description = ''
         This option sets pam "control".
@@ -38,19 +39,19 @@ let
     };
     id = mkOption {
       default = null;
-      example = if global then 42 else cfg.id;
+      example = 42;
       type = with types; nullOr int;
       description = "client id";
     };
     debug = mkOption {
-      default = if global then false else cfg.debug;
+      default = if global then false else modCfg.debug;
       type = types.bool;
       description = ''
         Debug output to stderr.
       '';
     };
     mode = mkOption {
-      default = if global then "client" else cfg.mode;
+      default = if global then "client" else modCfg.mode;
       type = types.enum [ "client" "challenge-response" ];
       description = ''
         Mode of operation.
@@ -64,35 +65,24 @@ let
       '';
     };
   };
+
+  mkAuthConfig = svcCfg: {
+    ${name} = {
+      inherit (svcCfg.modules.${name}) control;
+      path = "${pkgs.yubico-pam}/lib/security/pam_yubico.so";
+      args = flatten [
+        "mode=${toString svcCfg.modules.${name}.mode}"
+        (optional (svcCfg.modules.${name}.mode == "client") "id=${toString svcCfg.modules.${name}.id}")
+        (optional svcCfg.modules.${name}.debug "debug")
+      ];
+    };
+  };
 in
 {
   options = {
-    security.pam = {
-      services = mkOption {
-        type = with types; attrsOf (submodule
-          ({ config, ... }: {
-            options = {
-              modules.yubico = moduleOptions false;
-            };
-
-            config = mkIf config.modules.yubico.enable {
-              auth = mkDefault {
-                yubico = {
-                  inherit (config.modules.yubico) control;
-                  path = "${pkgs.yubico-pam}/lib/security/pam_yubico.so";
-                  args = flatten [
-                    "mode=${toString config.modules.yubico.mode}"
-                    (optional (config.modules.yubico.mode == "client") "id=${toString config.modules.yubico.id}")
-                    (optional config.modules.yubico.debug "debug")
-                  ];
-                };
-              };
-            };
-          })
-        );
-      };
-
-      modules.yubico = moduleOptions true;
+    security.pam = utils.pam.mkPamModule {
+      inherit name mkModuleOptions mkAuthConfig;
+      mkSvcConfigCondition = svcCfg: svcCfg.modules.${name}.enable;
     };
   };
 }
diff --git a/nixos/modules/services/misc/sssd.nix b/nixos/modules/services/misc/sssd.nix
index 951e066f08e0..6f08f4d278e3 100644
--- a/nixos/modules/services/misc/sssd.nix
+++ b/nixos/modules/services/misc/sssd.nix
@@ -1,4 +1,4 @@
-{ config, lib, pkgs, ... }:
+{ config, lib, pkgs, utils, ... }:
 with lib;
 let
   cfg = config.services.sssd;
@@ -48,65 +48,59 @@ in {
 
     security.pam =
       let
-        pamModuleCfg = config.security.pam.modules.ldap;
-        moduleOptions = global: {
+        name = "sssd";
+        pamCfg = config.security.pam;
+        pamModCfg = pamCfg.modules.${name};
+
+        path = "${pkgs.sssd}/lib/security/pam_sss.so";
+      in
+      utils.pam.mkPamModule {
+        inherit name;
+        mkSvcConfigCondition = svcCfg: cfg.enable && svcCfg.modules.${name}.enable;
+
+        mkModuleOptions = global: {
           enable = mkOption {
             type = types.bool;
-            default = if global then true else pamModuleCfg.enable;
+            default = if global then true else pamModCfg.enable;
             description = ''
               Whether to include authentication against SSSD in PAM
             '';
           };
         };
-      in
-      {
-        services = mkOption {
-          type = with types; attrsOf (submodule
-            ({ config, ... }: {
-              options = {
-                modules.sssd = moduleOptions false;
-              };
-
-              config = mkIf (cfg.enable && config.modules.sssd.enable) {
-                account = mkDefault {
-                  sssd = {
-                    control = if cfg.enableStrictAccess then { default = "bad"; success = "ok"; user_unknown = "ignore"; } else "sufficient";
-                    path = "${pkgs.sssd}/lib/security/pam_sss.so";
-                    order = 3000;
-                  };
-                };
-
-                auth = mkDefault {
-                  sssd = {
-                    control = "sufficient";
-                    path = "${pkgs.sssd}/lib/security/pam_sss.so";
-                    args = [ "use_first_pass" ];
-                    order = 33000;
-                  };
-                };
-
-                password = mkDefault {
-                  sssd = {
-                    control = "sufficient";
-                    path = "${pkgs.sssd}/lib/security/pam_sss.so";
-                    args = [ "use_authtok" ];
-                    order = 5000;
-                  };
-                };
-
-                session = mkDefault {
-                  sssd = {
-                    control = "optional";
-                    path = "${pkgs.sssd}/lib/security/pam_sss.so";
-                    order = 8000;
-                  };
-                };
-              };
-            })
-          );
+
+        mkAccountConfig = svcCfg: {
+          ${name} = {
+            inherit path;
+            control = if cfg.enableStrictAccess then { default = "bad"; success = "ok"; user_unknown = "ignore"; } else "sufficient";
+            order = 3000;
+          };
+        };
+
+        mkAuthConfig = svcCfg: {
+          ${name} = {
+            inherit path;
+            control = "sufficient";
+            args = [ "use_first_pass" ];
+            order = 33000;
+          };
         };
 
-        modules.sssd = moduleOptions true;
+        mkPasswordConfig = svcCfg: {
+          ${name} = {
+            inherit path;
+            control = "sufficient";
+            args = [ "use_authtok" ];
+            order = 5000;
+          };
+        };
+
+        mkSessionConfig = svcCfg: {
+          ${name} = {
+            inherit path;
+            control = "optional";
+            order = 8000;
+          };
+        };
       };
 
   };
