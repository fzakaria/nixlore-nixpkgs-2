From: "Kai Wohlfahrt" <kai.wohlfahrt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/11] nixos/pam: Convert PAM text to entries
Date: Thu, 26 Nov 2020 23:53:21 +0000
Message-ID: <105098.patch.734ed6d6dedc@nixpkgs.nixlore.dev>
In-Reply-To: <105098@nixpkgs.nixlore.dev>
References: <105098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105098/commits/734ed6d6dedcbd181d0bf375075f742146e24c44
X-GitHub-Login: kwohlfahrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a more structured form, that will allow easier editing later.
---
 nixos/modules/security/pam.nix | 384 ++++++++++++++++++++++-----------
 1 file changed, 263 insertions(+), 121 deletions(-)

diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
index a4308df65c02..86da67388421 100644
--- a/nixos/modules/security/pam.nix
+++ b/nixos/modules/security/pam.nix
@@ -6,6 +6,37 @@
 with lib;
 
 let
+  returnCode = types.enum [
+    "success" "open_err" "symbol_err" "service_err" "system_err" "buf_err"
+    "perm_denied" "auth_err" "cred_insufficient" "authinfo_unavail"
+    "user_unknown" "maxtries" "new_authtok_reqd" "acct_expired" "session_err"
+    "cred_unavail" "cred_expired" "cred_err" "no_module_data" "conv_err"
+    "authtok_err" "authtok_recover_err" "authtok_lock_busy"
+    "authtok_disable_aging" "try_again" "ignore" "abort" "authtok_expired"
+    "module_unknown" "bad_item" "conv_again" "incomplete" "default"
+  ];
+  action = types.either types.int (types.enum ["ignore" "bad" "die" "ok" "done" "reset"]);
+
+  pamEntry = types.submodule {
+    options = {
+      entryType = mkOption {
+        type = types.enum [ "account" "auth" "password" "session" ];
+      };
+      control = mkOption {
+        type = types.either
+          (types.enum [ "required" "requisite" "sufficient" "optional" "include" "substack" ])
+          (types.addCheck (types.attrsOf action) (x: all returnCode.check (attrNames x)));
+      };
+      path = mkOption {
+        type = types.str; # Not types.path, to support builtin modules (e.g. pam_unix.so)
+      };
+      arguments = mkOption {
+        default = [];
+        type = types.listOf types.str;
+      };
+    };
+  };
+
   parentConfig = config;
 
   pamOpts = { config, name, ... }: let cfg = config; in let config = parentConfig; in {
@@ -352,11 +383,10 @@ let
         };
       };
 
-      text = mkOption {
-        type = types.nullOr types.lines;
-        description = "Contents of the PAM service file.";
+      entries = mkOption {
+        type = types.listOf pamEntry;
+        description = "The PAM rules for this service";
       };
-
     };
 
     config = {
@@ -367,113 +397,223 @@ let
       # !!! TODO: move the LDAP stuff to the LDAP module, and the
       # Samba stuff to the Samba module.  This requires that the PAM
       # module provides the right hooks.
-      text = mkDefault ''
-        # Account management.
-        account required pam_unix.so
-        ${optionalString use_ldap
-            "account sufficient ${pam_ldap}/lib/security/pam_ldap.so"}
-        ${optionalString (config.services.sssd.enable && cfg.sssdStrictAccess==false)
-            "account sufficient ${pkgs.sssd}/lib/security/pam_sss.so"}
-        ${optionalString (config.services.sssd.enable && cfg.sssdStrictAccess)
-            "account [default=bad success=ok user_unknown=ignore] ${pkgs.sssd}/lib/security/pam_sss.so"}
-        ${optionalString config.krb5.enable
-            "account sufficient ${pam_krb5}/lib/security/pam_krb5.so"}
-        ${optionalString cfg.googleOsLoginAccountVerification ''
-          account [success=ok ignore=ignore default=die] ${pkgs.google-compute-engine-oslogin}/lib/pam_oslogin_login.so
-          account [success=ok default=ignore] ${pkgs.google-compute-engine-oslogin}/lib/pam_oslogin_admin.so
-        ''}
-
-        # Authentication management.
-        ${optionalString cfg.googleOsLoginAuthentication
-            "auth [success=done perm_denied=bad default=ignore] ${pkgs.google-compute-engine-oslogin}/lib/pam_oslogin_login.so"}
-        ${optionalString cfg.rootOK
-            "auth sufficient pam_rootok.so"}
-        ${optionalString cfg.requireWheel
-            "auth required pam_wheel.so use_uid"}
-        ${optionalString cfg.logFailures
-            "auth required pam_tally.so"}
-        ${optionalString (config.security.pam.enableSSHAgentAuth && cfg.sshAgentAuth)
-            "auth sufficient ${pkgs.pam_ssh_agent_auth}/libexec/pam_ssh_agent_auth.so file=~/.ssh/authorized_keys:~/.ssh/authorized_keys2:/etc/ssh/authorized_keys.d/%u"}
-        ${optionalString cfg.fprintAuth
-            "auth sufficient ${pkgs.fprintd}/lib/security/pam_fprintd.so"}
-        ${let p11 = config.security.pam.p11; in optionalString cfg.p11Auth
-            "auth ${p11.control} ${pkgs.pam_p11}/lib/security/pam_p11.so ${pkgs.opensc}/lib/opensc-pkcs11.so"}
-        ${let u2f = config.security.pam.u2f; in optionalString cfg.u2fAuth
-            "auth ${u2f.control} ${pkgs.pam_u2f}/lib/security/pam_u2f.so ${optionalString u2f.debug "debug"} ${optionalString (u2f.authFile != null) "authfile=${u2f.authFile}"} ${optionalString u2f.interactive "interactive"} ${optionalString u2f.cue "cue"} ${optionalString (u2f.appId != null) "appid=${u2f.appId}"}"}
-        ${optionalString cfg.usbAuth
-            "auth sufficient ${pkgs.pam_usb}/lib/security/pam_usb.so"}
-        ${let oath = config.security.pam.oath; in optionalString cfg.oathAuth
-            "auth requisite ${pkgs.oathToolkit}/lib/security/pam_oath.so window=${toString oath.window} usersfile=${toString oath.usersFile} digits=${toString oath.digits}"}
-        ${let yubi = config.security.pam.yubico; in optionalString cfg.yubicoAuth
-            "auth ${yubi.control} ${pkgs.yubico-pam}/lib/security/pam_yubico.so mode=${toString yubi.mode} ${optionalString (yubi.mode == "client") "id=${toString yubi.id}"} ${optionalString yubi.debug "debug"}"}
-      '' +
-        # Modules in this block require having the password set in PAM_AUTHTOK.
-        # pam_unix is marked as 'sufficient' on NixOS which means nothing will run
-        # after it succeeds. Certain modules need to run after pam_unix
-        # prompts the user for password so we run it once with 'required' at an
-        # earlier point and it will run again with 'sufficient' further down.
-        # We use try_first_pass the second time to avoid prompting password twice
-      (optionalString (cfg.unixAuth && (
-        config.security.pam.enableEcryptfs
-        || cfg.pamMount
-          || cfg.enableKwallet
-          || cfg.enableGnomeKeyring
-          || cfg.googleAuthenticator.enable
-          || cfg.gnupg.enable
-          || cfg.duoSecurity.enable
-        )) ''
-          auth required pam_unix.so ${optionalString cfg.allowNullPassword "nullok"} ${optionalString cfg.nodelay "nodelay"} likeauth
-          ${optionalString config.security.pam.enableEcryptfs "auth optional ${pkgs.ecryptfs}/lib/security/pam_ecryptfs.so unwrap"}
-          ${optionalString cfg.pamMount "auth optional ${pkgs.pam_mount}/lib/security/pam_mount.so"}
-          ${optionalString cfg.enableKwallet ("auth optional ${pkgs.plasma5.kwallet-pam}/lib/security/pam_kwallet5.so kwalletd=${pkgs.kdeFrameworks.kwallet.bin}/bin/kwalletd5")}
-          ${optionalString cfg.enableGnomeKeyring "auth optional ${pkgs.gnome3.gnome-keyring}/lib/security/pam_gnome_keyring.so"}
-          ${optionalString cfg.gnupg.enable "auth optional ${pkgs.pam_gnupg}/lib/security/pam_gnupg.so" + optionalString cfg.gnupg.storeOnly " store-only"}
-          ${optionalString cfg.googleAuthenticator.enable "auth required ${pkgs.googleAuthenticator}/lib/security/pam_google_authenticator.so no_increment_hotp"}
-          ${optionalString cfg.duoSecurity.enable "auth required ${pkgs.duo-unix}/lib/security/pam_duo.so"}
-        ''
-      ) + ''
-        ${optionalString cfg.unixAuth "auth sufficient pam_unix.so ${optionalString cfg.allowNullPassword "nullok"} ${optionalString cfg.nodelay "nodelay"} likeauth try_first_pass"}
-        ${optionalString cfg.otpwAuth "auth sufficient ${pkgs.otpw}/lib/security/pam_otpw.so"}
-        ${optionalString use_ldap "auth sufficient ${pam_ldap}/lib/security/pam_ldap.so use_first_pass"}
-        ${optionalString config.services.sssd.enable "auth sufficient ${pkgs.sssd}/lib/security/pam_sss.so use_first_pass"}
-        ${optionalString config.krb5.enable ''
-          auth [default=ignore success=1 service_err=reset] ${pam_krb5}/lib/security/pam_krb5.so use_first_pass
-          auth [default=die success=done] ${pam_ccreds}/lib/security/pam_ccreds.so action=validate use_first_pass
-          auth sufficient ${pam_ccreds}/lib/security/pam_ccreds.so action=store use_first_pass
-        ''}
-        auth required pam_deny.so
-
+      entries = (
+        # Account management
+        [{
+          entryType = "account"; control = "required"; path = "pam_unix.so";
+        }] ++ (optional use_ldap {
+          entryType = "account"; control = "sufficient"; path = "${pam_ldap}/lib/security/pam_ldap.so";
+        }) ++ (optional config.services.sssd.enable {
+          entryType = "account";
+          control = if cfg.sssdStrictAccess then { default = "bad"; success = "ok"; user_unknown = "ignore"; } else "sufficient";
+          path = "${pkgs.sssd}/lib/security/pam_sss.so";
+        }) ++ (optional config.krb5.enable {
+          entryType = "account"; control = "sufficient"; path = "${pam_krb5}/lib/security/pam_krb5.so";
+        }) ++ (optionals cfg.googleOsLoginAccountVerification [{
+          entryType = "account";
+          control = { success = "ok"; ignore = "ignore"; default = "die"; };
+          path = "${pkgs.google-compute-engine-oslogin}/lib/pam_oslogin_login.so";
+        } {
+          entryType = "account";
+          control = { success = "ok"; default = "ignore"; };
+          path = "${pkgs.google-compute-engine-oslogin}/lib/pam_oslogin_admin.so";
+        }])
+      ) ++ (
+        # Authentication
+        (optional cfg.googleOsLoginAuthentication {
+          entryType = "auth";
+          control = {success = "done";  perm_denied = "bad";  default = "ignore"; };
+          path = "${pkgs.google-compute-engine-oslogin}/lib/pam_oslogin_login.so";
+        }) ++ (optional cfg.rootOK {
+          entryType = "auth"; control = "sufficient"; path = "pam_rootok.so";
+        }) ++ (optional cfg.requireWheel {
+          entryType = "auth"; control = "required"; path = "pam_wheel.so use_uid";
+        }) ++ (optional cfg.logFailures {
+          entryType = "auth"; control = "required"; path = "pam_tally.so";
+        }) ++ (optional (config.security.pam.enableSSHAgentAuth && cfg.sshAgentAuth) {
+          entryType = "auth";
+          control = "sufficient";
+          path = "${pkgs.pam_ssh_agent_auth}/libexec/pam_ssh_agent_auth.so";
+          arguments = ["file=~/.ssh/authorized_keys:~/.ssh/authorized_keys2:/etc/ssh/authorized_keys.d/%u"];
+        }) ++ (optional cfg.fprintAuth {
+          entryType = "auth"; control = "sufficient"; path = "${pkgs.fprintd}/lib/security/pam_fprintd.so";
+        }) ++ (optional cfg.p11Auth {
+          inherit (config.security.pam.p11) control;
+          entryType = "auth";
+          path = "${pkgs.pam_p11}/lib/security/pam_p11.so";
+          arguments = [ "${pkgs.opensc}/lib/opensc-pkcs11.so" ];
+        }) ++ (optional cfg.u2fAuth (let
+          u2f = config.security.pam.u2f;
+        in {
+          inherit (u2f) control;
+          entryType = "auth";
+          path = "${pkgs.pam_u2f}/lib/security/pam_u2f.so";
+          arguments = flatten [
+            (optional u2f.debug "debug")
+            (optional (u2f.authFile != null) "authfile=${u2f.authFile}")
+            (optional u2f.interactive "interactive")
+            (optional u2f.cue "cue")
+            (optional (u2f.appId != null) "appid=${u2f.appId}")
+          ];
+        })) ++ (optional cfg.usbAuth {
+          entryType = "auth"; control = "sufficient"; path = "${pkgs.pam_usb}/lib/security/pam_usb.so";
+        }) ++ (optional cfg.oathAuth (let
+          oath = config.security.pam.oath;
+        in {
+          entryType = "auth";
+          control = "requisite";
+          path = "${pkgs.oathToolkit}/lib/security/pam_oath.so";
+          arguments = ["window=${toString oath.window}" "usersfile=${toString oath.usersFile}" "digits=${toString oath.digits}"];
+        })) ++ (optional cfg.yubicoAuth (let
+          yubi = config.security.pam.yubico;
+        in {
+          inherit (yubi) control;
+          entryType = "auth";
+          path = "${pkgs.yubico-pam}/lib/security/pam_yubico.so";
+          arguments = flatten [
+            [ "mode=${toString yubi.mode}" ]
+            (optional (yubi.mode == "client") "id=${toString yubi.id}")
+            (optional yubi.debug "debug")
+          ];
+        })) ++ (
+          # Modules in this block require having the password set in PAM_AUTHTOK.
+          # pam_unix is marked as 'sufficient' on NixOS which means nothing will run
+          # after it succeeds. Certain modules need to run after pam_unix
+          # prompts the user for password so we run it once with 'required' at an
+          # earlier point and it will run again with 'sufficient' further down.
+          # We use try_first_pass the second time to avoid prompting password twice
+          (optionals (cfg.unixAuth && (
+            config.security.pam.enableEcryptfs
+            || cfg.pamMount
+            || cfg.enableKwallet
+            || cfg.enableGnomeKeyring
+            || cfg.googleAuthenticator.enable
+            || cfg.gnupg.enable
+            || cfg.duoSecurity.enable
+          )) (
+            [{
+              entryType = "auth"; control = "required"; path = "pam_unix.so";
+              arguments = flatten [
+                (optional cfg.allowNullPassword "nullok")
+                (optionalString cfg.nodelay "nodelay")
+                ["likeauth"]
+              ];
+            }] ++ (optional config.security.pam.enableEcryptfs {
+              entryType = "auth"; control = "optional"; path = "${pkgs.ecryptfs}/lib/security/pam_ecryptfs.so"; arguments = ["unwrap"];
+            }) ++ (optional cfg.pamMount {
+              entryType = "auth"; control = "optional"; path = "${pkgs.pam_mount}/lib/security/pam_mount.so";
+            }) ++ (optional cfg.enableKwallet {
+              entryType = "auth"; control = "optional"; path = "${pkgs.plasma5.kwallet-pam}/lib/security/pam_kwallet5.so";
+              arguments = [ "kwalletd=${pkgs.kdeFrameworks.kwallet.bin}/bin/kwalletd5" ];
+            }) ++ (optional cfg.enableGnomeKeyring {
+              entryType = "auth"; control = "optional"; path = "${pkgs.gnome3.gnome-keyring}/lib/security/pam_gnome_keyring.so";
+            }) ++ (optional cfg.gnupg.enable {
+              entryType = "auth"; control = "optional"; path = "${pkgs.pam_gnupg}/lib/security/pam_gnupg.so";
+              arguments = optional cfg.gnupg.storeOnly "store-only";
+            }) ++ (optional cfg.googleAuthenticator.enable {
+              entryType = "auth"; control = "required"; path = "${pkgs.googleAuthenticator}/lib/security/pam_google_authenticator.so";
+              arguments = ["no_increment_hotp"];
+            }) ++ (optional cfg.duoSecurity.enable {
+              entryType = "auth"; control = "required"; path = "${pkgs.duo-unix}/lib/security/pam_duo.so";
+            })
+          )) ++ (optional cfg.unixAuth {
+            entryType = "auth"; control = "sufficient"; path = "pam_unix.so";
+            arguments = flatten [
+              (optional cfg.allowNullPassword "nullok")
+              (optional cfg.nodelay "nodelay")
+              ["likeauth" "try_first_pass"]
+            ];
+          }) ++ (optional cfg.otpwAuth {
+            entryType = "auth"; control = "sufficient"; path = "${pkgs.otpw}/lib/security/pam_otpw.so";
+          }) ++ (optional use_ldap {
+            entryType = "auth"; control = "sufficient"; path = "${pam_ldap}/lib/security/pam_ldap.so"; arguments = ["use_first_pass"];
+          }) ++ (optional config.services.sssd.enable {
+            entryType = "auth"; control = "sufficient"; path = "${pkgs.sssd}/lib/security/pam_sss.so"; arguments = ["use_first_pass"];
+          }) ++ (optionals config.krb5.enable [{
+            entryType = "auth";
+            control = { default = "ignore"; success = 1; service_err = "reset"; };
+            path = "${pam_krb5}/lib/security/pam_krb5.so";
+            arguments = [ "use_first_pass" ];
+          } {
+            entryType = "auth"; control = { default = "die"; success = "done"; }; path = "${pam_ccreds}/lib/security/pam_ccreds.so action=validate";
+            arguments = [ "use_first_pass" ];
+          } {
+            entryType = "auth"; control = "sufficient"; path = "${pam_ccreds}/lib/security/pam_ccreds.so action=store";
+            arguments = [ "use_first_pass" ];
+          }]) ++ [{
+            entryType = "auth"; control = "required"; path = "pam_deny.so";
+          }]
+        )
+      ) ++ (
         # Password management.
-        password sufficient pam_unix.so nullok sha512
-        ${optionalString config.security.pam.enableEcryptfs "password optional ${pkgs.ecryptfs}/lib/security/pam_ecryptfs.so"}
-        ${optionalString cfg.pamMount "password optional ${pkgs.pam_mount}/lib/security/pam_mount.so"}
-        ${optionalString use_ldap "password sufficient ${pam_ldap}/lib/security/pam_ldap.so"}
-        ${optionalString config.services.sssd.enable "password sufficient ${pkgs.sssd}/lib/security/pam_sss.so use_authtok"}
-        ${optionalString config.krb5.enable "password sufficient ${pam_krb5}/lib/security/pam_krb5.so use_first_pass"}
-        ${optionalString cfg.enableGnomeKeyring "password optional ${pkgs.gnome3.gnome-keyring}/lib/security/pam_gnome_keyring.so use_authtok"}
-
+        [{
+          entryType = "password"; control = "sufficient"; path = "pam_unix.so"; arguments = [ "nullok" "sha512" ];
+        }] ++ (optional config.security.pam.enableEcryptfs {
+          entryType = "password"; control = "optional"; path = "${pkgs.ecryptfs}/lib/security/pam_ecryptfs.so";
+        })
+        ++ (optional cfg.pamMount {
+          entryType = "password"; control = "optional"; path = "${pkgs.pam_mount}/lib/security/pam_mount.so";
+        })
+        ++ (optional use_ldap {
+          entryType = "password"; control = "sufficient"; path = "${pam_ldap}/lib/security/pam_ldap.so";
+        })
+        ++ (optional config.services.sssd.enable {
+          entryType = "password"; control = "sufficient"; path = "${pkgs.sssd}/lib/security/pam_sss.so"; arguments = ["use_authtok"];
+        })
+        ++ (optional config.krb5.enable {
+          entryType = "password"; control = "sufficient"; path = "${pam_krb5}/lib/security/pam_krb5.so"; arguments = ["use_first_pass"];
+        })
+        ++ (optional cfg.enableGnomeKeyring {
+          entryType = "password"; control = "optional"; path = "${pkgs.gnome3.gnome-keyring}/lib/security/pam_gnome_keyring.so"; arguments = ["use_authtok"];
+        })
+      ) ++ (
         # Session management.
-        ${optionalString cfg.setEnvironment ''session required pam_env.so conffile=${config.system.build.pamEnvironment} readenv=0''}
-        session required pam_unix.so
-        ${optionalString cfg.setLoginUid "session ${if config.boot.isContainer then "optional" else "required"} pam_loginuid.so"}
-        ${optionalString cfg.makeHomeDir "session required ${pkgs.pam}/lib/security/pam_mkhomedir.so silent skel=${config.security.pam.makeHomeDir.skelDirectory} umask=0022"}
-        ${optionalString cfg.updateWtmp "session required ${pkgs.pam}/lib/security/pam_lastlog.so silent"}
-        ${optionalString config.security.pam.enableEcryptfs "session optional ${pkgs.ecryptfs}/lib/security/pam_ecryptfs.so"}
-        ${optionalString cfg.pamMount "session optional ${pkgs.pam_mount}/lib/security/pam_mount.so"}
-        ${optionalString use_ldap "session optional ${pam_ldap}/lib/security/pam_ldap.so"}
-        ${optionalString config.services.sssd.enable "session optional ${pkgs.sssd}/lib/security/pam_sss.so"}
-        ${optionalString config.krb5.enable "session optional ${pam_krb5}/lib/security/pam_krb5.so"}
-        ${optionalString cfg.otpwAuth "session optional ${pkgs.otpw}/lib/security/pam_otpw.so"}
-        ${optionalString cfg.startSession "session optional ${pkgs.systemd}/lib/security/pam_systemd.so"}
-        ${optionalString cfg.forwardXAuth "session optional pam_xauth.so xauthpath=${pkgs.xorg.xauth}/bin/xauth systemuser=99"}
-        ${optionalString (cfg.limits != []) "session required ${pkgs.pam}/lib/security/pam_limits.so conf=${makeLimitsConf cfg.limits}"}
-        ${optionalString (cfg.showMotd && config.users.motd != null) "session optional ${pkgs.pam}/lib/security/pam_motd.so motd=${motd}"}
-        ${optionalString (cfg.enableAppArmor && config.security.apparmor.enable) "session optional ${pkgs.apparmor-pam}/lib/security/pam_apparmor.so order=user,group,default debug"}
-        ${optionalString (cfg.enableKwallet) ("session optional ${pkgs.plasma5.kwallet-pam}/lib/security/pam_kwallet5.so" + " kwalletd=${pkgs.kdeFrameworks.kwallet.bin}/bin/kwalletd5")}
-        ${optionalString (cfg.enableGnomeKeyring) "session optional ${pkgs.gnome3.gnome-keyring}/lib/security/pam_gnome_keyring.so auto_start"}
-        ${optionalString cfg.gnupg.enable "session optional ${pkgs.pam_gnupg}/lib/security/pam_gnupg.so" + optionalString cfg.gnupg.noAutostart " no-autostart"}
-        ${optionalString (config.virtualisation.lxc.lxcfs.enable) "session optional ${pkgs.lxc}/lib/security/pam_cgfs.so -c all"}
-      ''
+        (optional cfg.setEnvironment {
+          entryType = "session"; control = "required"; path = "pam_env.so";
+          arguments = ["conffile=${config.system.build.pamEnvironment}" "readenv=0"];
+        }) ++ [{
+          entryType = "session"; control = "required"; path = "pam_unix.so";
+        }] ++ (optional cfg.setLoginUid {
+         entryType = "session"; control = if config.boot.isContainer then "optional" else "required"; path = "pam_loginuid.so";
+        }) ++ (optional cfg.makeHomeDir {
+          entryType = "session"; control = "required"; path = "${pkgs.pam}/lib/security/pam_mkhomedir.so";
+          arguments = ["silent" "skel=${config.security.pam.makeHomeDir.skelDirectory}" "umask=0022"];
+        }) ++ (optional cfg.updateWtmp {
+          entryType = "session"; control = "required"; path = "${pkgs.pam}/lib/security/pam_lastlog.so"; arguments = [ "silent" ];
+        }) ++ (optional config.security.pam.enableEcryptfs {
+          entryType = "session"; control = "optional"; path = "${pkgs.ecryptfs}/lib/security/pam_ecryptfs.so";
+        }) ++ (optional cfg.pamMount {
+          entryType = "session"; control = "optional"; path = "${pkgs.pam_mount}/lib/security/pam_mount.so";
+        }) ++ (optional use_ldap {
+          entryType = "session"; control = "optional"; path = "${pam_ldap}/lib/security/pam_ldap.so";
+        }) ++ (optional config.services.sssd.enable {
+          entryType = "session"; control = "optional"; path = "${pkgs.sssd}/lib/security/pam_sss.so";
+        }) ++ (optional config.krb5.enable {
+          entryType = "session"; control = "optional"; path = "${pam_krb5}/lib/security/pam_krb5.so";
+        }) ++ (optional cfg.otpwAuth {
+          entryType = "session"; control = "optional"; path = "${pkgs.otpw}/lib/security/pam_otpw.so";
+        }) ++ (optional cfg.startSession {
+          entryType = "session"; control = "optional"; path = "${pkgs.systemd}/lib/security/pam_systemd.so";
+        }) ++ (optional cfg.forwardXAuth {
+          entryType = "session"; control = "optional"; path = "pam_xauth.so"; arguments = ["xauthpath=${pkgs.xorg.xauth}/bin/xauth" "systemuser=99"];
+        }) ++ (optional (cfg.limits != []) {
+          entryType = "session"; control = "required"; path = "${pkgs.pam}/lib/security/pam_limits.so"; arguments = ["conf=${makeLimitsConf cfg.limits}"];
+        }) ++ (optional (cfg.showMotd && config.users.motd != null) {
+          entryType = "session"; control = "optional"; path = "${pkgs.pam}/lib/security/pam_motd.so"; arguments = ["motd=${motd}"];
+        }) ++ (optional (cfg.enableAppArmor && config.security.apparmor.enable) {
+          entryType = "session"; control = "optional"; path = "${pkgs.apparmor-pam}/lib/security/pam_apparmor.so"; arguments = ["order=user,group,default" "debug"];
+        }) ++ (optional (cfg.enableKwallet) ({
+          entryType = "session"; control = "optional"; path = "${pkgs.plasma5.kwallet-pam}/lib/security/pam_kwallet5.so";
+          arguments = "kwalletd=${pkgs.kdeFrameworks.kwallet.bin}/bin/kwalletd5";
+        })) ++ (optional (cfg.enableGnomeKeyring) {
+          entryType = "session"; control = "optional"; path = "${pkgs.gnome3.gnome-keyring}/lib/security/pam_gnome_keyring.so"; arguments = ["auto_start"];
+        }) ++ (optional cfg.gnupg.enable {
+          entryType = "session"; control = "optional"; path = "${pkgs.pam_gnupg}/lib/security/pam_gnupg.so";
+          arguments = optional cfg.gnupg.noAutostart "no-autostart";
+        }) ++ (optional (config.virtualisation.lxc.lxcfs.enable) {
+          entryType = "session"; control = "optional"; path = "${pkgs.lxc}/lib/security/pam_cgfs.so"; arguments = [ "-c all" ];
+        })
+      );
     };
   };
 
@@ -491,9 +631,17 @@ let
 
   motd = pkgs.writeText "motd" config.users.motd;
 
-  makePAMService = name: service: {
+  makePAMService = name: service: let
+    argumentToString = value: if hasInfix " " value then "[${escape [ "]" ] value}]" else value;
+    controlToString = value:
+      if isString value then value
+      else concatStringsSep " " (mapAttrsToList (name: value: "${name}=${toString value}") value);
+    entryToString = { entryType, control, path, arguments}: concatStringsSep " " [
+      entryType (controlToString control) path (concatMapStringsSep " " argumentToString arguments)
+    ];
+  in {
     name = "pam.d/${name}";
-    value.source = pkgs.writeText "${name}.pam" service.text;
+    value.source = pkgs.writeText "${name}.pam" (concatMapStringsSep "\n" entryToString service.entries);
   };
 in {
 
@@ -810,16 +958,10 @@ in {
     environment.etc = mapAttrs' makePAMService config.security.pam.services;
 
     security.pam.services = {
-      other.text = ''
-        auth     required pam_warn.so
-        auth     required pam_deny.so
-        account  required pam_warn.so
-        account  required pam_deny.so
-        password required pam_warn.so
-        password required pam_deny.so
-        session  required pam_warn.so
-        session  required pam_deny.so
-      '';
+      other.entries = concatMap (entryType: [
+        { inherit entryType; control = "required"; path = "pam_warn.so"; }
+        { inherit entryType; control = "required"; path = "pam_deny.so"; }
+      ]) [ "auth" "account" "password" "session" ];
 
       # Most of these should be moved to specific modules.
       i3lock = {};
