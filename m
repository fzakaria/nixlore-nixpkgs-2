From: =?utf-8?q?Anselm_Sch=C3=BCler?= <mail@anselmschueler.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/modules/security/pam.nix: make more flexible
Date: Sun, 02 Apr 2023 16:43:39 +0000
Message-ID: <224381.patch.0ff85b5216e9@nixpkgs.nixlore.dev>
In-Reply-To: <224381@nixpkgs.nixlore.dev>
References: <224381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224381/commits/0ff85b5216e964c88678a8a439a13e4f16b0b91e
X-GitHub-Login: schuelermine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/pam.nix | 554 +++++++++++++++++----------------
 1 file changed, 279 insertions(+), 275 deletions(-)

diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
index 9b00b91e1281..39fc382fd9c5 100644
--- a/nixos/modules/security/pam.nix
+++ b/nixos/modules/security/pam.nix
@@ -8,6 +8,275 @@ with lib;
 let
   parentConfig = config;
 
+  # !!! TODO: move the LDAP stuff to the LDAP module, and the
+  # Samba stuff to the Samba module.  This requires that the PAM
+  # module provides the right hooks.
+  getText = config: cfg: (if isNull cfg.extraText then "" else cfg.extraText + "\n") + (if !isNull cfg.text then cfg.text
+    else ''
+      # Account management.
+    '' +
+    optionalString use_ldap ''
+      account sufficient ${pam_ldap}/lib/security/pam_ldap.so
+    '' +
+    optionalString cfg.mysqlAuth ''
+      account sufficient ${pkgs.pam_mysql}/lib/security/pam_mysql.so config_file=/etc/security/pam_mysql.conf
+    '' +
+    optionalString (config.services.sssd.enable && cfg.sssdStrictAccess==false) ''
+      account sufficient ${pkgs.sssd}/lib/security/pam_sss.so
+    '' +
+    optionalString (config.services.sssd.enable && cfg.sssdStrictAccess) ''
+      account [default=bad success=ok user_unknown=ignore] ${pkgs.sssd}/lib/security/pam_sss.so
+    '' +
+    optionalString config.security.pam.krb5.enable ''
+      account sufficient ${pam_krb5}/lib/security/pam_krb5.so
+    '' +
+    optionalString cfg.googleOsLoginAccountVerification ''
+      account [success=ok ignore=ignore default=die] ${pkgs.google-guest-oslogin}/lib/security/pam_oslogin_login.so
+      account [success=ok default=ignore] ${pkgs.google-guest-oslogin}/lib/security/pam_oslogin_admin.so
+    '' +
+    optionalString config.services.homed.enable ''
+      account sufficient ${config.systemd.package}/lib/security/pam_systemd_home.so
+    '' +
+    # The required pam_unix.so module has to come after all the sufficient modules
+    # because otherwise, the account lookup will fail if the user does not exist
+    # locally, for example with MySQL- or LDAP-auth.
+    ''
+      account required pam_unix.so
+
+      # Authentication management.
+    '' +
+    optionalString cfg.googleOsLoginAuthentication ''
+      auth [success=done perm_denied=die default=ignore] ${pkgs.google-guest-oslogin}/lib/security/pam_oslogin_login.so
+    '' +
+    optionalString cfg.rootOK ''
+      auth sufficient pam_rootok.so
+    '' +
+    optionalString cfg.requireWheel ''
+      auth required pam_wheel.so use_uid
+    '' +
+    optionalString cfg.logFailures ''
+      auth required pam_faillock.so
+    '' +
+    optionalString cfg.mysqlAuth ''
+      auth sufficient ${pkgs.pam_mysql}/lib/security/pam_mysql.so config_file=/etc/security/pam_mysql.conf
+    '' +
+    optionalString (config.security.pam.enableSSHAgentAuth && cfg.sshAgentAuth) ''
+      auth sufficient ${pkgs.pam_ssh_agent_auth}/libexec/pam_ssh_agent_auth.so file=${lib.concatStringsSep ":" config.services.openssh.authorizedKeysFiles}
+    '' +
+    (let p11 = config.security.pam.p11; in optionalString cfg.p11Auth ''
+      auth ${p11.control} ${pkgs.pam_p11}/lib/security/pam_p11.so ${pkgs.opensc}/lib/opensc-pkcs11.so
+    '') +
+    (let u2f = config.security.pam.u2f; in optionalString cfg.u2fAuth (''
+        auth ${u2f.control} ${pkgs.pam_u2f}/lib/security/pam_u2f.so ${optionalString u2f.debug "debug"} ${optionalString (u2f.authFile != null) "authfile=${u2f.authFile}"} ''
+          + ''${optionalString u2f.interactive "interactive"} ${optionalString u2f.cue "cue"} ${optionalString (u2f.appId != null) "appid=${u2f.appId}"} ${optionalString (u2f.origin != null) "origin=${u2f.origin}"}
+    '')) +
+    optionalString cfg.usbAuth ''
+      auth sufficient ${pkgs.pam_usb}/lib/security/pam_usb.so
+    '' +
+    (let ussh = config.security.pam.ussh; in optionalString (config.security.pam.ussh.enable && cfg.usshAuth) ''
+      auth ${ussh.control} ${pkgs.pam_ussh}/lib/security/pam_ussh.so ${optionalString (ussh.caFile != null) "ca_file=${ussh.caFile}"} ${optionalString (ussh.authorizedPrincipals != null) "authorized_principals=${ussh.authorizedPrincipals}"} ${optionalString (ussh.authorizedPrincipalsFile != null) "authorized_principals_file=${ussh.authorizedPrincipalsFile}"} ${optionalString (ussh.group != null) "group=${ussh.group}"}
+    '') +
+    (let oath = config.security.pam.oath; in optionalString cfg.oathAuth ''
+      auth requisite ${pkgs.oath-toolkit}/lib/security/pam_oath.so window=${toString oath.window} usersfile=${toString oath.usersFile} digits=${toString oath.digits}
+    '') +
+    (let yubi = config.security.pam.yubico; in optionalString cfg.yubicoAuth ''
+      auth ${yubi.control} ${pkgs.yubico-pam}/lib/security/pam_yubico.so mode=${toString yubi.mode} ${optionalString (yubi.challengeResponsePath != null) "chalresp_path=${yubi.challengeResponsePath}"} ${optionalString (yubi.mode == "client") "id=${toString yubi.id}"} ${optionalString yubi.debug "debug"}
+    '') +
+    optionalString cfg.fprintAuth ''
+      auth sufficient ${pkgs.fprintd}/lib/security/pam_fprintd.so
+    '' +
+    # Modules in this block require having the password set in PAM_AUTHTOK.
+    # pam_unix is marked as 'sufficient' on NixOS which means nothing will run
+    # after it succeeds. Certain modules need to run after pam_unix
+    # prompts the user for password so we run it once with 'optional' at an
+    # earlier point and it will run again with 'sufficient' further down.
+    # We use try_first_pass the second time to avoid prompting password twice.
+    #
+    # The same principle applies to systemd-homed
+    (optionalString ((cfg.unixAuth || config.services.homed.enable) &&
+      (config.security.pam.enableEcryptfs
+        || config.security.pam.enableFscrypt
+        || cfg.pamMount
+        || cfg.enableKwallet
+        || cfg.enableGnomeKeyring
+        || cfg.googleAuthenticator.enable
+        || cfg.gnupg.enable
+        || cfg.failDelay.enable
+        || cfg.duoSecurity.enable))
+      (
+        optionalString config.services.homed.enable ''
+          auth optional ${config.systemd.package}/lib/security/pam_systemd_home.so
+        '' +
+        optionalString cfg.unixAuth ''
+          auth optional pam_unix.so ${optionalString cfg.allowNullPassword "nullok"} ${optionalString cfg.nodelay "nodelay"} likeauth
+        '' +
+        optionalString config.security.pam.enableEcryptfs ''
+          auth optional ${pkgs.ecryptfs}/lib/security/pam_ecryptfs.so unwrap
+        '' +
+        optionalString config.security.pam.enableFscrypt ''
+          auth optional ${pkgs.fscrypt-experimental}/lib/security/pam_fscrypt.so
+        '' +
+        optionalString cfg.pamMount ''
+          auth optional ${pkgs.pam_mount}/lib/security/pam_mount.so disable_interactive
+        '' +
+        optionalString cfg.enableKwallet ''
+          auth optional ${pkgs.plasma5Packages.kwallet-pam}/lib/security/pam_kwallet5.so kwalletd=${pkgs.plasma5Packages.kwallet.bin}/bin/kwalletd5
+        '' +
+        optionalString cfg.enableGnomeKeyring ''
+          auth optional ${pkgs.gnome.gnome-keyring}/lib/security/pam_gnome_keyring.so
+        '' +
+        optionalString cfg.gnupg.enable ''
+          auth optional ${pkgs.pam_gnupg}/lib/security/pam_gnupg.so ${optionalString cfg.gnupg.storeOnly " store-only"}
+        '' +
+        optionalString cfg.failDelay.enable ''
+          auth optional ${pkgs.pam}/lib/security/pam_faildelay.so delay=${toString cfg.failDelay.delay}
+        '' +
+        optionalString cfg.googleAuthenticator.enable ''
+          auth required ${pkgs.google-authenticator}/lib/security/pam_google_authenticator.so no_increment_hotp
+        '' +
+        optionalString cfg.duoSecurity.enable ''
+          auth required ${pkgs.duo-unix}/lib/security/pam_duo.so
+        ''
+      )) +
+    optionalString config.services.homed.enable ''
+      auth sufficient ${config.systemd.package}/lib/security/pam_systemd_home.so
+    '' +
+    optionalString cfg.unixAuth ''
+      auth sufficient pam_unix.so ${optionalString cfg.allowNullPassword "nullok"} ${optionalString cfg.nodelay "nodelay"} likeauth try_first_pass
+    '' +
+    optionalString cfg.otpwAuth ''
+      auth sufficient ${pkgs.otpw}/lib/security/pam_otpw.so
+    '' +
+    optionalString use_ldap ''
+      auth sufficient ${pam_ldap}/lib/security/pam_ldap.so use_first_pass
+    '' +
+    optionalString config.services.sssd.enable ''
+      auth sufficient ${pkgs.sssd}/lib/security/pam_sss.so use_first_pass
+    '' +
+    optionalString config.security.pam.krb5.enable ''
+      auth [default=ignore success=1 service_err=reset] ${pam_krb5}/lib/security/pam_krb5.so use_first_pass
+      auth [default=die success=done] ${pam_ccreds}/lib/security/pam_ccreds.so action=validate use_first_pass
+      auth sufficient ${pam_ccreds}/lib/security/pam_ccreds.so action=store use_first_pass
+    '' +
+    ''
+      auth required pam_deny.so
+
+      # Password management.
+    '' +
+    optionalString config.services.homed.enable ''
+      password sufficient ${config.systemd.package}/lib/security/pam_systemd_home.so
+    '' + ''
+      password sufficient pam_unix.so nullok sha512
+    '' +
+    optionalString config.security.pam.enableEcryptfs ''
+      password optional ${pkgs.ecryptfs}/lib/security/pam_ecryptfs.so
+    '' +
+    optionalString config.security.pam.enableFscrypt ''
+      password optional ${pkgs.fscrypt-experimental}/lib/security/pam_fscrypt.so
+    '' +
+    optionalString cfg.pamMount ''
+      password optional ${pkgs.pam_mount}/lib/security/pam_mount.so
+    '' +
+    optionalString use_ldap ''
+      password sufficient ${pam_ldap}/lib/security/pam_ldap.so
+    '' +
+    optionalString cfg.mysqlAuth ''
+      password sufficient ${pkgs.pam_mysql}/lib/security/pam_mysql.so config_file=/etc/security/pam_mysql.conf
+    '' +
+    optionalString config.services.sssd.enable ''
+      password sufficient ${pkgs.sssd}/lib/security/pam_sss.so use_authtok
+    '' +
+    optionalString config.security.pam.krb5.enable ''
+      password sufficient ${pam_krb5}/lib/security/pam_krb5.so use_first_pass
+    '' +
+    optionalString cfg.enableGnomeKeyring ''
+      password optional ${pkgs.gnome.gnome-keyring}/lib/security/pam_gnome_keyring.so use_authtok
+    '' +
+    ''
+
+      # Session management.
+    '' +
+    optionalString cfg.setEnvironment ''
+      session required pam_env.so conffile=/etc/pam/environment readenv=0
+    '' +
+    ''
+      session required pam_unix.so
+    '' +
+    optionalString cfg.setLoginUid ''
+      session ${if config.boot.isContainer then "optional" else "required"} pam_loginuid.so
+    '' +
+    optionalString cfg.ttyAudit.enable (lib.concatStringsSep " \\\n  " ([
+      "session required ${pkgs.pam}/lib/security/pam_tty_audit.so"
+    ] ++ optional cfg.ttyAudit.openOnly "open_only"
+    ++ optional (cfg.ttyAudit.enablePattern != null) "enable=${cfg.ttyAudit.enablePattern}"
+    ++ optional (cfg.ttyAudit.disablePattern != null) "disable=${cfg.ttyAudit.disablePattern}"
+    )) +
+    optionalString config.services.homed.enable ''
+      session required ${config.systemd.package}/lib/security/pam_systemd_home.so
+    '' +
+    optionalString cfg.makeHomeDir ''
+      session required ${pkgs.pam}/lib/security/pam_mkhomedir.so silent skel=${config.security.pam.makeHomeDir.skelDirectory} umask=0077
+    '' +
+    optionalString cfg.updateWtmp ''
+      session required ${pkgs.pam}/lib/security/pam_lastlog.so silent
+    '' +
+    optionalString config.security.pam.enableEcryptfs ''
+      session optional ${pkgs.ecryptfs}/lib/security/pam_ecryptfs.so
+    '' +
+    optionalString config.security.pam.enableFscrypt ''
+      # Work around https://github.com/systemd/systemd/issues/8598
+      # Skips the pam_fscrypt module for systemd-user sessions which do not have a password
+      # anyways.
+      # See also https://github.com/google/fscrypt/issues/95
+      session [success=1 default=ignore] pam_succeed_if.so service = systemd-user
+      session optional ${pkgs.fscrypt-experimental}/lib/security/pam_fscrypt.so
+    '' +
+    optionalString cfg.pamMount ''
+      session optional ${pkgs.pam_mount}/lib/security/pam_mount.so disable_interactive
+    '' +
+    optionalString use_ldap ''
+      session optional ${pam_ldap}/lib/security/pam_ldap.so
+    '' +
+    optionalString cfg.mysqlAuth ''
+      session optional ${pkgs.pam_mysql}/lib/security/pam_mysql.so config_file=/etc/security/pam_mysql.conf
+    '' +
+    optionalString config.services.sssd.enable ''
+      session optional ${pkgs.sssd}/lib/security/pam_sss.so
+    '' +
+    optionalString config.security.pam.krb5.enable ''
+      session optional ${pam_krb5}/lib/security/pam_krb5.so
+    '' +
+    optionalString cfg.otpwAuth ''
+      session optional ${pkgs.otpw}/lib/security/pam_otpw.so
+    '' +
+    optionalString cfg.startSession ''
+      session optional ${config.systemd.package}/lib/security/pam_systemd.so
+    '' +
+    optionalString cfg.forwardXAuth ''
+      session optional pam_xauth.so xauthpath=${pkgs.xorg.xauth}/bin/xauth systemuser=99
+    '' +
+    optionalString (cfg.limits != []) ''
+      session required ${pkgs.pam}/lib/security/pam_limits.so conf=${makeLimitsConf cfg.limits}
+    '' +
+    optionalString (cfg.showMotd && (config.users.motd != null || config.users.motdFile != null)) ''
+      session optional ${pkgs.pam}/lib/security/pam_motd.so motd=${motd}
+    '' +
+    optionalString (cfg.enableAppArmor && config.security.apparmor.enable) ''
+      session optional ${pkgs.apparmor-pam}/lib/security/pam_apparmor.so order=user,group,default debug
+    '' +
+    optionalString (cfg.enableKwallet) ''
+      session optional ${pkgs.plasma5Packages.kwallet-pam}/lib/security/pam_kwallet5.so kwalletd=${pkgs.plasma5Packages.kwallet.bin}/bin/kwalletd5
+    '' +
+    optionalString (cfg.enableGnomeKeyring) ''
+      session optional ${pkgs.gnome.gnome-keyring}/lib/security/pam_gnome_keyring.so auto_start
+    '' +
+    optionalString cfg.gnupg.enable ''
+      session optional ${pkgs.pam_gnupg}/lib/security/pam_gnupg.so ${optionalString cfg.gnupg.noAutostart " no-autostart"}
+    '' +
+    optionalString (config.virtualisation.lxc.lxcfs.enable) ''
+      session optional ${pkgs.lxc}/lib/security/pam_cgfs.so -c all
+    '');
+
   pamOpts = { config, name, ... }: let cfg = config; in let config = parentConfig; in {
 
     options = {
@@ -448,9 +717,15 @@ let
 
       text = mkOption {
         type = types.nullOr types.lines;
+        default = null;
         description = lib.mdDoc "Contents of the PAM service file.";
       };
 
+      extraText = mkOption {
+        type = types.nullOr types.lines;
+        default = null;
+        description = lib.mdDoc "Extra contents to append to the PAM service file.";
+      };
     };
 
     # The resulting /etc/pam.d/* file contents are verified in
@@ -460,277 +735,6 @@ let
       name = mkDefault name;
       setLoginUid = mkDefault cfg.startSession;
       limits = mkDefault config.security.pam.loginLimits;
-
-      # !!! TODO: move the LDAP stuff to the LDAP module, and the
-      # Samba stuff to the Samba module.  This requires that the PAM
-      # module provides the right hooks.
-      text = mkDefault
-        (
-          ''
-            # Account management.
-          '' +
-          optionalString use_ldap ''
-            account sufficient ${pam_ldap}/lib/security/pam_ldap.so
-          '' +
-          optionalString cfg.mysqlAuth ''
-            account sufficient ${pkgs.pam_mysql}/lib/security/pam_mysql.so config_file=/etc/security/pam_mysql.conf
-          '' +
-          optionalString (config.services.sssd.enable && cfg.sssdStrictAccess==false) ''
-            account sufficient ${pkgs.sssd}/lib/security/pam_sss.so
-          '' +
-          optionalString (config.services.sssd.enable && cfg.sssdStrictAccess) ''
-            account [default=bad success=ok user_unknown=ignore] ${pkgs.sssd}/lib/security/pam_sss.so
-          '' +
-          optionalString config.security.pam.krb5.enable ''
-            account sufficient ${pam_krb5}/lib/security/pam_krb5.so
-          '' +
-          optionalString cfg.googleOsLoginAccountVerification ''
-            account [success=ok ignore=ignore default=die] ${pkgs.google-guest-oslogin}/lib/security/pam_oslogin_login.so
-            account [success=ok default=ignore] ${pkgs.google-guest-oslogin}/lib/security/pam_oslogin_admin.so
-          '' +
-          optionalString config.services.homed.enable ''
-            account sufficient ${config.systemd.package}/lib/security/pam_systemd_home.so
-          '' +
-          # The required pam_unix.so module has to come after all the sufficient modules
-          # because otherwise, the account lookup will fail if the user does not exist
-          # locally, for example with MySQL- or LDAP-auth.
-          ''
-            account required pam_unix.so
-
-            # Authentication management.
-          '' +
-          optionalString cfg.googleOsLoginAuthentication ''
-            auth [success=done perm_denied=die default=ignore] ${pkgs.google-guest-oslogin}/lib/security/pam_oslogin_login.so
-          '' +
-          optionalString cfg.rootOK ''
-            auth sufficient pam_rootok.so
-          '' +
-          optionalString cfg.requireWheel ''
-            auth required pam_wheel.so use_uid
-          '' +
-          optionalString cfg.logFailures ''
-            auth required pam_faillock.so
-          '' +
-          optionalString cfg.mysqlAuth ''
-            auth sufficient ${pkgs.pam_mysql}/lib/security/pam_mysql.so config_file=/etc/security/pam_mysql.conf
-          '' +
-          optionalString (config.security.pam.enableSSHAgentAuth && cfg.sshAgentAuth) ''
-            auth sufficient ${pkgs.pam_ssh_agent_auth}/libexec/pam_ssh_agent_auth.so file=${lib.concatStringsSep ":" config.services.openssh.authorizedKeysFiles}
-          '' +
-          (let p11 = config.security.pam.p11; in optionalString cfg.p11Auth ''
-            auth ${p11.control} ${pkgs.pam_p11}/lib/security/pam_p11.so ${pkgs.opensc}/lib/opensc-pkcs11.so
-          '') +
-          (let u2f = config.security.pam.u2f; in optionalString cfg.u2fAuth (''
-              auth ${u2f.control} ${pkgs.pam_u2f}/lib/security/pam_u2f.so ${optionalString u2f.debug "debug"} ${optionalString (u2f.authFile != null) "authfile=${u2f.authFile}"} ''
-                + ''${optionalString u2f.interactive "interactive"} ${optionalString u2f.cue "cue"} ${optionalString (u2f.appId != null) "appid=${u2f.appId}"} ${optionalString (u2f.origin != null) "origin=${u2f.origin}"}
-          '')) +
-          optionalString cfg.usbAuth ''
-            auth sufficient ${pkgs.pam_usb}/lib/security/pam_usb.so
-          '' +
-          (let ussh = config.security.pam.ussh; in optionalString (config.security.pam.ussh.enable && cfg.usshAuth) ''
-            auth ${ussh.control} ${pkgs.pam_ussh}/lib/security/pam_ussh.so ${optionalString (ussh.caFile != null) "ca_file=${ussh.caFile}"} ${optionalString (ussh.authorizedPrincipals != null) "authorized_principals=${ussh.authorizedPrincipals}"} ${optionalString (ussh.authorizedPrincipalsFile != null) "authorized_principals_file=${ussh.authorizedPrincipalsFile}"} ${optionalString (ussh.group != null) "group=${ussh.group}"}
-          '') +
-          (let oath = config.security.pam.oath; in optionalString cfg.oathAuth ''
-            auth requisite ${pkgs.oath-toolkit}/lib/security/pam_oath.so window=${toString oath.window} usersfile=${toString oath.usersFile} digits=${toString oath.digits}
-          '') +
-          (let yubi = config.security.pam.yubico; in optionalString cfg.yubicoAuth ''
-            auth ${yubi.control} ${pkgs.yubico-pam}/lib/security/pam_yubico.so mode=${toString yubi.mode} ${optionalString (yubi.challengeResponsePath != null) "chalresp_path=${yubi.challengeResponsePath}"} ${optionalString (yubi.mode == "client") "id=${toString yubi.id}"} ${optionalString yubi.debug "debug"}
-          '') +
-          optionalString cfg.fprintAuth ''
-            auth sufficient ${pkgs.fprintd}/lib/security/pam_fprintd.so
-          '' +
-          # Modules in this block require having the password set in PAM_AUTHTOK.
-          # pam_unix is marked as 'sufficient' on NixOS which means nothing will run
-          # after it succeeds. Certain modules need to run after pam_unix
-          # prompts the user for password so we run it once with 'optional' at an
-          # earlier point and it will run again with 'sufficient' further down.
-          # We use try_first_pass the second time to avoid prompting password twice.
-          #
-          # The same principle applies to systemd-homed
-          (optionalString ((cfg.unixAuth || config.services.homed.enable) &&
-            (config.security.pam.enableEcryptfs
-              || config.security.pam.enableFscrypt
-              || cfg.pamMount
-              || cfg.enableKwallet
-              || cfg.enableGnomeKeyring
-              || cfg.googleAuthenticator.enable
-              || cfg.gnupg.enable
-              || cfg.failDelay.enable
-              || cfg.duoSecurity.enable))
-            (
-              optionalString config.services.homed.enable ''
-                auth optional ${config.systemd.package}/lib/security/pam_systemd_home.so
-              '' +
-              optionalString cfg.unixAuth ''
-                auth optional pam_unix.so ${optionalString cfg.allowNullPassword "nullok"} ${optionalString cfg.nodelay "nodelay"} likeauth
-              '' +
-              optionalString config.security.pam.enableEcryptfs ''
-                auth optional ${pkgs.ecryptfs}/lib/security/pam_ecryptfs.so unwrap
-              '' +
-              optionalString config.security.pam.enableFscrypt ''
-                auth optional ${pkgs.fscrypt-experimental}/lib/security/pam_fscrypt.so
-              '' +
-              optionalString cfg.pamMount ''
-                auth optional ${pkgs.pam_mount}/lib/security/pam_mount.so disable_interactive
-              '' +
-              optionalString cfg.enableKwallet ''
-               auth optional ${pkgs.plasma5Packages.kwallet-pam}/lib/security/pam_kwallet5.so kwalletd=${pkgs.plasma5Packages.kwallet.bin}/bin/kwalletd5
-              '' +
-              optionalString cfg.enableGnomeKeyring ''
-                auth optional ${pkgs.gnome.gnome-keyring}/lib/security/pam_gnome_keyring.so
-              '' +
-              optionalString cfg.gnupg.enable ''
-                auth optional ${pkgs.pam_gnupg}/lib/security/pam_gnupg.so ${optionalString cfg.gnupg.storeOnly " store-only"}
-              '' +
-              optionalString cfg.failDelay.enable ''
-                auth optional ${pkgs.pam}/lib/security/pam_faildelay.so delay=${toString cfg.failDelay.delay}
-              '' +
-              optionalString cfg.googleAuthenticator.enable ''
-                auth required ${pkgs.google-authenticator}/lib/security/pam_google_authenticator.so no_increment_hotp
-              '' +
-              optionalString cfg.duoSecurity.enable ''
-                auth required ${pkgs.duo-unix}/lib/security/pam_duo.so
-              ''
-            )) +
-          optionalString config.services.homed.enable ''
-            auth sufficient ${config.systemd.package}/lib/security/pam_systemd_home.so
-          '' +
-          optionalString cfg.unixAuth ''
-            auth sufficient pam_unix.so ${optionalString cfg.allowNullPassword "nullok"} ${optionalString cfg.nodelay "nodelay"} likeauth try_first_pass
-          '' +
-          optionalString cfg.otpwAuth ''
-            auth sufficient ${pkgs.otpw}/lib/security/pam_otpw.so
-          '' +
-          optionalString use_ldap ''
-            auth sufficient ${pam_ldap}/lib/security/pam_ldap.so use_first_pass
-          '' +
-          optionalString config.services.sssd.enable ''
-            auth sufficient ${pkgs.sssd}/lib/security/pam_sss.so use_first_pass
-          '' +
-          optionalString config.security.pam.krb5.enable ''
-            auth [default=ignore success=1 service_err=reset] ${pam_krb5}/lib/security/pam_krb5.so use_first_pass
-            auth [default=die success=done] ${pam_ccreds}/lib/security/pam_ccreds.so action=validate use_first_pass
-            auth sufficient ${pam_ccreds}/lib/security/pam_ccreds.so action=store use_first_pass
-          '' +
-          ''
-            auth required pam_deny.so
-
-            # Password management.
-          '' +
-          optionalString config.services.homed.enable ''
-            password sufficient ${config.systemd.package}/lib/security/pam_systemd_home.so
-          '' + ''
-            password sufficient pam_unix.so nullok sha512
-          '' +
-          optionalString config.security.pam.enableEcryptfs ''
-            password optional ${pkgs.ecryptfs}/lib/security/pam_ecryptfs.so
-          '' +
-          optionalString config.security.pam.enableFscrypt ''
-            password optional ${pkgs.fscrypt-experimental}/lib/security/pam_fscrypt.so
-          '' +
-          optionalString cfg.pamMount ''
-            password optional ${pkgs.pam_mount}/lib/security/pam_mount.so
-          '' +
-          optionalString use_ldap ''
-            password sufficient ${pam_ldap}/lib/security/pam_ldap.so
-          '' +
-          optionalString cfg.mysqlAuth ''
-            password sufficient ${pkgs.pam_mysql}/lib/security/pam_mysql.so config_file=/etc/security/pam_mysql.conf
-          '' +
-          optionalString config.services.sssd.enable ''
-            password sufficient ${pkgs.sssd}/lib/security/pam_sss.so use_authtok
-          '' +
-          optionalString config.security.pam.krb5.enable ''
-            password sufficient ${pam_krb5}/lib/security/pam_krb5.so use_first_pass
-          '' +
-          optionalString cfg.enableGnomeKeyring ''
-            password optional ${pkgs.gnome.gnome-keyring}/lib/security/pam_gnome_keyring.so use_authtok
-          '' +
-          ''
-
-            # Session management.
-          '' +
-          optionalString cfg.setEnvironment ''
-            session required pam_env.so conffile=/etc/pam/environment readenv=0
-          '' +
-          ''
-            session required pam_unix.so
-          '' +
-          optionalString cfg.setLoginUid ''
-            session ${if config.boot.isContainer then "optional" else "required"} pam_loginuid.so
-          '' +
-          optionalString cfg.ttyAudit.enable (concatStringsSep " \\\n  " ([
-            "session required ${pkgs.pam}/lib/security/pam_tty_audit.so"
-          ] ++ optional cfg.ttyAudit.openOnly "open_only"
-          ++ optional (cfg.ttyAudit.enablePattern != null) "enable=${cfg.ttyAudit.enablePattern}"
-          ++ optional (cfg.ttyAudit.disablePattern != null) "disable=${cfg.ttyAudit.disablePattern}"
-          )) +
-          optionalString config.services.homed.enable ''
-            session required ${config.systemd.package}/lib/security/pam_systemd_home.so
-          '' +
-          optionalString cfg.makeHomeDir ''
-            session required ${pkgs.pam}/lib/security/pam_mkhomedir.so silent skel=${config.security.pam.makeHomeDir.skelDirectory} umask=0077
-          '' +
-          optionalString cfg.updateWtmp ''
-            session required ${pkgs.pam}/lib/security/pam_lastlog.so silent
-          '' +
-          optionalString config.security.pam.enableEcryptfs ''
-            session optional ${pkgs.ecryptfs}/lib/security/pam_ecryptfs.so
-          '' +
-          optionalString config.security.pam.enableFscrypt ''
-            # Work around https://github.com/systemd/systemd/issues/8598
-            # Skips the pam_fscrypt module for systemd-user sessions which do not have a password
-            # anyways.
-            # See also https://github.com/google/fscrypt/issues/95
-            session [success=1 default=ignore] pam_succeed_if.so service = systemd-user
-            session optional ${pkgs.fscrypt-experimental}/lib/security/pam_fscrypt.so
-          '' +
-          optionalString cfg.pamMount ''
-            session optional ${pkgs.pam_mount}/lib/security/pam_mount.so disable_interactive
-          '' +
-          optionalString use_ldap ''
-            session optional ${pam_ldap}/lib/security/pam_ldap.so
-          '' +
-          optionalString cfg.mysqlAuth ''
-            session optional ${pkgs.pam_mysql}/lib/security/pam_mysql.so config_file=/etc/security/pam_mysql.conf
-          '' +
-          optionalString config.services.sssd.enable ''
-            session optional ${pkgs.sssd}/lib/security/pam_sss.so
-          '' +
-          optionalString config.security.pam.krb5.enable ''
-            session optional ${pam_krb5}/lib/security/pam_krb5.so
-          '' +
-          optionalString cfg.otpwAuth ''
-            session optional ${pkgs.otpw}/lib/security/pam_otpw.so
-          '' +
-          optionalString cfg.startSession ''
-            session optional ${config.systemd.package}/lib/security/pam_systemd.so
-          '' +
-          optionalString cfg.forwardXAuth ''
-            session optional pam_xauth.so xauthpath=${pkgs.xorg.xauth}/bin/xauth systemuser=99
-          '' +
-          optionalString (cfg.limits != []) ''
-            session required ${pkgs.pam}/lib/security/pam_limits.so conf=${makeLimitsConf cfg.limits}
-          '' +
-          optionalString (cfg.showMotd && (config.users.motd != null || config.users.motdFile != null)) ''
-            session optional ${pkgs.pam}/lib/security/pam_motd.so motd=${motd}
-          '' +
-          optionalString (cfg.enableAppArmor && config.security.apparmor.enable) ''
-            session optional ${pkgs.apparmor-pam}/lib/security/pam_apparmor.so order=user,group,default debug
-          '' +
-          optionalString (cfg.enableKwallet) ''
-            session optional ${pkgs.plasma5Packages.kwallet-pam}/lib/security/pam_kwallet5.so kwalletd=${pkgs.plasma5Packages.kwallet.bin}/bin/kwalletd5
-          '' +
-          optionalString (cfg.enableGnomeKeyring) ''
-            session optional ${pkgs.gnome.gnome-keyring}/lib/security/pam_gnome_keyring.so auto_start
-          '' +
-          optionalString cfg.gnupg.enable ''
-            session optional ${pkgs.pam_gnupg}/lib/security/pam_gnupg.so ${optionalString cfg.gnupg.noAutostart " no-autostart"}
-          '' +
-          optionalString (config.virtualisation.lxc.lxcfs.enable) ''
-            session optional ${pkgs.lxc}/lib/security/pam_cgfs.so -c all
-          ''
-        );
     };
 
   };
@@ -744,7 +748,7 @@ let
   # Create a limits.conf(5) file.
   makeLimitsConf = limits:
     pkgs.writeText "limits.conf"
-       (concatMapStrings ({ domain, type, item, value }:
+       (lib.concatMapStrings ({ domain, type, item, value }:
          "${domain} ${type} ${item} ${toString value}\n")
          limits);
 
@@ -797,9 +801,9 @@ let
          then pkgs.writeText "motd" config.users.motd
          else config.users.motdFile;
 
-  makePAMService = name: service:
+  makePAMService = config: name: service:
     { name = "pam.d/${name}";
-      value.source = pkgs.writeText "${name}.pam" service.text;
+      value.source = pkgs.writeText "${name}.pam" (getText config service);
     };
 
 in
@@ -1263,7 +1267,7 @@ in
       };
     };
 
-    environment.etc = mapAttrs' makePAMService config.security.pam.services;
+    environment.etc = mapAttrs' (makePAMService config) config.security.pam.services;
 
     security.pam.services =
       { other.text =
