From: "Kai Wohlfahrt" <kai.wohlfahrt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/11] nixos/pam: Add descriptions
Date: Thu, 26 Nov 2020 23:53:24 +0000
Message-ID: <105098.patch.fb11ab3da662@nixpkgs.nixlore.dev>
In-Reply-To: <105098@nixpkgs.nixlore.dev>
References: <105098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105098/commits/fb11ab3da662e863547230e965c6119ce77fcff8
X-GitHub-Login: kwohlfahrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/pam.nix | 143 ++++++++++++++++++---------------
 1 file changed, 76 insertions(+), 67 deletions(-)

diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
index c1acc7387604..1944dcfe4cd6 100644
--- a/nixos/modules/security/pam.nix
+++ b/nixos/modules/security/pam.nix
@@ -23,18 +23,27 @@ let
 
   pamEntry = types.submodule {
     options = {
-      entryType = mkOption {
-        type = types.enum [ "account" "auth" "password" "session" ];
+      moduleType = let
+        names = [ "account" "auth" "password" "session" ];
+      in mkOption {
+        type = types.enum names;
+        description = "The type of this PAM module (one of: ${concatStringsSep ", " names})";
       };
       control = mkOption {
         type = controlType;
+        description = ''
+          The PAM control for this module. Either one of the basic control
+          keywords, or a set of result-action pairs.
+        '';
       };
       path = mkOption {
         type = types.str; # Not types.path, to support builtin modules (e.g. pam_unix.so)
+        description = "The path to this modules shared library";
       };
       arguments = mkOption {
         default = [];
         type = types.listOf types.str;
+        description = "Arbitrary string arguments passed to this module";
       };
     };
   };
@@ -402,53 +411,53 @@ let
       entries = (
         # Account management
         [{
-          entryType = "account"; control = "required"; path = "pam_unix.so";
+          moduleType = "account"; control = "required"; path = "pam_unix.so";
         }] ++ (optional use_ldap {
-          entryType = "account"; control = "sufficient"; path = "${pam_ldap}/lib/security/pam_ldap.so";
+          moduleType = "account"; control = "sufficient"; path = "${pam_ldap}/lib/security/pam_ldap.so";
         }) ++ (optional config.services.sssd.enable {
-          entryType = "account";
+          moduleType = "account";
           control = if cfg.sssdStrictAccess then { default = "bad"; success = "ok"; user_unknown = "ignore"; } else "sufficient";
           path = "${pkgs.sssd}/lib/security/pam_sss.so";
         }) ++ (optional config.krb5.enable {
-          entryType = "account"; control = "sufficient"; path = "${pam_krb5}/lib/security/pam_krb5.so";
+          moduleType = "account"; control = "sufficient"; path = "${pam_krb5}/lib/security/pam_krb5.so";
         }) ++ (optionals cfg.googleOsLoginAccountVerification [{
-          entryType = "account";
+          moduleType = "account";
           control = { success = "ok"; ignore = "ignore"; default = "die"; };
           path = "${pkgs.google-compute-engine-oslogin}/lib/pam_oslogin_login.so";
         } {
-          entryType = "account";
+          moduleType = "account";
           control = { success = "ok"; default = "ignore"; };
           path = "${pkgs.google-compute-engine-oslogin}/lib/pam_oslogin_admin.so";
         }])
       ) ++ (
         # Authentication
         (optional cfg.googleOsLoginAuthentication {
-          entryType = "auth";
+          moduleType = "auth";
           control = {success = "done";  perm_denied = "bad";  default = "ignore"; };
           path = "${pkgs.google-compute-engine-oslogin}/lib/pam_oslogin_login.so";
         }) ++ (optional cfg.rootOK {
-          entryType = "auth"; control = "sufficient"; path = "pam_rootok.so";
+          moduleType = "auth"; control = "sufficient"; path = "pam_rootok.so";
         }) ++ (optional cfg.requireWheel {
-          entryType = "auth"; control = "required"; path = "pam_wheel.so use_uid";
+          moduleType = "auth"; control = "required"; path = "pam_wheel.so use_uid";
         }) ++ (optional cfg.logFailures {
-          entryType = "auth"; control = "required"; path = "pam_tally.so";
+          moduleType = "auth"; control = "required"; path = "pam_tally.so";
         }) ++ (optional (config.security.pam.enableSSHAgentAuth && cfg.sshAgentAuth) {
-          entryType = "auth";
+          moduleType = "auth";
           control = "sufficient";
           path = "${pkgs.pam_ssh_agent_auth}/libexec/pam_ssh_agent_auth.so";
           arguments = ["file=${lib.concatStringsSep ":" config.services.openssh.authorizedKeysFiles}"];
         }) ++ (optional cfg.fprintAuth {
-          entryType = "auth"; control = "sufficient"; path = "${pkgs.fprintd}/lib/security/pam_fprintd.so";
+          moduleType = "auth"; control = "sufficient"; path = "${pkgs.fprintd}/lib/security/pam_fprintd.so";
         }) ++ (optional cfg.p11Auth {
           inherit (config.security.pam.p11) control;
-          entryType = "auth";
+          moduleType = "auth";
           path = "${pkgs.pam_p11}/lib/security/pam_p11.so";
           arguments = [ "${pkgs.opensc}/lib/opensc-pkcs11.so" ];
         }) ++ (optional cfg.u2fAuth (let
           u2f = config.security.pam.u2f;
         in {
           inherit (u2f) control;
-          entryType = "auth";
+          moduleType = "auth";
           path = "${pkgs.pam_u2f}/lib/security/pam_u2f.so";
           arguments = flatten [
             (optional u2f.debug "debug")
@@ -458,11 +467,11 @@ let
             (optional (u2f.appId != null) "appid=${u2f.appId}")
           ];
         })) ++ (optional cfg.usbAuth {
-          entryType = "auth"; control = "sufficient"; path = "${pkgs.pam_usb}/lib/security/pam_usb.so";
+          moduleType = "auth"; control = "sufficient"; path = "${pkgs.pam_usb}/lib/security/pam_usb.so";
         }) ++ (optional cfg.oathAuth (let
           oath = config.security.pam.oath;
         in {
-          entryType = "auth";
+          moduleType = "auth";
           control = "requisite";
           path = "${pkgs.oathToolkit}/lib/security/pam_oath.so";
           arguments = ["window=${toString oath.window}" "usersfile=${toString oath.usersFile}" "digits=${toString oath.digits}"];
@@ -470,7 +479,7 @@ let
           yubi = config.security.pam.yubico;
         in {
           inherit (yubi) control;
-          entryType = "auth";
+          moduleType = "auth";
           path = "${pkgs.yubico-pam}/lib/security/pam_yubico.so";
           arguments = flatten [
             [ "mode=${toString yubi.mode}" ]
@@ -494,126 +503,126 @@ let
             || cfg.duoSecurity.enable
           )) (
             [{
-              entryType = "auth"; control = "required"; path = "pam_unix.so";
+              moduleType = "auth"; control = "required"; path = "pam_unix.so";
               arguments = flatten [
                 (optional cfg.allowNullPassword "nullok")
                 (optionalString cfg.nodelay "nodelay")
                 ["likeauth"]
               ];
             }] ++ (optional config.security.pam.enableEcryptfs {
-              entryType = "auth"; control = "optional"; path = "${pkgs.ecryptfs}/lib/security/pam_ecryptfs.so"; arguments = ["unwrap"];
+              moduleType = "auth"; control = "optional"; path = "${pkgs.ecryptfs}/lib/security/pam_ecryptfs.so"; arguments = ["unwrap"];
             }) ++ (optional cfg.pamMount {
-              entryType = "auth"; control = "optional"; path = "${pkgs.pam_mount}/lib/security/pam_mount.so";
+              moduleType = "auth"; control = "optional"; path = "${pkgs.pam_mount}/lib/security/pam_mount.so";
             }) ++ (optional cfg.enableKwallet {
-              entryType = "auth"; control = "optional"; path = "${pkgs.plasma5.kwallet-pam}/lib/security/pam_kwallet5.so";
+              moduleType = "auth"; control = "optional"; path = "${pkgs.plasma5.kwallet-pam}/lib/security/pam_kwallet5.so";
               arguments = [ "kwalletd=${pkgs.kdeFrameworks.kwallet.bin}/bin/kwalletd5" ];
             }) ++ (optional cfg.enableGnomeKeyring {
-              entryType = "auth"; control = "optional"; path = "${pkgs.gnome3.gnome-keyring}/lib/security/pam_gnome_keyring.so";
+              moduleType = "auth"; control = "optional"; path = "${pkgs.gnome3.gnome-keyring}/lib/security/pam_gnome_keyring.so";
             }) ++ (optional cfg.gnupg.enable {
-              entryType = "auth"; control = "optional"; path = "${pkgs.pam_gnupg}/lib/security/pam_gnupg.so";
+              moduleType = "auth"; control = "optional"; path = "${pkgs.pam_gnupg}/lib/security/pam_gnupg.so";
               arguments = optional cfg.gnupg.storeOnly "store-only";
             }) ++ (optional cfg.googleAuthenticator.enable {
-              entryType = "auth"; control = "required"; path = "${pkgs.googleAuthenticator}/lib/security/pam_google_authenticator.so";
+              moduleType = "auth"; control = "required"; path = "${pkgs.googleAuthenticator}/lib/security/pam_google_authenticator.so";
               arguments = ["no_increment_hotp"];
             }) ++ (optional cfg.duoSecurity.enable {
-              entryType = "auth"; control = "required"; path = "${pkgs.duo-unix}/lib/security/pam_duo.so";
+              moduleType = "auth"; control = "required"; path = "${pkgs.duo-unix}/lib/security/pam_duo.so";
             })
           )) ++ (optional cfg.unixAuth {
-            entryType = "auth"; control = "sufficient"; path = "pam_unix.so";
+            moduleType = "auth"; control = "sufficient"; path = "pam_unix.so";
             arguments = flatten [
               (optional cfg.allowNullPassword "nullok")
               (optional cfg.nodelay "nodelay")
               ["likeauth" "try_first_pass"]
             ];
           }) ++ (optional cfg.otpwAuth {
-            entryType = "auth"; control = "sufficient"; path = "${pkgs.otpw}/lib/security/pam_otpw.so";
+            moduleType = "auth"; control = "sufficient"; path = "${pkgs.otpw}/lib/security/pam_otpw.so";
           }) ++ (optional use_ldap {
-            entryType = "auth"; control = "sufficient"; path = "${pam_ldap}/lib/security/pam_ldap.so"; arguments = ["use_first_pass"];
+            moduleType = "auth"; control = "sufficient"; path = "${pam_ldap}/lib/security/pam_ldap.so"; arguments = ["use_first_pass"];
           }) ++ (optional config.services.sssd.enable {
-            entryType = "auth"; control = "sufficient"; path = "${pkgs.sssd}/lib/security/pam_sss.so"; arguments = ["use_first_pass"];
+            moduleType = "auth"; control = "sufficient"; path = "${pkgs.sssd}/lib/security/pam_sss.so"; arguments = ["use_first_pass"];
           }) ++ (optionals config.krb5.enable [{
-            entryType = "auth";
+            moduleType = "auth";
             control = { default = "ignore"; success = 1; service_err = "reset"; };
             path = "${pam_krb5}/lib/security/pam_krb5.so";
             arguments = [ "use_first_pass" ];
           } {
-            entryType = "auth"; control = { default = "die"; success = "done"; }; path = "${pam_ccreds}/lib/security/pam_ccreds.so action=validate";
+            moduleType = "auth"; control = { default = "die"; success = "done"; }; path = "${pam_ccreds}/lib/security/pam_ccreds.so action=validate";
             arguments = [ "use_first_pass" ];
           } {
-            entryType = "auth"; control = "sufficient"; path = "${pam_ccreds}/lib/security/pam_ccreds.so action=store";
+            moduleType = "auth"; control = "sufficient"; path = "${pam_ccreds}/lib/security/pam_ccreds.so action=store";
             arguments = [ "use_first_pass" ];
           }]) ++ [{
-            entryType = "auth"; control = "required"; path = "pam_deny.so";
+            moduleType = "auth"; control = "required"; path = "pam_deny.so";
           }]
         )
       ) ++ (
         # Password management.
         [{
-          entryType = "password"; control = "sufficient"; path = "pam_unix.so"; arguments = [ "nullok" "sha512" ];
+          moduleType = "password"; control = "sufficient"; path = "pam_unix.so"; arguments = [ "nullok" "sha512" ];
         }] ++ (optional config.security.pam.enableEcryptfs {
-          entryType = "password"; control = "optional"; path = "${pkgs.ecryptfs}/lib/security/pam_ecryptfs.so";
+          moduleType = "password"; control = "optional"; path = "${pkgs.ecryptfs}/lib/security/pam_ecryptfs.so";
         })
         ++ (optional cfg.pamMount {
-          entryType = "password"; control = "optional"; path = "${pkgs.pam_mount}/lib/security/pam_mount.so";
+          moduleType = "password"; control = "optional"; path = "${pkgs.pam_mount}/lib/security/pam_mount.so";
         })
         ++ (optional use_ldap {
-          entryType = "password"; control = "sufficient"; path = "${pam_ldap}/lib/security/pam_ldap.so";
+          moduleType = "password"; control = "sufficient"; path = "${pam_ldap}/lib/security/pam_ldap.so";
         })
         ++ (optional config.services.sssd.enable {
-          entryType = "password"; control = "sufficient"; path = "${pkgs.sssd}/lib/security/pam_sss.so"; arguments = ["use_authtok"];
+          moduleType = "password"; control = "sufficient"; path = "${pkgs.sssd}/lib/security/pam_sss.so"; arguments = ["use_authtok"];
         })
         ++ (optional config.krb5.enable {
-          entryType = "password"; control = "sufficient"; path = "${pam_krb5}/lib/security/pam_krb5.so"; arguments = ["use_first_pass"];
+          moduleType = "password"; control = "sufficient"; path = "${pam_krb5}/lib/security/pam_krb5.so"; arguments = ["use_first_pass"];
         })
         ++ (optional cfg.enableGnomeKeyring {
-          entryType = "password"; control = "optional"; path = "${pkgs.gnome3.gnome-keyring}/lib/security/pam_gnome_keyring.so"; arguments = ["use_authtok"];
+          moduleType = "password"; control = "optional"; path = "${pkgs.gnome3.gnome-keyring}/lib/security/pam_gnome_keyring.so"; arguments = ["use_authtok"];
         })
       ) ++ (
         # Session management.
         (optional cfg.setEnvironment {
-          entryType = "session"; control = "required"; path = "pam_env.so";
+          moduleType = "session"; control = "required"; path = "pam_env.so";
           arguments = ["conffile=${config.system.build.pamEnvironment}" "readenv=0"];
         }) ++ [{
-          entryType = "session"; control = "required"; path = "pam_unix.so";
+          moduleType = "session"; control = "required"; path = "pam_unix.so";
         }] ++ (optional cfg.setLoginUid {
-         entryType = "session"; control = if config.boot.isContainer then "optional" else "required"; path = "pam_loginuid.so";
+         moduleType = "session"; control = if config.boot.isContainer then "optional" else "required"; path = "pam_loginuid.so";
         }) ++ (optional cfg.makeHomeDir {
-          entryType = "session"; control = "required"; path = "${pkgs.pam}/lib/security/pam_mkhomedir.so";
+          moduleType = "session"; control = "required"; path = "${pkgs.pam}/lib/security/pam_mkhomedir.so";
           arguments = ["silent" "skel=${config.security.pam.makeHomeDir.skelDirectory}" "umask=0022"];
         }) ++ (optional cfg.updateWtmp {
-          entryType = "session"; control = "required"; path = "${pkgs.pam}/lib/security/pam_lastlog.so"; arguments = [ "silent" ];
+          moduleType = "session"; control = "required"; path = "${pkgs.pam}/lib/security/pam_lastlog.so"; arguments = [ "silent" ];
         }) ++ (optional config.security.pam.enableEcryptfs {
-          entryType = "session"; control = "optional"; path = "${pkgs.ecryptfs}/lib/security/pam_ecryptfs.so";
+          moduleType = "session"; control = "optional"; path = "${pkgs.ecryptfs}/lib/security/pam_ecryptfs.so";
         }) ++ (optional cfg.pamMount {
-          entryType = "session"; control = "optional"; path = "${pkgs.pam_mount}/lib/security/pam_mount.so";
+          moduleType = "session"; control = "optional"; path = "${pkgs.pam_mount}/lib/security/pam_mount.so";
         }) ++ (optional use_ldap {
-          entryType = "session"; control = "optional"; path = "${pam_ldap}/lib/security/pam_ldap.so";
+          moduleType = "session"; control = "optional"; path = "${pam_ldap}/lib/security/pam_ldap.so";
         }) ++ (optional config.services.sssd.enable {
-          entryType = "session"; control = "optional"; path = "${pkgs.sssd}/lib/security/pam_sss.so";
+          moduleType = "session"; control = "optional"; path = "${pkgs.sssd}/lib/security/pam_sss.so";
         }) ++ (optional config.krb5.enable {
-          entryType = "session"; control = "optional"; path = "${pam_krb5}/lib/security/pam_krb5.so";
+          moduleType = "session"; control = "optional"; path = "${pam_krb5}/lib/security/pam_krb5.so";
         }) ++ (optional cfg.otpwAuth {
-          entryType = "session"; control = "optional"; path = "${pkgs.otpw}/lib/security/pam_otpw.so";
+          moduleType = "session"; control = "optional"; path = "${pkgs.otpw}/lib/security/pam_otpw.so";
         }) ++ (optional cfg.startSession {
-          entryType = "session"; control = "optional"; path = "${pkgs.systemd}/lib/security/pam_systemd.so";
+          moduleType = "session"; control = "optional"; path = "${pkgs.systemd}/lib/security/pam_systemd.so";
         }) ++ (optional cfg.forwardXAuth {
-          entryType = "session"; control = "optional"; path = "pam_xauth.so"; arguments = ["xauthpath=${pkgs.xorg.xauth}/bin/xauth" "systemuser=99"];
+          moduleType = "session"; control = "optional"; path = "pam_xauth.so"; arguments = ["xauthpath=${pkgs.xorg.xauth}/bin/xauth" "systemuser=99"];
         }) ++ (optional (cfg.limits != []) {
-          entryType = "session"; control = "required"; path = "${pkgs.pam}/lib/security/pam_limits.so"; arguments = ["conf=${makeLimitsConf cfg.limits}"];
+          moduleType = "session"; control = "required"; path = "${pkgs.pam}/lib/security/pam_limits.so"; arguments = ["conf=${makeLimitsConf cfg.limits}"];
         }) ++ (optional (cfg.showMotd && config.users.motd != null) {
-          entryType = "session"; control = "optional"; path = "${pkgs.pam}/lib/security/pam_motd.so"; arguments = ["motd=${motd}"];
+          moduleType = "session"; control = "optional"; path = "${pkgs.pam}/lib/security/pam_motd.so"; arguments = ["motd=${motd}"];
         }) ++ (optional (cfg.enableAppArmor && config.security.apparmor.enable) {
-          entryType = "session"; control = "optional"; path = "${pkgs.apparmor-pam}/lib/security/pam_apparmor.so"; arguments = ["order=user,group,default" "debug"];
+          moduleType = "session"; control = "optional"; path = "${pkgs.apparmor-pam}/lib/security/pam_apparmor.so"; arguments = ["order=user,group,default" "debug"];
         }) ++ (optional (cfg.enableKwallet) ({
-          entryType = "session"; control = "optional"; path = "${pkgs.plasma5.kwallet-pam}/lib/security/pam_kwallet5.so";
+          moduleType = "session"; control = "optional"; path = "${pkgs.plasma5.kwallet-pam}/lib/security/pam_kwallet5.so";
           arguments = "kwalletd=${pkgs.kdeFrameworks.kwallet.bin}/bin/kwalletd5";
         })) ++ (optional (cfg.enableGnomeKeyring) {
-          entryType = "session"; control = "optional"; path = "${pkgs.gnome3.gnome-keyring}/lib/security/pam_gnome_keyring.so"; arguments = ["auto_start"];
+          moduleType = "session"; control = "optional"; path = "${pkgs.gnome3.gnome-keyring}/lib/security/pam_gnome_keyring.so"; arguments = ["auto_start"];
         }) ++ (optional cfg.gnupg.enable {
-          entryType = "session"; control = "optional"; path = "${pkgs.pam_gnupg}/lib/security/pam_gnupg.so";
+          moduleType = "session"; control = "optional"; path = "${pkgs.pam_gnupg}/lib/security/pam_gnupg.so";
           arguments = optional cfg.gnupg.noAutostart "no-autostart";
         }) ++ (optional (config.virtualisation.lxc.lxcfs.enable) {
-          entryType = "session"; control = "optional"; path = "${pkgs.lxc}/lib/security/pam_cgfs.so"; arguments = [ "-c all" ];
+          moduleType = "session"; control = "optional"; path = "${pkgs.lxc}/lib/security/pam_cgfs.so"; arguments = [ "-c all" ];
         })
       );
     };
@@ -638,8 +647,8 @@ let
     controlToString = value:
       if isString value then value
       else concatStringsSep " " (mapAttrsToList (name: value: "${name}=${toString value}") value);
-    entryToString = { entryType, control, path, arguments}: concatStringsSep " " [
-      entryType (controlToString control) path (concatMapStringsSep " " argumentToString arguments)
+    entryToString = { moduleType, control, path, arguments}: concatStringsSep " " [
+      moduleType (controlToString control) path (concatMapStringsSep " " argumentToString arguments)
     ];
   in {
     name = "pam.d/${name}";
@@ -960,9 +969,9 @@ in {
     environment.etc = mapAttrs' makePAMService config.security.pam.services;
 
     security.pam.services = {
-      other.entries = concatMap (entryType: [
-        { inherit entryType; control = "required"; path = "pam_warn.so"; }
-        { inherit entryType; control = "required"; path = "pam_deny.so"; }
+      other.entries = concatMap (moduleType: [
+        { inherit moduleType; control = "required"; path = "pam_warn.so"; }
+        { inherit moduleType; control = "required"; path = "pam_deny.so"; }
       ]) [ "auth" "account" "password" "session" ];
 
       # Most of these should be moved to specific modules.
