From: "Kai Wohlfahrt" <kai.wohlfahrt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/11] nixos/pam: Group rules by functionality
Date: Thu, 26 Nov 2020 23:53:25 +0000
Message-ID: <105098.patch.29c8c6ba8a4a@nixpkgs.nixlore.dev>
In-Reply-To: <105098@nixpkgs.nixlore.dev>
References: <105098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105098/commits/29c8c6ba8a4aa501a755aaa439a8f58020ed9019
X-GitHub-Login: kwohlfahrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/pam.nix | 186 ++++++++++++++-------------------
 1 file changed, 81 insertions(+), 105 deletions(-)

diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
index 1944dcfe4cd6..8345699a61d1 100644
--- a/nixos/modules/security/pam.nix
+++ b/nixos/modules/security/pam.nix
@@ -23,12 +23,6 @@ let
 
   pamEntry = types.submodule {
     options = {
-      moduleType = let
-        names = [ "account" "auth" "password" "session" ];
-      in mkOption {
-        type = types.enum names;
-        description = "The type of this PAM module (one of: ${concatStringsSep ", " names})";
-      };
       control = mkOption {
         type = controlType;
         description = ''
@@ -48,6 +42,13 @@ let
     };
   };
 
+  pamEntries = types.submodule {
+    options = listToAttrs (map (t: nameValuePair t (mkOption {
+      type = types.listOf pamEntry;
+      description = "PAM entries for ${type} functionality";
+    })) [ "account" "auth" "password" "session" ]);
+  };
+
   parentConfig = config;
 
   pamOpts = { config, name, ... }: let cfg = config; in let config = parentConfig; in {
@@ -395,7 +396,7 @@ let
       };
 
       entries = mkOption {
-        type = types.listOf pamEntry;
+        type = pamEntries;
         description = "The PAM rules for this service";
       };
     };
@@ -408,56 +409,42 @@ let
       # !!! TODO: move the LDAP stuff to the LDAP module, and the
       # Samba stuff to the Samba module.  This requires that the PAM
       # module provides the right hooks.
-      entries = (
-        # Account management
-        [{
-          moduleType = "account"; control = "required"; path = "pam_unix.so";
-        }] ++ (optional use_ldap {
-          moduleType = "account"; control = "sufficient"; path = "${pam_ldap}/lib/security/pam_ldap.so";
+      entries = {
+        account = [{ control = "required"; path = "pam_unix.so"; }] ++ (optional use_ldap {
+          control = "sufficient"; path = "${pam_ldap}/lib/security/pam_ldap.so";
         }) ++ (optional config.services.sssd.enable {
-          moduleType = "account";
           control = if cfg.sssdStrictAccess then { default = "bad"; success = "ok"; user_unknown = "ignore"; } else "sufficient";
           path = "${pkgs.sssd}/lib/security/pam_sss.so";
         }) ++ (optional config.krb5.enable {
-          moduleType = "account"; control = "sufficient"; path = "${pam_krb5}/lib/security/pam_krb5.so";
+          control = "sufficient"; path = "${pam_krb5}/lib/security/pam_krb5.so";
         }) ++ (optionals cfg.googleOsLoginAccountVerification [{
-          moduleType = "account";
           control = { success = "ok"; ignore = "ignore"; default = "die"; };
           path = "${pkgs.google-compute-engine-oslogin}/lib/pam_oslogin_login.so";
         } {
-          moduleType = "account";
           control = { success = "ok"; default = "ignore"; };
           path = "${pkgs.google-compute-engine-oslogin}/lib/pam_oslogin_admin.so";
-        }])
-      ) ++ (
-        # Authentication
-        (optional cfg.googleOsLoginAuthentication {
-          moduleType = "auth";
+        }]);
+
+        auth = (optional cfg.googleOsLoginAuthentication {
           control = {success = "done";  perm_denied = "bad";  default = "ignore"; };
           path = "${pkgs.google-compute-engine-oslogin}/lib/pam_oslogin_login.so";
-        }) ++ (optional cfg.rootOK {
-          moduleType = "auth"; control = "sufficient"; path = "pam_rootok.so";
-        }) ++ (optional cfg.requireWheel {
-          moduleType = "auth"; control = "required"; path = "pam_wheel.so use_uid";
-        }) ++ (optional cfg.logFailures {
-          moduleType = "auth"; control = "required"; path = "pam_tally.so";
-        }) ++ (optional (config.security.pam.enableSSHAgentAuth && cfg.sshAgentAuth) {
-          moduleType = "auth";
+        }) ++
+        (optional cfg.rootOK {control = "sufficient"; path = "pam_rootok.so";}) ++
+        (optional cfg.requireWheel { control = "required"; path = "pam_wheel.so use_uid"; }) ++
+        (optional cfg.logFailures {control = "required"; path = "pam_tally.so";}) ++
+        (optional (config.security.pam.enableSSHAgentAuth && cfg.sshAgentAuth) {
           control = "sufficient";
           path = "${pkgs.pam_ssh_agent_auth}/libexec/pam_ssh_agent_auth.so";
           arguments = ["file=${lib.concatStringsSep ":" config.services.openssh.authorizedKeysFiles}"];
-        }) ++ (optional cfg.fprintAuth {
-          moduleType = "auth"; control = "sufficient"; path = "${pkgs.fprintd}/lib/security/pam_fprintd.so";
-        }) ++ (optional cfg.p11Auth {
+        }) ++ (optional cfg.fprintAuth {control = "sufficient"; path = "${pkgs.fprintd}/lib/security/pam_fprintd.so";}) ++
+        (optional cfg.p11Auth {
           inherit (config.security.pam.p11) control;
-          moduleType = "auth";
           path = "${pkgs.pam_p11}/lib/security/pam_p11.so";
           arguments = [ "${pkgs.opensc}/lib/opensc-pkcs11.so" ];
         }) ++ (optional cfg.u2fAuth (let
           u2f = config.security.pam.u2f;
         in {
           inherit (u2f) control;
-          moduleType = "auth";
           path = "${pkgs.pam_u2f}/lib/security/pam_u2f.so";
           arguments = flatten [
             (optional u2f.debug "debug")
@@ -466,12 +453,10 @@ let
             (optional u2f.cue "cue")
             (optional (u2f.appId != null) "appid=${u2f.appId}")
           ];
-        })) ++ (optional cfg.usbAuth {
-          moduleType = "auth"; control = "sufficient"; path = "${pkgs.pam_usb}/lib/security/pam_usb.so";
-        }) ++ (optional cfg.oathAuth (let
+        })) ++ (optional cfg.usbAuth {control = "sufficient"; path = "${pkgs.pam_usb}/lib/security/pam_usb.so";}) ++
+        (optional cfg.oathAuth (let
           oath = config.security.pam.oath;
         in {
-          moduleType = "auth";
           control = "requisite";
           path = "${pkgs.oathToolkit}/lib/security/pam_oath.so";
           arguments = ["window=${toString oath.window}" "usersfile=${toString oath.usersFile}" "digits=${toString oath.digits}"];
@@ -479,7 +464,6 @@ let
           yubi = config.security.pam.yubico;
         in {
           inherit (yubi) control;
-          moduleType = "auth";
           path = "${pkgs.yubico-pam}/lib/security/pam_yubico.so";
           arguments = flatten [
             [ "mode=${toString yubi.mode}" ]
@@ -503,128 +487,121 @@ let
             || cfg.duoSecurity.enable
           )) (
             [{
-              moduleType = "auth"; control = "required"; path = "pam_unix.so";
+              control = "required"; path = "pam_unix.so";
               arguments = flatten [
                 (optional cfg.allowNullPassword "nullok")
                 (optionalString cfg.nodelay "nodelay")
                 ["likeauth"]
               ];
             }] ++ (optional config.security.pam.enableEcryptfs {
-              moduleType = "auth"; control = "optional"; path = "${pkgs.ecryptfs}/lib/security/pam_ecryptfs.so"; arguments = ["unwrap"];
+              control = "optional"; path = "${pkgs.ecryptfs}/lib/security/pam_ecryptfs.so"; arguments = ["unwrap"];
             }) ++ (optional cfg.pamMount {
-              moduleType = "auth"; control = "optional"; path = "${pkgs.pam_mount}/lib/security/pam_mount.so";
+              control = "optional"; path = "${pkgs.pam_mount}/lib/security/pam_mount.so";
             }) ++ (optional cfg.enableKwallet {
-              moduleType = "auth"; control = "optional"; path = "${pkgs.plasma5.kwallet-pam}/lib/security/pam_kwallet5.so";
+              control = "optional"; path = "${pkgs.plasma5.kwallet-pam}/lib/security/pam_kwallet5.so";
               arguments = [ "kwalletd=${pkgs.kdeFrameworks.kwallet.bin}/bin/kwalletd5" ];
             }) ++ (optional cfg.enableGnomeKeyring {
-              moduleType = "auth"; control = "optional"; path = "${pkgs.gnome3.gnome-keyring}/lib/security/pam_gnome_keyring.so";
+              control = "optional"; path = "${pkgs.gnome3.gnome-keyring}/lib/security/pam_gnome_keyring.so";
             }) ++ (optional cfg.gnupg.enable {
-              moduleType = "auth"; control = "optional"; path = "${pkgs.pam_gnupg}/lib/security/pam_gnupg.so";
+              control = "optional"; path = "${pkgs.pam_gnupg}/lib/security/pam_gnupg.so";
               arguments = optional cfg.gnupg.storeOnly "store-only";
             }) ++ (optional cfg.googleAuthenticator.enable {
-              moduleType = "auth"; control = "required"; path = "${pkgs.googleAuthenticator}/lib/security/pam_google_authenticator.so";
+              control = "required"; path = "${pkgs.googleAuthenticator}/lib/security/pam_google_authenticator.so";
               arguments = ["no_increment_hotp"];
             }) ++ (optional cfg.duoSecurity.enable {
-              moduleType = "auth"; control = "required"; path = "${pkgs.duo-unix}/lib/security/pam_duo.so";
+              control = "required"; path = "${pkgs.duo-unix}/lib/security/pam_duo.so";
             })
           )) ++ (optional cfg.unixAuth {
-            moduleType = "auth"; control = "sufficient"; path = "pam_unix.so";
+            control = "sufficient"; path = "pam_unix.so";
             arguments = flatten [
               (optional cfg.allowNullPassword "nullok")
               (optional cfg.nodelay "nodelay")
               ["likeauth" "try_first_pass"]
             ];
           }) ++ (optional cfg.otpwAuth {
-            moduleType = "auth"; control = "sufficient"; path = "${pkgs.otpw}/lib/security/pam_otpw.so";
+            control = "sufficient"; path = "${pkgs.otpw}/lib/security/pam_otpw.so";
           }) ++ (optional use_ldap {
-            moduleType = "auth"; control = "sufficient"; path = "${pam_ldap}/lib/security/pam_ldap.so"; arguments = ["use_first_pass"];
+            control = "sufficient"; path = "${pam_ldap}/lib/security/pam_ldap.so"; arguments = ["use_first_pass"];
           }) ++ (optional config.services.sssd.enable {
-            moduleType = "auth"; control = "sufficient"; path = "${pkgs.sssd}/lib/security/pam_sss.so"; arguments = ["use_first_pass"];
+            control = "sufficient"; path = "${pkgs.sssd}/lib/security/pam_sss.so"; arguments = ["use_first_pass"];
           }) ++ (optionals config.krb5.enable [{
-            moduleType = "auth";
             control = { default = "ignore"; success = 1; service_err = "reset"; };
             path = "${pam_krb5}/lib/security/pam_krb5.so";
             arguments = [ "use_first_pass" ];
           } {
-            moduleType = "auth"; control = { default = "die"; success = "done"; }; path = "${pam_ccreds}/lib/security/pam_ccreds.so action=validate";
+            control = { default = "die"; success = "done"; }; path = "${pam_ccreds}/lib/security/pam_ccreds.so action=validate";
             arguments = [ "use_first_pass" ];
           } {
-            moduleType = "auth"; control = "sufficient"; path = "${pam_ccreds}/lib/security/pam_ccreds.so action=store";
+            control = "sufficient"; path = "${pam_ccreds}/lib/security/pam_ccreds.so action=store";
             arguments = [ "use_first_pass" ];
-          }]) ++ [{
-            moduleType = "auth"; control = "required"; path = "pam_deny.so";
-          }]
-        )
-      ) ++ (
-        # Password management.
-        [{
-          moduleType = "password"; control = "sufficient"; path = "pam_unix.so"; arguments = [ "nullok" "sha512" ];
+          }]) ++ [{control = "required"; path = "pam_deny.so";}]
+        );
+        password = [{
+          control = "sufficient"; path = "pam_unix.so"; arguments = [ "nullok" "sha512" ];
         }] ++ (optional config.security.pam.enableEcryptfs {
-          moduleType = "password"; control = "optional"; path = "${pkgs.ecryptfs}/lib/security/pam_ecryptfs.so";
+          control = "optional"; path = "${pkgs.ecryptfs}/lib/security/pam_ecryptfs.so";
         })
         ++ (optional cfg.pamMount {
-          moduleType = "password"; control = "optional"; path = "${pkgs.pam_mount}/lib/security/pam_mount.so";
+          control = "optional"; path = "${pkgs.pam_mount}/lib/security/pam_mount.so";
         })
         ++ (optional use_ldap {
-          moduleType = "password"; control = "sufficient"; path = "${pam_ldap}/lib/security/pam_ldap.so";
+          control = "sufficient"; path = "${pam_ldap}/lib/security/pam_ldap.so";
         })
         ++ (optional config.services.sssd.enable {
-          moduleType = "password"; control = "sufficient"; path = "${pkgs.sssd}/lib/security/pam_sss.so"; arguments = ["use_authtok"];
+          control = "sufficient"; path = "${pkgs.sssd}/lib/security/pam_sss.so"; arguments = ["use_authtok"];
         })
         ++ (optional config.krb5.enable {
-          moduleType = "password"; control = "sufficient"; path = "${pam_krb5}/lib/security/pam_krb5.so"; arguments = ["use_first_pass"];
+          control = "sufficient"; path = "${pam_krb5}/lib/security/pam_krb5.so"; arguments = ["use_first_pass"];
         })
         ++ (optional cfg.enableGnomeKeyring {
-          moduleType = "password"; control = "optional"; path = "${pkgs.gnome3.gnome-keyring}/lib/security/pam_gnome_keyring.so"; arguments = ["use_authtok"];
-        })
-      ) ++ (
-        # Session management.
-        (optional cfg.setEnvironment {
-          moduleType = "session"; control = "required"; path = "pam_env.so";
+          control = "optional"; path = "${pkgs.gnome3.gnome-keyring}/lib/security/pam_gnome_keyring.so"; arguments = ["use_authtok"];
+        });
+        session = (optional cfg.setEnvironment {
+          control = "required"; path = "pam_env.so";
           arguments = ["conffile=${config.system.build.pamEnvironment}" "readenv=0"];
         }) ++ [{
-          moduleType = "session"; control = "required"; path = "pam_unix.so";
+          control = "required"; path = "pam_unix.so";
         }] ++ (optional cfg.setLoginUid {
-         moduleType = "session"; control = if config.boot.isContainer then "optional" else "required"; path = "pam_loginuid.so";
+         control = if config.boot.isContainer then "optional" else "required"; path = "pam_loginuid.so";
         }) ++ (optional cfg.makeHomeDir {
-          moduleType = "session"; control = "required"; path = "${pkgs.pam}/lib/security/pam_mkhomedir.so";
+          control = "required"; path = "${pkgs.pam}/lib/security/pam_mkhomedir.so";
           arguments = ["silent" "skel=${config.security.pam.makeHomeDir.skelDirectory}" "umask=0022"];
         }) ++ (optional cfg.updateWtmp {
-          moduleType = "session"; control = "required"; path = "${pkgs.pam}/lib/security/pam_lastlog.so"; arguments = [ "silent" ];
+          control = "required"; path = "${pkgs.pam}/lib/security/pam_lastlog.so"; arguments = [ "silent" ];
         }) ++ (optional config.security.pam.enableEcryptfs {
-          moduleType = "session"; control = "optional"; path = "${pkgs.ecryptfs}/lib/security/pam_ecryptfs.so";
+          control = "optional"; path = "${pkgs.ecryptfs}/lib/security/pam_ecryptfs.so";
         }) ++ (optional cfg.pamMount {
-          moduleType = "session"; control = "optional"; path = "${pkgs.pam_mount}/lib/security/pam_mount.so";
+          control = "optional"; path = "${pkgs.pam_mount}/lib/security/pam_mount.so";
         }) ++ (optional use_ldap {
-          moduleType = "session"; control = "optional"; path = "${pam_ldap}/lib/security/pam_ldap.so";
+          control = "optional"; path = "${pam_ldap}/lib/security/pam_ldap.so";
         }) ++ (optional config.services.sssd.enable {
-          moduleType = "session"; control = "optional"; path = "${pkgs.sssd}/lib/security/pam_sss.so";
+          control = "optional"; path = "${pkgs.sssd}/lib/security/pam_sss.so";
         }) ++ (optional config.krb5.enable {
-          moduleType = "session"; control = "optional"; path = "${pam_krb5}/lib/security/pam_krb5.so";
+          control = "optional"; path = "${pam_krb5}/lib/security/pam_krb5.so";
         }) ++ (optional cfg.otpwAuth {
-          moduleType = "session"; control = "optional"; path = "${pkgs.otpw}/lib/security/pam_otpw.so";
+          control = "optional"; path = "${pkgs.otpw}/lib/security/pam_otpw.so";
         }) ++ (optional cfg.startSession {
-          moduleType = "session"; control = "optional"; path = "${pkgs.systemd}/lib/security/pam_systemd.so";
+          control = "optional"; path = "${pkgs.systemd}/lib/security/pam_systemd.so";
         }) ++ (optional cfg.forwardXAuth {
-          moduleType = "session"; control = "optional"; path = "pam_xauth.so"; arguments = ["xauthpath=${pkgs.xorg.xauth}/bin/xauth" "systemuser=99"];
+          control = "optional"; path = "pam_xauth.so"; arguments = ["xauthpath=${pkgs.xorg.xauth}/bin/xauth" "systemuser=99"];
         }) ++ (optional (cfg.limits != []) {
-          moduleType = "session"; control = "required"; path = "${pkgs.pam}/lib/security/pam_limits.so"; arguments = ["conf=${makeLimitsConf cfg.limits}"];
+          control = "required"; path = "${pkgs.pam}/lib/security/pam_limits.so"; arguments = ["conf=${makeLimitsConf cfg.limits}"];
         }) ++ (optional (cfg.showMotd && config.users.motd != null) {
-          moduleType = "session"; control = "optional"; path = "${pkgs.pam}/lib/security/pam_motd.so"; arguments = ["motd=${motd}"];
+          control = "optional"; path = "${pkgs.pam}/lib/security/pam_motd.so"; arguments = ["motd=${motd}"];
         }) ++ (optional (cfg.enableAppArmor && config.security.apparmor.enable) {
-          moduleType = "session"; control = "optional"; path = "${pkgs.apparmor-pam}/lib/security/pam_apparmor.so"; arguments = ["order=user,group,default" "debug"];
+          control = "optional"; path = "${pkgs.apparmor-pam}/lib/security/pam_apparmor.so"; arguments = ["order=user,group,default" "debug"];
         }) ++ (optional (cfg.enableKwallet) ({
-          moduleType = "session"; control = "optional"; path = "${pkgs.plasma5.kwallet-pam}/lib/security/pam_kwallet5.so";
+          control = "optional"; path = "${pkgs.plasma5.kwallet-pam}/lib/security/pam_kwallet5.so";
           arguments = "kwalletd=${pkgs.kdeFrameworks.kwallet.bin}/bin/kwalletd5";
         })) ++ (optional (cfg.enableGnomeKeyring) {
-          moduleType = "session"; control = "optional"; path = "${pkgs.gnome3.gnome-keyring}/lib/security/pam_gnome_keyring.so"; arguments = ["auto_start"];
+          control = "optional"; path = "${pkgs.gnome3.gnome-keyring}/lib/security/pam_gnome_keyring.so"; arguments = ["auto_start"];
         }) ++ (optional cfg.gnupg.enable {
-          moduleType = "session"; control = "optional"; path = "${pkgs.pam_gnupg}/lib/security/pam_gnupg.so";
+          control = "optional"; path = "${pkgs.pam_gnupg}/lib/security/pam_gnupg.so";
           arguments = optional cfg.gnupg.noAutostart "no-autostart";
         }) ++ (optional (config.virtualisation.lxc.lxcfs.enable) {
-          moduleType = "session"; control = "optional"; path = "${pkgs.lxc}/lib/security/pam_cgfs.so"; arguments = [ "-c all" ];
-        })
-      );
+          control = "optional"; path = "${pkgs.lxc}/lib/security/pam_cgfs.so"; arguments = [ "-c all" ];
+        });
+      };
     };
   };
 
@@ -647,12 +624,11 @@ let
     controlToString = value:
       if isString value then value
       else concatStringsSep " " (mapAttrsToList (name: value: "${name}=${toString value}") value);
-    entryToString = { moduleType, control, path, arguments}: concatStringsSep " " [
-      moduleType (controlToString control) path (concatMapStringsSep " " argumentToString arguments)
-    ];
-  in {
-    name = "pam.d/${name}";
-    value.source = pkgs.writeText "${name}.pam" (concatMapStringsSep "\n" entryToString service.entries);
+    entryToString = moduleType: { control, path, arguments}: (concatStringsSep " " (
+      [ moduleType (controlToString control) path ] ++ (map argumentToString arguments)
+    ));
+  in nameValuePair ("pam.d/${name}") {
+    text = concatStringsSep "\n" (flatten (mapAttrsToList (type: map (entryToString type)) service.entries));
   };
 in {
 
@@ -969,10 +945,10 @@ in {
     environment.etc = mapAttrs' makePAMService config.security.pam.services;
 
     security.pam.services = {
-      other.entries = concatMap (moduleType: [
-        { inherit moduleType; control = "required"; path = "pam_warn.so"; }
-        { inherit moduleType; control = "required"; path = "pam_deny.so"; }
-      ]) [ "auth" "account" "password" "session" ];
+      other.entries = let
+        rules = [{ control = "required"; path = "pam_warn.so"; }
+                 { control = "required"; path = "pam_deny.so"; }];
+      in listToAttrs (map (t: nameValuePair t rules) [ "auth" "account" "password" "session" ]);
 
       # Most of these should be moved to specific modules.
       i3lock = {};
