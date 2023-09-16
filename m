From: "Majiir Paktu" <majiir@nabaal.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/15] nixos/pam: automatically populate rule type
Date: Sat, 16 Sep 2023 21:58:58 +0000
Message-ID: <255547.patch.3c85d159f780@nixpkgs.nixlore.dev>
In-Reply-To: <255547@nixpkgs.nixlore.dev>
References: <255547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255547/commits/3c85d159f780250cd95cc0f50b13ad169399b92b
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Eliminates a redundancy between the 'rules' suboptions and the type
specified in each rule.

We eventually want to give each rule a name so that we can merge config
overrides. The PAM name is a natural choice for rule name, but a PAM is
often used in multiple rule types. Organizing rules by type and rule
name avoids name collisions.
---
 nixos/modules/security/pam.nix | 174 +++++++++++++++++----------------
 1 file changed, 88 insertions(+), 86 deletions(-)

diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
index 4e12d7fc0691..87b5afcf0bdc 100644
--- a/nixos/modules/security/pam.nix
+++ b/nixos/modules/security/pam.nix
@@ -503,7 +503,9 @@ let
 
       text = let
         formatRules = type: pipe cfg.rules.${type} [
-          (map (removeSuffix "\n"))
+          (map (rule: concatStringsSep " "
+            [ type (removeSuffix "\n" rule) ]
+          ))
           (concatStringsSep "\n")
         ];
       in mkDefault ''
@@ -526,78 +528,78 @@ let
       rules = {
         account =
           optional use_ldap ''
-            account sufficient ${pam_ldap}/lib/security/pam_ldap.so
+            sufficient ${pam_ldap}/lib/security/pam_ldap.so
           '' ++
           optional cfg.mysqlAuth ''
-            account sufficient ${pkgs.pam_mysql}/lib/security/pam_mysql.so config_file=/etc/security/pam_mysql.conf
+            sufficient ${pkgs.pam_mysql}/lib/security/pam_mysql.so config_file=/etc/security/pam_mysql.conf
           '' ++
           optional config.services.kanidm.enablePam ''
-            account sufficient ${pkgs.kanidm}/lib/pam_kanidm.so ignore_unknown_user
+            sufficient ${pkgs.kanidm}/lib/pam_kanidm.so ignore_unknown_user
           '' ++
           optional config.services.sssd.enable ''
-            account ${if cfg.sssdStrictAccess then "[default=bad success=ok user_unknown=ignore]" else "sufficient"} ${pkgs.sssd}/lib/security/pam_sss.so
+            ${if cfg.sssdStrictAccess then "[default=bad success=ok user_unknown=ignore]" else "sufficient"} ${pkgs.sssd}/lib/security/pam_sss.so
           '' ++
           optional config.security.pam.krb5.enable ''
-            account sufficient ${pam_krb5}/lib/security/pam_krb5.so
+            sufficient ${pam_krb5}/lib/security/pam_krb5.so
           '' ++
           optional cfg.googleOsLoginAccountVerification ''
-            account [success=ok ignore=ignore default=die] ${pkgs.google-guest-oslogin}/lib/security/pam_oslogin_login.so
+            [success=ok ignore=ignore default=die] ${pkgs.google-guest-oslogin}/lib/security/pam_oslogin_login.so
           '' ++
           optional cfg.googleOsLoginAccountVerification ''
-            account [success=ok default=ignore] ${pkgs.google-guest-oslogin}/lib/security/pam_oslogin_admin.so
+            [success=ok default=ignore] ${pkgs.google-guest-oslogin}/lib/security/pam_oslogin_admin.so
           '' ++
           optional config.services.homed.enable ''
-            account sufficient ${config.systemd.package}/lib/security/pam_systemd_home.so
+            sufficient ${config.systemd.package}/lib/security/pam_systemd_home.so
           '' ++
           # The required pam_unix.so module has to come after all the sufficient modules
           # because otherwise, the account lookup will fail if the user does not exist
           # locally, for example with MySQL- or LDAP-auth.
           singleton ''
-            account required pam_unix.so
+            required pam_unix.so
           '';
 
         auth =
           optional cfg.googleOsLoginAuthentication ''
-            auth [success=done perm_denied=die default=ignore] ${pkgs.google-guest-oslogin}/lib/security/pam_oslogin_login.so
+            [success=done perm_denied=die default=ignore] ${pkgs.google-guest-oslogin}/lib/security/pam_oslogin_login.so
           '' ++
           optional cfg.rootOK ''
-            auth sufficient pam_rootok.so
+            sufficient pam_rootok.so
           '' ++
           optional cfg.requireWheel ''
-            auth required pam_wheel.so use_uid
+            required pam_wheel.so use_uid
           '' ++
           optional cfg.logFailures ''
-            auth required pam_faillock.so
+            required pam_faillock.so
           '' ++
           optional cfg.mysqlAuth ''
-            auth sufficient ${pkgs.pam_mysql}/lib/security/pam_mysql.so config_file=/etc/security/pam_mysql.conf
+            sufficient ${pkgs.pam_mysql}/lib/security/pam_mysql.so config_file=/etc/security/pam_mysql.conf
           '' ++
           optional (config.security.pam.enableSSHAgentAuth && cfg.sshAgentAuth) ''
-            auth sufficient ${pkgs.pam_ssh_agent_auth}/libexec/pam_ssh_agent_auth.so file=${lib.concatStringsSep ":" config.services.openssh.authorizedKeysFiles}
+            sufficient ${pkgs.pam_ssh_agent_auth}/libexec/pam_ssh_agent_auth.so file=${lib.concatStringsSep ":" config.services.openssh.authorizedKeysFiles}
           '' ++
           (let p11 = config.security.pam.p11; in optional cfg.p11Auth ''
-            auth ${p11.control} ${pkgs.pam_p11}/lib/security/pam_p11.so ${pkgs.opensc}/lib/opensc-pkcs11.so
+            ${p11.control} ${pkgs.pam_p11}/lib/security/pam_p11.so ${pkgs.opensc}/lib/opensc-pkcs11.so
           '') ++
           (let u2f = config.security.pam.u2f; in optional cfg.u2fAuth ''
-            auth ${u2f.control} ${pkgs.pam_u2f}/lib/security/pam_u2f.so ${optionalString u2f.debug "debug"} ${optionalString (u2f.authFile != null) "authfile=${u2f.authFile}"} ${optionalString u2f.interactive "interactive"} ${optionalString u2f.cue "cue"} ${optionalString (u2f.appId != null) "appid=${u2f.appId}"} ${optionalString (u2f.origin != null) "origin=${u2f.origin}"}
+            ${u2f.control} ${pkgs.pam_u2f}/lib/security/pam_u2f.so ${optionalString u2f.debug "debug"} ${optionalString (u2f.authFile != null) "authfile=${u2f.authFile}"} ${optionalString u2f.interactive "interactive"} ${optionalString u2f.cue "cue"} ${optionalString (u2f.appId != null) "appid=${u2f.appId}"} ${optionalString (u2f.origin != null) "origin=${u2f.origin}"}
           '') ++
           optional cfg.usbAuth ''
-            auth sufficient ${pkgs.pam_usb}/lib/security/pam_usb.so
+            sufficient ${pkgs.pam_usb}/lib/security/pam_usb.so
           '' ++
           (let ussh = config.security.pam.ussh; in optional (config.security.pam.ussh.enable && cfg.usshAuth) ''
-            auth ${ussh.control} ${pkgs.pam_ussh}/lib/security/pam_ussh.so ${optionalString (ussh.caFile != null) "ca_file=${ussh.caFile}"} ${optionalString (ussh.authorizedPrincipals != null) "authorized_principals=${ussh.authorizedPrincipals}"} ${optionalString (ussh.authorizedPrincipalsFile != null) "authorized_principals_file=${ussh.authorizedPrincipalsFile}"} ${optionalString (ussh.group != null) "group=${ussh.group}"}
+            ${ussh.control} ${pkgs.pam_ussh}/lib/security/pam_ussh.so ${optionalString (ussh.caFile != null) "ca_file=${ussh.caFile}"} ${optionalString (ussh.authorizedPrincipals != null) "authorized_principals=${ussh.authorizedPrincipals}"} ${optionalString (ussh.authorizedPrincipalsFile != null) "authorized_principals_file=${ussh.authorizedPrincipalsFile}"} ${optionalString (ussh.group != null) "group=${ussh.group}"}
           '') ++
           (let oath = config.security.pam.oath; in optional cfg.oathAuth ''
-            auth requisite ${pkgs.oath-toolkit}/lib/security/pam_oath.so window=${toString oath.window} usersfile=${toString oath.usersFile} digits=${toString oath.digits}
+            requisite ${pkgs.oath-toolkit}/lib/security/pam_oath.so window=${toString oath.window} usersfile=${toString oath.usersFile} digits=${toString oath.digits}
           '') ++
           (let yubi = config.security.pam.yubico; in optional cfg.yubicoAuth ''
-            auth ${yubi.control} ${pkgs.yubico-pam}/lib/security/pam_yubico.so mode=${toString yubi.mode} ${optionalString (yubi.challengeResponsePath != null) "chalresp_path=${yubi.challengeResponsePath}"} ${optionalString (yubi.mode == "client") "id=${toString yubi.id}"} ${optionalString yubi.debug "debug"}
+            ${yubi.control} ${pkgs.yubico-pam}/lib/security/pam_yubico.so mode=${toString yubi.mode} ${optionalString (yubi.challengeResponsePath != null) "chalresp_path=${yubi.challengeResponsePath}"} ${optionalString (yubi.mode == "client") "id=${toString yubi.id}"} ${optionalString yubi.debug "debug"}
           '') ++
           (let dp9ik = config.security.pam.dp9ik; in optional dp9ik.enable ''
-            auth ${dp9ik.control} ${pkgs.pam_dp9ik}/lib/security/pam_p9.so ${dp9ik.authserver}
+            ${dp9ik.control} ${pkgs.pam_dp9ik}/lib/security/pam_p9.so ${dp9ik.authserver}
           '') ++
           optional cfg.fprintAuth ''
-            auth sufficient ${pkgs.fprintd}/lib/security/pam_fprintd.so
+            sufficient ${pkgs.fprintd}/lib/security/pam_fprintd.so
           '' ++
           # Modules in this block require having the password set in PAM_AUTHTOK.
           # pam_unix is marked as 'sufficient' on NixOS which means nothing will run
@@ -620,199 +622,199 @@ let
               || cfg.zfs))
             (
               optional config.services.homed.enable ''
-                auth optional ${config.systemd.package}/lib/security/pam_systemd_home.so
+                optional ${config.systemd.package}/lib/security/pam_systemd_home.so
               '' ++
               optional cfg.unixAuth ''
-                auth optional pam_unix.so ${optionalString cfg.allowNullPassword "nullok"} ${optionalString cfg.nodelay "nodelay"} likeauth
+                optional pam_unix.so ${optionalString cfg.allowNullPassword "nullok"} ${optionalString cfg.nodelay "nodelay"} likeauth
               '' ++
               optional config.security.pam.enableEcryptfs ''
-                auth optional ${pkgs.ecryptfs}/lib/security/pam_ecryptfs.so unwrap
+                optional ${pkgs.ecryptfs}/lib/security/pam_ecryptfs.so unwrap
               '' ++
               optional config.security.pam.enableFscrypt ''
-                auth optional ${pkgs.fscrypt-experimental}/lib/security/pam_fscrypt.so
+                optional ${pkgs.fscrypt-experimental}/lib/security/pam_fscrypt.so
               '' ++
               optional cfg.zfs ''
-                auth optional ${config.boot.zfs.package}/lib/security/pam_zfs_key.so homes=${config.security.pam.zfs.homes}
+                optional ${config.boot.zfs.package}/lib/security/pam_zfs_key.so homes=${config.security.pam.zfs.homes}
               '' ++
               optional cfg.pamMount ''
-                auth optional ${pkgs.pam_mount}/lib/security/pam_mount.so disable_interactive
+                optional ${pkgs.pam_mount}/lib/security/pam_mount.so disable_interactive
               '' ++
               optional cfg.enableKwallet ''
-                auth optional ${pkgs.plasma5Packages.kwallet-pam}/lib/security/pam_kwallet5.so kwalletd=${pkgs.plasma5Packages.kwallet.bin}/bin/kwalletd5
+                optional ${pkgs.plasma5Packages.kwallet-pam}/lib/security/pam_kwallet5.so kwalletd=${pkgs.plasma5Packages.kwallet.bin}/bin/kwalletd5
               '' ++
               optional cfg.enableGnomeKeyring ''
-                auth optional ${pkgs.gnome.gnome-keyring}/lib/security/pam_gnome_keyring.so
+                optional ${pkgs.gnome.gnome-keyring}/lib/security/pam_gnome_keyring.so
               '' ++
               optional cfg.gnupg.enable ''
-                auth optional ${pkgs.pam_gnupg}/lib/security/pam_gnupg.so ${optionalString cfg.gnupg.storeOnly "store-only"}
+                optional ${pkgs.pam_gnupg}/lib/security/pam_gnupg.so ${optionalString cfg.gnupg.storeOnly "store-only"}
               '' ++
               optional cfg.failDelay.enable ''
-                auth optional ${pkgs.pam}/lib/security/pam_faildelay.so delay=${toString cfg.failDelay.delay}
+                optional ${pkgs.pam}/lib/security/pam_faildelay.so delay=${toString cfg.failDelay.delay}
               '' ++
               optional cfg.googleAuthenticator.enable ''
-                auth required ${pkgs.google-authenticator}/lib/security/pam_google_authenticator.so no_increment_hotp
+                required ${pkgs.google-authenticator}/lib/security/pam_google_authenticator.so no_increment_hotp
               '' ++
               optional cfg.duoSecurity.enable ''
-                auth required ${pkgs.duo-unix}/lib/security/pam_duo.so
+                required ${pkgs.duo-unix}/lib/security/pam_duo.so
               ''
             )) ++
           optional config.services.homed.enable ''
-            auth sufficient ${config.systemd.package}/lib/security/pam_systemd_home.so
+            sufficient ${config.systemd.package}/lib/security/pam_systemd_home.so
           '' ++
           optional cfg.unixAuth ''
-            auth sufficient pam_unix.so ${optionalString cfg.allowNullPassword "nullok"} ${optionalString cfg.nodelay "nodelay"} likeauth try_first_pass
+            sufficient pam_unix.so ${optionalString cfg.allowNullPassword "nullok"} ${optionalString cfg.nodelay "nodelay"} likeauth try_first_pass
           '' ++
           optional cfg.otpwAuth ''
-            auth sufficient ${pkgs.otpw}/lib/security/pam_otpw.so
+            sufficient ${pkgs.otpw}/lib/security/pam_otpw.so
           '' ++
           optional use_ldap ''
-            auth sufficient ${pam_ldap}/lib/security/pam_ldap.so use_first_pass
+            sufficient ${pam_ldap}/lib/security/pam_ldap.so use_first_pass
           '' ++
           optional config.services.kanidm.enablePam ''
-            auth sufficient ${pkgs.kanidm}/lib/pam_kanidm.so ignore_unknown_user use_first_pass
+            sufficient ${pkgs.kanidm}/lib/pam_kanidm.so ignore_unknown_user use_first_pass
           '' ++
           optional config.services.sssd.enable ''
-            auth sufficient ${pkgs.sssd}/lib/security/pam_sss.so use_first_pass
+            sufficient ${pkgs.sssd}/lib/security/pam_sss.so use_first_pass
           '' ++
           optional config.security.pam.krb5.enable ''
-            auth [default=ignore success=1 service_err=reset] ${pam_krb5}/lib/security/pam_krb5.so use_first_pass
+            [default=ignore success=1 service_err=reset] ${pam_krb5}/lib/security/pam_krb5.so use_first_pass
           '' ++
           optional config.security.pam.krb5.enable ''
-            auth [default=die success=done] ${pam_ccreds}/lib/security/pam_ccreds.so action=validate use_first_pass
+            [default=die success=done] ${pam_ccreds}/lib/security/pam_ccreds.so action=validate use_first_pass
           '' ++
           optional config.security.pam.krb5.enable ''
-            auth sufficient ${pam_ccreds}/lib/security/pam_ccreds.so action=store use_first_pass
+            sufficient ${pam_ccreds}/lib/security/pam_ccreds.so action=store use_first_pass
           '' ++
           singleton ''
-            auth required pam_deny.so
+            required pam_deny.so
           '';
 
         password =
           optional config.services.homed.enable ''
-            password sufficient ${config.systemd.package}/lib/security/pam_systemd_home.so
+            sufficient ${config.systemd.package}/lib/security/pam_systemd_home.so
           '' ++
           singleton ''
-            password sufficient pam_unix.so nullok yescrypt
+            sufficient pam_unix.so nullok yescrypt
           '' ++
           optional config.security.pam.enableEcryptfs ''
-            password optional ${pkgs.ecryptfs}/lib/security/pam_ecryptfs.so
+            optional ${pkgs.ecryptfs}/lib/security/pam_ecryptfs.so
           '' ++
           optional config.security.pam.enableFscrypt ''
-            password optional ${pkgs.fscrypt-experimental}/lib/security/pam_fscrypt.so
+            optional ${pkgs.fscrypt-experimental}/lib/security/pam_fscrypt.so
           '' ++
           optional cfg.zfs ''
-            password optional ${config.boot.zfs.package}/lib/security/pam_zfs_key.so homes=${config.security.pam.zfs.homes}
+            optional ${config.boot.zfs.package}/lib/security/pam_zfs_key.so homes=${config.security.pam.zfs.homes}
           '' ++
           optional cfg.pamMount ''
-            password optional ${pkgs.pam_mount}/lib/security/pam_mount.so
+            optional ${pkgs.pam_mount}/lib/security/pam_mount.so
           '' ++
           optional use_ldap ''
-            password sufficient ${pam_ldap}/lib/security/pam_ldap.so
+            sufficient ${pam_ldap}/lib/security/pam_ldap.so
           '' ++
           optional cfg.mysqlAuth ''
-            password sufficient ${pkgs.pam_mysql}/lib/security/pam_mysql.so config_file=/etc/security/pam_mysql.conf
+            sufficient ${pkgs.pam_mysql}/lib/security/pam_mysql.so config_file=/etc/security/pam_mysql.conf
           '' ++
           optional config.services.kanidm.enablePam ''
-            password sufficient ${pkgs.kanidm}/lib/pam_kanidm.so
+            sufficient ${pkgs.kanidm}/lib/pam_kanidm.so
           '' ++
           optional config.services.sssd.enable ''
-            password sufficient ${pkgs.sssd}/lib/security/pam_sss.so
+            sufficient ${pkgs.sssd}/lib/security/pam_sss.so
           '' ++
           optional config.security.pam.krb5.enable ''
-            password sufficient ${pam_krb5}/lib/security/pam_krb5.so use_first_pass
+            sufficient ${pam_krb5}/lib/security/pam_krb5.so use_first_pass
           '' ++
           optional cfg.enableGnomeKeyring ''
-            password optional ${pkgs.gnome.gnome-keyring}/lib/security/pam_gnome_keyring.so use_authtok
+            optional ${pkgs.gnome.gnome-keyring}/lib/security/pam_gnome_keyring.so use_authtok
           '';
 
         session =
           optional cfg.setEnvironment ''
-            session required pam_env.so conffile=/etc/pam/environment readenv=0
+            required pam_env.so conffile=/etc/pam/environment readenv=0
           '' ++
           singleton ''
-            session required pam_unix.so
+            required pam_unix.so
           '' ++
           optional cfg.setLoginUid ''
-            session ${if config.boot.isContainer then "optional" else "required"} pam_loginuid.so
+            ${if config.boot.isContainer then "optional" else "required"} pam_loginuid.so
           '' ++
           optional cfg.ttyAudit.enable ''
-            session required ${pkgs.pam}/lib/security/pam_tty_audit.so ${optionalString cfg.ttyAudit.openOnly "open_only"} ${optionalString (cfg.ttyAudit.enablePattern != null) "enable=${cfg.ttyAudit.enablePattern}"} ${optionalString (cfg.ttyAudit.disablePattern != null) "disable=${cfg.ttyAudit.disablePattern}"}
+            required ${pkgs.pam}/lib/security/pam_tty_audit.so ${optionalString cfg.ttyAudit.openOnly "open_only"} ${optionalString (cfg.ttyAudit.enablePattern != null) "enable=${cfg.ttyAudit.enablePattern}"} ${optionalString (cfg.ttyAudit.disablePattern != null) "disable=${cfg.ttyAudit.disablePattern}"}
           '' ++
           optional config.services.homed.enable ''
-            session required ${config.systemd.package}/lib/security/pam_systemd_home.so
+            required ${config.systemd.package}/lib/security/pam_systemd_home.so
           '' ++
           optional cfg.makeHomeDir ''
-            session required ${pkgs.pam}/lib/security/pam_mkhomedir.so silent skel=${config.security.pam.makeHomeDir.skelDirectory} umask=${config.security.pam.makeHomeDir.umask}
+            required ${pkgs.pam}/lib/security/pam_mkhomedir.so silent skel=${config.security.pam.makeHomeDir.skelDirectory} umask=${config.security.pam.makeHomeDir.umask}
           '' ++
           optional cfg.updateWtmp ''
-            session required ${pkgs.pam}/lib/security/pam_lastlog.so silent
+            required ${pkgs.pam}/lib/security/pam_lastlog.so silent
           '' ++
           optional config.security.pam.enableEcryptfs ''
-            session optional ${pkgs.ecryptfs}/lib/security/pam_ecryptfs.so
+            optional ${pkgs.ecryptfs}/lib/security/pam_ecryptfs.so
           '' ++
           optional config.security.pam.enableFscrypt ''
             # Work around https://github.com/systemd/systemd/issues/8598
             # Skips the pam_fscrypt module for systemd-user sessions which do not have a password
             # anyways.
             # See also https://github.com/google/fscrypt/issues/95
-            session [success=1 default=ignore] pam_succeed_if.so service = systemd-user
+            [success=1 default=ignore] pam_succeed_if.so service = systemd-user
           '' ++
           optional config.security.pam.enableFscrypt ''
-            session optional ${pkgs.fscrypt-experimental}/lib/security/pam_fscrypt.so
+            optional ${pkgs.fscrypt-experimental}/lib/security/pam_fscrypt.so
           '' ++
           optional cfg.zfs ''
-            session [success=1 default=ignore] pam_succeed_if.so service = systemd-user
+            [success=1 default=ignore] pam_succeed_if.so service = systemd-user
           '' ++
           optional cfg.zfs ''
-            session optional ${config.boot.zfs.package}/lib/security/pam_zfs_key.so homes=${config.security.pam.zfs.homes} ${optionalString config.security.pam.zfs.noUnmount "nounmount"}
+            optional ${config.boot.zfs.package}/lib/security/pam_zfs_key.so homes=${config.security.pam.zfs.homes} ${optionalString config.security.pam.zfs.noUnmount "nounmount"}
           '' ++
           optional cfg.pamMount ''
-            session optional ${pkgs.pam_mount}/lib/security/pam_mount.so disable_interactive
+            optional ${pkgs.pam_mount}/lib/security/pam_mount.so disable_interactive
           '' ++
           optional use_ldap ''
-            session optional ${pam_ldap}/lib/security/pam_ldap.so
+            optional ${pam_ldap}/lib/security/pam_ldap.so
           '' ++
           optional cfg.mysqlAuth ''
-            session optional ${pkgs.pam_mysql}/lib/security/pam_mysql.so config_file=/etc/security/pam_mysql.conf
+            optional ${pkgs.pam_mysql}/lib/security/pam_mysql.so config_file=/etc/security/pam_mysql.conf
           '' ++
           optional config.services.kanidm.enablePam ''
-            session optional ${pkgs.kanidm}/lib/pam_kanidm.so
+            optional ${pkgs.kanidm}/lib/pam_kanidm.so
           '' ++
           optional config.services.sssd.enable ''
-            session optional ${pkgs.sssd}/lib/security/pam_sss.so
+            optional ${pkgs.sssd}/lib/security/pam_sss.so
           '' ++
           optional config.security.pam.krb5.enable ''
-            session optional ${pam_krb5}/lib/security/pam_krb5.so
+            optional ${pam_krb5}/lib/security/pam_krb5.so
           '' ++
           optional cfg.otpwAuth ''
-            session optional ${pkgs.otpw}/lib/security/pam_otpw.so
+            optional ${pkgs.otpw}/lib/security/pam_otpw.so
           '' ++
           optional cfg.startSession ''
-            session optional ${config.systemd.package}/lib/security/pam_systemd.so
+            optional ${config.systemd.package}/lib/security/pam_systemd.so
           '' ++
           optional cfg.forwardXAuth ''
-            session optional pam_xauth.so xauthpath=${pkgs.xorg.xauth}/bin/xauth systemuser=99
+            optional pam_xauth.so xauthpath=${pkgs.xorg.xauth}/bin/xauth systemuser=99
           '' ++
           optional (cfg.limits != []) ''
-            session required ${pkgs.pam}/lib/security/pam_limits.so conf=${makeLimitsConf cfg.limits}
+            required ${pkgs.pam}/lib/security/pam_limits.so conf=${makeLimitsConf cfg.limits}
           '' ++
           optional (cfg.showMotd && (config.users.motd != null || config.users.motdFile != null)) ''
-            session optional ${pkgs.pam}/lib/security/pam_motd.so motd=${motd}
+            optional ${pkgs.pam}/lib/security/pam_motd.so motd=${motd}
           '' ++
           optional (cfg.enableAppArmor && config.security.apparmor.enable) ''
-            session optional ${pkgs.apparmor-pam}/lib/security/pam_apparmor.so order=user,group,default debug
+            optional ${pkgs.apparmor-pam}/lib/security/pam_apparmor.so order=user,group,default debug
           '' ++
           optional cfg.enableKwallet ''
-            session optional ${pkgs.plasma5Packages.kwallet-pam}/lib/security/pam_kwallet5.so kwalletd=${pkgs.plasma5Packages.kwallet.bin}/bin/kwalletd5
+            optional ${pkgs.plasma5Packages.kwallet-pam}/lib/security/pam_kwallet5.so kwalletd=${pkgs.plasma5Packages.kwallet.bin}/bin/kwalletd5
           '' ++
           optional cfg.enableGnomeKeyring ''
-            session optional ${pkgs.gnome.gnome-keyring}/lib/security/pam_gnome_keyring.so auto_start
+            optional ${pkgs.gnome.gnome-keyring}/lib/security/pam_gnome_keyring.so auto_start
           '' ++
           optional cfg.gnupg.enable ''
-            session optional ${pkgs.pam_gnupg}/lib/security/pam_gnupg.so ${optionalString cfg.gnupg.noAutostart " no-autostart"}
+            optional ${pkgs.pam_gnupg}/lib/security/pam_gnupg.so ${optionalString cfg.gnupg.noAutostart " no-autostart"}
           '' ++
           optional config.virtualisation.lxc.lxcfs.enable ''
-            session optional ${pkgs.lxc}/lib/security/pam_cgfs.so -c all
+            optional ${pkgs.lxc}/lib/security/pam_cgfs.so -c all
           '';
       };
     };
