From: "Marc 'risson' Schmitt" <marc.schmitt@risson.space>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/23] nixos/pam: rework of the entire module
Date: Sun, 29 Nov 2020 05:05:52 +0000
Message-ID: <105319.patch.9255d399ba3c@nixpkgs.nixlore.dev>
In-Reply-To: <105319@nixpkgs.nixlore.dev>
References: <105319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105319/commits/9255d399ba3cd262b09bee41f92bb4072711dc33
X-GitHub-Login: rissson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Kai Wohlfahrt <kai.wohlfahrt@gmail.com>
Signed-off-by: Marc 'risson' Schmitt <marc.schmitt@risson.space>
---
 nixos/modules/config/krb5/default.nix         |  76 +-
 nixos/modules/config/ldap.nix                 |  73 +-
 nixos/modules/config/no-x-libs.nix            |   2 +-
 nixos/modules/module-list.nix                 |   5 +-
 nixos/modules/programs/shadow.nix             |  24 +-
 nixos/modules/security/doas.nix               |   6 +-
 nixos/modules/security/google_oslogin.nix     |   8 +-
 nixos/modules/security/oath.nix               |  50 -
 nixos/modules/security/pam.nix                | 900 ------------------
 nixos/modules/security/pam/default.nix        | 190 ++++
 nixos/modules/security/pam/lib.nix            |  21 +
 .../security/pam/modules/app-armor.nix        |  52 +
 .../modules/security/pam/modules/default.nix  | 200 ++++
 .../security/pam/modules/duo-security.nix     |  45 +
 .../modules/security/pam/modules/ecryptfs.nix |  62 ++
 .../modules/security/pam/modules/fprintd.nix  |  48 +
 .../security/pam/modules/gnome-keyring.nix    |  61 ++
 nixos/modules/security/pam/modules/gnupg.nix  |  78 ++
 .../pam/modules/google-authenticator.nix      |  46 +
 .../security/pam/modules/google-os-login.nix  |  74 ++
 .../modules/security/pam/modules/kwallet.nix  |  59 ++
 nixos/modules/security/pam/modules/limits.nix |  77 ++
 .../security/pam/modules/make-home-dir.nix    |  60 ++
 nixos/modules/security/pam/modules/motd.nix   |  56 ++
 nixos/modules/security/pam/modules/mount.nix  | 102 ++
 nixos/modules/security/pam/modules/oath.nix   |  83 ++
 nixos/modules/security/pam/modules/otpw.nix   |  57 ++
 nixos/modules/security/pam/modules/p11.nix    |  76 ++
 .../security/pam/modules/ssh-agent.nix        |  52 +
 nixos/modules/security/pam/modules/u2f.nix    | 145 +++
 nixos/modules/security/pam/modules/unix.nix   | 119 +++
 nixos/modules/security/pam/modules/usb.nix    |  57 ++
 nixos/modules/security/pam/modules/yubico.nix |  97 ++
 nixos/modules/security/pam_mount.nix          |  79 --
 nixos/modules/security/pam_usb.nix            |  42 -
 nixos/modules/security/sudo.nix               |   2 +-
 nixos/modules/services/audio/jack.nix         |   4 +-
 .../desktops/gnome3/gnome-keyring.nix         |   2 +-
 nixos/modules/services/misc/sssd.nix          |  64 ++
 nixos/modules/services/monitoring/netdata.nix |   6 +-
 .../services/network-filesystems/netatalk.nix |   2 +-
 .../modules/services/networking/ssh/sshd.nix  |   6 +-
 nixos/modules/services/networking/xrdp.nix    |   2 +-
 .../services/x11/desktop-managers/gnome3.nix  |   2 +-
 .../services/x11/desktop-managers/mate.nix    |   2 +-
 .../services/x11/desktop-managers/plasma5.nix |  10 +-
 .../services/x11/display-managers/sddm.nix    |   4 +-
 nixos/modules/system/boot/systemd.nix         |   2 +-
 nixos/modules/virtualisation/lxcfs.nix        |  63 +-
 nixos/tests/ecryptfs.nix                      |   2 +-
 nixos/tests/openssh.nix                       |   4 +-
 nixos/tests/pam-oath-login.nix                |   2 +-
 nixos/tests/pam-u2f.nix                       |   2 +-
 53 files changed, 2215 insertions(+), 1148 deletions(-)
 delete mode 100644 nixos/modules/security/oath.nix
 delete mode 100644 nixos/modules/security/pam.nix
 create mode 100644 nixos/modules/security/pam/default.nix
 create mode 100644 nixos/modules/security/pam/lib.nix
 create mode 100644 nixos/modules/security/pam/modules/app-armor.nix
 create mode 100644 nixos/modules/security/pam/modules/default.nix
 create mode 100644 nixos/modules/security/pam/modules/duo-security.nix
 create mode 100644 nixos/modules/security/pam/modules/ecryptfs.nix
 create mode 100644 nixos/modules/security/pam/modules/fprintd.nix
 create mode 100644 nixos/modules/security/pam/modules/gnome-keyring.nix
 create mode 100644 nixos/modules/security/pam/modules/gnupg.nix
 create mode 100644 nixos/modules/security/pam/modules/google-authenticator.nix
 create mode 100644 nixos/modules/security/pam/modules/google-os-login.nix
 create mode 100644 nixos/modules/security/pam/modules/kwallet.nix
 create mode 100644 nixos/modules/security/pam/modules/limits.nix
 create mode 100644 nixos/modules/security/pam/modules/make-home-dir.nix
 create mode 100644 nixos/modules/security/pam/modules/motd.nix
 create mode 100644 nixos/modules/security/pam/modules/mount.nix
 create mode 100644 nixos/modules/security/pam/modules/oath.nix
 create mode 100644 nixos/modules/security/pam/modules/otpw.nix
 create mode 100644 nixos/modules/security/pam/modules/p11.nix
 create mode 100644 nixos/modules/security/pam/modules/ssh-agent.nix
 create mode 100644 nixos/modules/security/pam/modules/u2f.nix
 create mode 100644 nixos/modules/security/pam/modules/unix.nix
 create mode 100644 nixos/modules/security/pam/modules/usb.nix
 create mode 100644 nixos/modules/security/pam/modules/yubico.nix
 delete mode 100644 nixos/modules/security/pam_mount.nix
 delete mode 100644 nixos/modules/security/pam_usb.nix

diff --git a/nixos/modules/config/krb5/default.nix b/nixos/modules/config/krb5/default.nix
index c2302451d702..78cfc399ee6f 100644
--- a/nixos/modules/config/krb5/default.nix
+++ b/nixos/modules/config/krb5/default.nix
@@ -72,6 +72,10 @@ let
             (mapAttrsToList mkRelation value)
         else value));
 
+  pamCfg = config.security.pam;
+  pamModuleCfg = pamCfg.modules.krb5;
+  pamAnyEnable = any (attrByPath [ "modules" "krb5" "enable" ] false) (attrValues pamCfg.services);
+
 in {
 
   ###### interface
@@ -286,13 +290,83 @@ in {
         '';
       };
     };
+
+    security.pam =
+      let
+        moduleOptions = global: {
+          enable = mkOption {
+            type = types.bool;
+            default = if global then true else pamModuleCfg.enable;
+            description = ''
+              Whether to include authentication against krb5 in login PAM
+            '';
+          };
+        };
+      in
+      {
+        services = mkOption {
+          type = with types; attrsOf (submodule
+            ({ config, ... }: {
+              options = {
+                modules.krb5 = moduleOptions false;
+              };
+
+              config = mkIf (cfg.enable && config.modules.krb5.enable) {
+                account.krb5 = {
+                  control = "sufficient";
+                  path = "${pkgs.pam_krb5}/lib/security/pam_krb5.so";
+                  order = 4000;
+                };
+
+                auth = {
+                  krb5 = {
+                    control = { default = "ignore"; success = 1; service_err = "reset"; };
+                    path = "${pkgs.pam_krb5}/lib/security/pam_krb5.so";
+                    args = [ "use_first_pass" ];
+                    order = 34000;
+                  };
+                  ccredsValidate = {
+                    control = { default = "die"; success = "done"; };
+                    path = "${pkgs.pam_ccreds}/lib/security/pam_ccreds.so";
+                    args = [ "action=validate" "use_first_pass" ];
+                    order = 34250;
+                  };
+                  ccredsStore = {
+                    control = "sufficient";
+                    path = "${pkgs.pam_ccreds}/lib/security/pam_ccreds.so";
+                    args = [ "action=store" "use_first_pass" ];
+                    order = 34750;
+                  };
+                };
+
+                password.krb5 = {
+                  control = "sufficient";
+                  path = "${pkgs.pam_krb5}/lib/security/pam_krb5.so";
+                  args = [ "use_first_pass" ];
+                  order = 6000;
+                };
+
+                session.krb5 = {
+                  control = "optional";
+                  path = "${pkgs.pam_krb5}/lib/security/pam_krb5.so";
+                  order = 9000;
+                };
+              };
+            })
+          );
+        };
+
+        modules.krb5 = moduleOptions true;
+      };
   };
 
   ###### implementation
 
   config = mkIf cfg.enable {
 
-    environment.systemPackages = [ cfg.kerberos ];
+    environment.systemPackages = [
+      cfg.kerberos
+    ] ++ (optionals pamAnyEnable [ pkgs.pam_krb5 pkgs.pam_ccreds ]);
 
     environment.etc."krb5.conf".text = if isString cfg.config
       then cfg.config
diff --git a/nixos/modules/config/ldap.nix b/nixos/modules/config/ldap.nix
index 1a5dbcd4e26b..9b2e2dc403da 100644
--- a/nixos/modules/config/ldap.nix
+++ b/nixos/modules/config/ldap.nix
@@ -49,6 +49,11 @@ let
       --set NIX_REDIRECTS "/etc/nslcd.conf=/run/nslcd/nslcd.conf"
   '';
 
+  pamCfg = config.security.pam;
+  pamModuleCfg = pamCfg.modules.ldap;
+  pamAnyEnable = any (attrByPath [ "modules" "ldap" "enable" ] false) (attrValues pamCfg.services);
+  pam_ldap = if config.users.ldap.daemon.enable then pkgs.nss_pam_ldapd else pkgs.pam_ldap;
+
 in
 
 {
@@ -65,12 +70,6 @@ in
         description = "Whether to enable authentication against an LDAP server.";
       };
 
-      loginPam = mkOption {
-        type = types.bool;
-        default = true;
-        description = "Whether to include authentication against LDAP in login PAM";
-      };
-
       nsswitch = mkOption {
         type = types.bool;
         default = true;
@@ -218,12 +217,67 @@ in
 
     };
 
+    security.pam =
+      let
+        moduleOptions = global: {
+          enable = mkOption {
+            type = types.bool;
+            default = if global then true else pamModuleCfg.enable;
+            description = ''
+              Whether to include authentication against LDAP in login PAM
+            '';
+          };
+        };
+      in
+      {
+        services = mkOption {
+          type = with types; attrsOf (submodule
+            ({ config, ... }: {
+              options = {
+                modules.ldap = moduleOptions false;
+              };
+
+              config = mkIf (cfg.enable && config.modules.ldap.enable) {
+                account.ldap = {
+                  control = "sufficient";
+                  path = "${pam_ldap}/lib/security/pam_ldap.so";
+                  order = 2000;
+                };
+
+                auth.ldap = {
+                  control = "sufficient";
+                  path = "${pam_ldap}/lib/security/pam_ldap.so";
+                  args = [ "use_first_pass" ];
+                  order = 32000;
+                };
+
+                password.ldap = {
+                  control = "sufficient";
+                  path = "${pam_ldap}/lib/security/pam_ldap.so";
+                  order = 4000;
+                };
+
+                session.ldap = {
+                  control = "optional";
+                  path = "${pam_ldap}/lib/security/pam_ldap.so";
+                  order = 7000;
+                };
+              };
+            })
+          );
+        };
+
+        modules.ldap = moduleOptions true;
+      };
+
   };
 
   ###### implementation
 
   config = mkIf cfg.enable {
 
+    environment.systemPackages = optional pamAnyEnable pam_ldap;
+
     environment.etc = optionalAttrs (!cfg.daemon.enable) {
       "ldap.conf" = ldapConfig;
     };
@@ -294,7 +348,8 @@ in
 
   };
 
-  imports =
-    [ (mkRenamedOptionModule [ "users" "ldap" "bind" "password"] [ "users" "ldap" "bind" "passwordFile"])
-    ];
+  imports = [
+    (mkRenamedOptionModule [ "users" "ldap" "bind" "password" ] [ "users" "ldap" "bind" "passwordFile" ])
+    (mkRenamedOptionModule [ "users" "ldap" "loginPam" ] [ "security" "pam" "modules" "ldap" "enable" ])
+  ];
 }
diff --git a/nixos/modules/config/no-x-libs.nix b/nixos/modules/config/no-x-libs.nix
index c3120c2bf30d..c388710d8371 100644
--- a/nixos/modules/config/no-x-libs.nix
+++ b/nixos/modules/config/no-x-libs.nix
@@ -22,7 +22,7 @@ with lib;
 
   config = mkIf config.environment.noXlibs {
     programs.ssh.setXAuthLocation = false;
-    security.pam.services.su.forwardXAuth = lib.mkForce false;
+    security.pam.services.su.modules.forwardXAuth = lib.mkForce false;
 
     fonts.fontconfig.enable = false;
 
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 214d9356aa6a..32ad41b6e3b3 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -200,10 +200,7 @@
   ./security/hidepid.nix
   ./security/lock-kernel-modules.nix
   ./security/misc.nix
-  ./security/oath.nix
-  ./security/pam.nix
-  ./security/pam_usb.nix
-  ./security/pam_mount.nix
+  ./security/pam
   ./security/polkit.nix
   ./security/rngd.nix
   ./security/rtkit.nix
diff --git a/nixos/modules/programs/shadow.nix b/nixos/modules/programs/shadow.nix
index 386ded9d98b6..a2aafd75a9f5 100644
--- a/nixos/modules/programs/shadow.nix
+++ b/nixos/modules/programs/shadow.nix
@@ -90,22 +90,22 @@ in
       };
 
     security.pam.services =
-      { chsh = { rootOK = true; };
-        chfn = { rootOK = true; };
-        su = { rootOK = true; forwardXAuth = true; logFailures = true; };
+      { chsh.modules = { rootOK = true; };
+        chfn.modules = { rootOK = true; };
+        su.modules = { rootOK = true; forwardXAuth = true; logFailures = true; };
         passwd = {};
         # Note: useradd, groupadd etc. aren't setuid root, so it
         # doesn't really matter what the PAM config says as long as it
         # lets root in.
-        useradd = { rootOK = true; };
-        usermod = { rootOK = true; };
-        userdel = { rootOK = true; };
-        groupadd = { rootOK = true; };
-        groupmod = { rootOK = true; };
-        groupmems = { rootOK = true; };
-        groupdel = { rootOK = true; };
-        login = { startSession = true; allowNullPassword = true; showMotd = true; updateWtmp = true; };
-        chpasswd = { rootOK = true; };
+        useradd.modules = { rootOK = true; };
+        usermod.modules = { rootOK = true; };
+        userdel.modules = { rootOK = true; };
+        groupadd.modules = { rootOK = true; };
+        groupmod.modules = { rootOK = true; };
+        groupmems.modules = { rootOK = true; };
+        groupdel.modules = { rootOK = true; };
+        login.modules = { startSession = true; unix.allowNullPassword = true; motd.enable = true; updateWtmp = true; };
+        chpasswd.modules = { rootOK = true; };
       };
 
     security.wrappers = {
diff --git a/nixos/modules/security/doas.nix b/nixos/modules/security/doas.nix
index b81f2d0c2d52..3f444ca64807 100644
--- a/nixos/modules/security/doas.nix
+++ b/nixos/modules/security/doas.nix
@@ -238,9 +238,9 @@ in
       doas
     ];
 
-    security.pam.services.doas = {
-      allowNullPassword = true;
-      sshAgentAuth = true;
+    security.pam.services.doas.modules = {
+      unix.allowNullPassword = true;
+      sshAgent.enable = true;
     };
 
     environment.etc."doas.conf" = {
diff --git a/nixos/modules/security/google_oslogin.nix b/nixos/modules/security/google_oslogin.nix
index c2889a0f0d1d..a8cdbe5b7fa4 100644
--- a/nixos/modules/security/google_oslogin.nix
+++ b/nixos/modules/security/google_oslogin.nix
@@ -33,10 +33,10 @@ in
   };
 
   config = mkIf cfg.enable {
-    security.pam.services.sshd = {
-      makeHomeDir = true;
-      googleOsLoginAccountVerification = true;
-      # disabled for now: googleOsLoginAuthentication = true;
+    security.pam.services.sshd.modules = {
+      makeHomeDir.enable = true;
+      googleOsLogin.enableAccountVerification = true;
+      # disabled for now: googleOs.enableAuthentication = true;
     };
 
     security.sudo.extraConfig = ''
diff --git a/nixos/modules/security/oath.nix b/nixos/modules/security/oath.nix
deleted file mode 100644
index 93bdc851117a..000000000000
--- a/nixos/modules/security/oath.nix
+++ /dev/null
@@ -1,50 +0,0 @@
-# This module provides configuration for the OATH PAM modules.
-
-{ lib, ... }:
-
-with lib;
-
-{
-  options = {
-
-    security.pam.oath = {
-      enable = mkOption {
-        type = types.bool;
-        default = false;
-        description = ''
-          Enable the OATH (one-time password) PAM module.
-        '';
-      };
-
-      digits = mkOption {
-        type = types.enum [ 6 7 8 ];
-        default = 6;
-        description = ''
-          Specify the length of the one-time password in number of
-          digits.
-        '';
-      };
-
-      window = mkOption {
-        type = types.int;
-        default = 5;
-        description = ''
-          Specify the number of one-time passwords to check in order
-          to accommodate for situations where the system and the
-          client are slightly out of sync (iteration for HOTP or time
-          steps for TOTP).
-        '';
-      };
-
-      usersFile = mkOption {
-        type = types.path;
-        default = "/etc/users.oath";
-        description = ''
-          Set the path to file where the user's credentials are
-          stored. This file must not be world readable!
-        '';
-      };
-    };
-
-  };
-}
diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
deleted file mode 100644
index a428103eaa96..000000000000
--- a/nixos/modules/security/pam.nix
+++ /dev/null
@@ -1,900 +0,0 @@
-# This module provides configuration for the PAM (Pluggable
-# Authentication Modules) system.
-
-{ config, lib, pkgs, ... }:
-
-with lib;
-
-let
-  parentConfig = config;
-
-  pamOpts = { config, name, ... }: let cfg = config; in let config = parentConfig; in {
-
-    options = {
-
-      name = mkOption {
-        example = "sshd";
-        type = types.str;
-        description = "Name of the PAM service.";
-      };
-
-      unixAuth = mkOption {
-        default = true;
-        type = types.bool;
-        description = ''
-          Whether users can log in with passwords defined in
-          <filename>/etc/shadow</filename>.
-        '';
-      };
-
-      rootOK = mkOption {
-        default = false;
-        type = types.bool;
-        description = ''
-          If set, root doesn't need to authenticate (e.g. for the
-          <command>useradd</command> service).
-        '';
-      };
-
-      p11Auth = mkOption {
-        default = config.security.pam.p11.enable;
-        type = types.bool;
-        description = ''
-          If set, keys listed in
-          <filename>~/.ssh/authorized_keys</filename> and
-          <filename>~/.eid/authorized_certificates</filename>
-          can be used to log in with the associated PKCS#11 tokens.
-        '';
-      };
-
-      u2fAuth = mkOption {
-        default = config.security.pam.u2f.enable;
-        type = types.bool;
-        description = ''
-          If set, users listed in
-          <filename>$XDG_CONFIG_HOME/Yubico/u2f_keys</filename> (or
-          <filename>$HOME/.config/Yubico/u2f_keys</filename> if XDG variable is
-          not set) are able to log in with the associated U2F key. Path can be
-          changed using <option>security.pam.u2f.authFile</option> option.
-        '';
-      };
-
-      yubicoAuth = mkOption {
-        default = config.security.pam.yubico.enable;
-        type = types.bool;
-        description = ''
-          If set, users listed in
-          <filename>~/.yubico/authorized_yubikeys</filename>
-          are able to log in with the associated Yubikey tokens.
-        '';
-      };
-
-      googleAuthenticator = {
-        enable = mkOption {
-          default = false;
-          type = types.bool;
-          description = ''
-            If set, users with enabled Google Authenticator (created
-            <filename>~/.google_authenticator</filename>) will be required
-            to provide Google Authenticator token to log in.
-          '';
-        };
-      };
-
-      usbAuth = mkOption {
-        default = config.security.pam.usb.enable;
-        type = types.bool;
-        description = ''
-          If set, users listed in
-          <filename>/etc/pamusb.conf</filename> are able to log in
-          with the associated USB key.
-        '';
-      };
-
-      otpwAuth = mkOption {
-        default = config.security.pam.enableOTPW;
-        type = types.bool;
-        description = ''
-          If set, the OTPW system will be used (if
-          <filename>~/.otpw</filename> exists).
-        '';
-      };
-
-      googleOsLoginAccountVerification = mkOption {
-        default = false;
-        type = types.bool;
-        description = ''
-          If set, will use the Google OS Login PAM modules
-          (<literal>pam_oslogin_login</literal>,
-          <literal>pam_oslogin_admin</literal>) to verify possible OS Login
-          users and set sudoers configuration accordingly.
-          This only makes sense to enable for the <literal>sshd</literal> PAM
-          service.
-        '';
-      };
-
-      googleOsLoginAuthentication = mkOption {
-        default = false;
-        type = types.bool;
-        description = ''
-          If set, will use the <literal>pam_oslogin_login</literal>'s user
-          authentication methods to authenticate users using 2FA.
-          This only makes sense to enable for the <literal>sshd</literal> PAM
-          service.
-        '';
-      };
-
-      fprintAuth = mkOption {
-        default = config.services.fprintd.enable;
-        type = types.bool;
-        description = ''
-          If set, fingerprint reader will be used (if exists and
-          your fingerprints are enrolled).
-        '';
-      };
-
-      oathAuth = mkOption {
-        default = config.security.pam.oath.enable;
-        type = types.bool;
-        description = ''
-          If set, the OATH Toolkit will be used.
-        '';
-      };
-
-      sshAgentAuth = mkOption {
-        default = false;
-        type = types.bool;
-        description = ''
-          If set, the calling user's SSH agent is used to authenticate
-          against the keys in the calling user's
-          <filename>~/.ssh/authorized_keys</filename>.  This is useful
-          for <command>sudo</command> on password-less remote systems.
-        '';
-      };
-
-      duoSecurity = {
-        enable = mkOption {
-          default = false;
-          type = types.bool;
-          description = ''
-            If set, use the Duo Security pam module
-            <literal>pam_duo</literal> for authentication.  Requires
-            configuration of <option>security.duosec</option> options.
-          '';
-        };
-      };
-
-      startSession = mkOption {
-        default = false;
-        type = types.bool;
-        description = ''
-          If set, the service will register a new session with
-          systemd's login manager.  For local sessions, this will give
-          the user access to audio devices, CD-ROM drives.  In the
-          default PolicyKit configuration, it also allows the user to
-          reboot the system.
-        '';
-      };
-
-      setEnvironment = mkOption {
-        type = types.bool;
-        default = true;
-        description = ''
-          Whether the service should set the environment variables
-          listed in <option>environment.sessionVariables</option>
-          using <literal>pam_env.so</literal>.
-        '';
-      };
-
-      setLoginUid = mkOption {
-        type = types.bool;
-        description = ''
-          Set the login uid of the process
-          (<filename>/proc/self/loginuid</filename>) for auditing
-          purposes.  The login uid is only set by ‘entry points’ like
-          <command>login</command> and <command>sshd</command>, not by
-          commands like <command>sudo</command>.
-        '';
-      };
-
-      forwardXAuth = mkOption {
-        default = false;
-        type = types.bool;
-        description = ''
-          Whether X authentication keys should be passed from the
-          calling user to the target user (e.g. for
-          <command>su</command>)
-        '';
-      };
-
-      pamMount = mkOption {
-        default = config.security.pam.mount.enable;
-        type = types.bool;
-        description = ''
-          Enable PAM mount (pam_mount) system to mount fileystems on user login.
-        '';
-      };
-
-      allowNullPassword = mkOption {
-        default = false;
-        type = types.bool;
-        description = ''
-          Whether to allow logging into accounts that have no password
-          set (i.e., have an empty password field in
-          <filename>/etc/passwd</filename> or
-          <filename>/etc/group</filename>).  This does not enable
-          logging into disabled accounts (i.e., that have the password
-          field set to <literal>!</literal>).  Note that regardless of
-          what the pam_unix documentation says, accounts with hashed
-          empty passwords are always allowed to log in.
-        '';
-      };
-
-      nodelay = mkOption {
-        default = false;
-        type = types.bool;
-        description = ''
-          Wheather the delay after typing a wrong password should be disabled.
-        '';
-      };
-
-      requireWheel = mkOption {
-        default = false;
-        type = types.bool;
-        description = ''
-          Whether to permit root access only to members of group wheel.
-        '';
-      };
-
-      limits = mkOption {
-        description = ''
-          Attribute set describing resource limits.  Defaults to the
-          value of <option>security.pam.loginLimits</option>.
-        '';
-      };
-
-      showMotd = mkOption {
-        default = false;
-        type = types.bool;
-        description = "Whether to show the message of the day.";
-      };
-
-      makeHomeDir = mkOption {
-        default = false;
-        type = types.bool;
-        description = ''
-          Whether to try to create home directories for users
-          with <literal>$HOME</literal>s pointing to nonexistent
-          locations on session login.
-        '';
-      };
-
-      updateWtmp = mkOption {
-        default = false;
-        type = types.bool;
-        description = "Whether to update <filename>/var/log/wtmp</filename>.";
-      };
-
-      logFailures = mkOption {
-        default = false;
-        type = types.bool;
-        description = "Whether to log authentication failures in <filename>/var/log/faillog</filename>.";
-      };
-
-      enableAppArmor = mkOption {
-        default = false;
-        type = types.bool;
-        description = ''
-          Enable support for attaching AppArmor profiles at the
-          user/group level, e.g., as part of a role based access
-          control scheme.
-        '';
-      };
-
-      enableKwallet = mkOption {
-        default = false;
-        type = types.bool;
-        description = ''
-          If enabled, pam_wallet will attempt to automatically unlock the
-          user's default KDE wallet upon login. If the user has no wallet named
-          "kdewallet", or the login password does not match their wallet
-          password, KDE will prompt separately after login.
-        '';
-      };
-      sssdStrictAccess = mkOption {
-        default = false;
-        type = types.bool;
-        description = "enforce sssd access control";
-      };
-
-      enableGnomeKeyring = mkOption {
-        default = false;
-        type = types.bool;
-        description = ''
-          If enabled, pam_gnome_keyring will attempt to automatically unlock the
-          user's default Gnome keyring upon login. If the user login password does
-          not match their keyring password, Gnome Keyring will prompt separately
-          after login.
-        '';
-      };
-
-      gnupg = {
-        enable = mkOption {
-          type = types.bool;
-          default = false;
-          description = ''
-            If enabled, pam_gnupg will attempt to automatically unlock the
-            user's GPG keys with the login password via
-            <command>gpg-agent</command>. The keygrips of all keys to be
-            unlocked should be written to <filename>~/.pam-gnupg</filename>,
-            and can be queried with <command>gpg -K --with-keygrip</command>.
-            Presetting passphrases must be enabled by adding
-            <literal>allow-preset-passphrase</literal> in
-            <filename>~/.gnupg/gpg-agent.conf</filename>.
-          '';
-        };
-
-        noAutostart = mkOption {
-          type = types.bool;
-          default = false;
-          description = ''
-            Don't start <command>gpg-agent</command> if it is not running.
-            Useful in conjunction with starting <command>gpg-agent</command> as
-            a systemd user service.
-          '';
-        };
-
-        storeOnly = mkOption {
-          type = types.bool;
-          default = false;
-          description = ''
-            Don't send the password immediately after login, but store for PAM
-            <literal>session</literal>.
-          '';
-        };
-      };
-
-      text = mkOption {
-        type = types.nullOr types.lines;
-        description = "Contents of the PAM service file.";
-      };
-
-    };
-
-    config = {
-      name = mkDefault name;
-      setLoginUid = mkDefault cfg.startSession;
-      limits = mkDefault config.security.pam.loginLimits;
-
-      # !!! TODO: move the LDAP stuff to the LDAP module, and the
-      # Samba stuff to the Samba module.  This requires that the PAM
-      # module provides the right hooks.
-      text = mkDefault
-        (''
-          # Account management.
-          account required pam_unix.so
-          ${optionalString use_ldap
-              "account sufficient ${pam_ldap}/lib/security/pam_ldap.so"}
-          ${optionalString (config.services.sssd.enable && cfg.sssdStrictAccess==false)
-              "account sufficient ${pkgs.sssd}/lib/security/pam_sss.so"}
-          ${optionalString (config.services.sssd.enable && cfg.sssdStrictAccess)
-              "account [default=bad success=ok user_unknown=ignore] ${pkgs.sssd}/lib/security/pam_sss.so"}
-          ${optionalString config.krb5.enable
-              "account sufficient ${pam_krb5}/lib/security/pam_krb5.so"}
-          ${optionalString cfg.googleOsLoginAccountVerification ''
-            account [success=ok ignore=ignore default=die] ${pkgs.google-compute-engine-oslogin}/lib/pam_oslogin_login.so
-            account [success=ok default=ignore] ${pkgs.google-compute-engine-oslogin}/lib/pam_oslogin_admin.so
-          ''}
-
-          # Authentication management.
-          ${optionalString cfg.googleOsLoginAuthentication
-              "auth [success=done perm_denied=bad default=ignore] ${pkgs.google-compute-engine-oslogin}/lib/pam_oslogin_login.so"}
-          ${optionalString cfg.rootOK
-              "auth sufficient pam_rootok.so"}
-          ${optionalString cfg.requireWheel
-              "auth required pam_wheel.so use_uid"}
-          ${optionalString cfg.logFailures
-              "auth required pam_tally.so"}
-          ${optionalString (config.security.pam.enableSSHAgentAuth && cfg.sshAgentAuth)
-              "auth sufficient ${pkgs.pam_ssh_agent_auth}/libexec/pam_ssh_agent_auth.so file=${lib.concatStringsSep ":" config.services.openssh.authorizedKeysFiles}"}
-          ${optionalString cfg.fprintAuth
-              "auth sufficient ${pkgs.fprintd}/lib/security/pam_fprintd.so"}
-          ${let p11 = config.security.pam.p11; in optionalString cfg.p11Auth
-              "auth ${p11.control} ${pkgs.pam_p11}/lib/security/pam_p11.so ${pkgs.opensc}/lib/opensc-pkcs11.so"}
-          ${let u2f = config.security.pam.u2f; in optionalString cfg.u2fAuth
-              "auth ${u2f.control} ${pkgs.pam_u2f}/lib/security/pam_u2f.so ${optionalString u2f.debug "debug"} ${optionalString (u2f.authFile != null) "authfile=${u2f.authFile}"} ${optionalString u2f.interactive "interactive"} ${optionalString u2f.cue "cue"} ${optionalString (u2f.appId != null) "appid=${u2f.appId}"}"}
-          ${optionalString cfg.usbAuth
-              "auth sufficient ${pkgs.pam_usb}/lib/security/pam_usb.so"}
-          ${let oath = config.security.pam.oath; in optionalString cfg.oathAuth
-              "auth requisite ${pkgs.oathToolkit}/lib/security/pam_oath.so window=${toString oath.window} usersfile=${toString oath.usersFile} digits=${toString oath.digits}"}
-          ${let yubi = config.security.pam.yubico; in optionalString cfg.yubicoAuth
-              "auth ${yubi.control} ${pkgs.yubico-pam}/lib/security/pam_yubico.so mode=${toString yubi.mode} ${optionalString (yubi.mode == "client") "id=${toString yubi.id}"} ${optionalString yubi.debug "debug"}"}
-        '' +
-          # Modules in this block require having the password set in PAM_AUTHTOK.
-          # pam_unix is marked as 'sufficient' on NixOS which means nothing will run
-          # after it succeeds. Certain modules need to run after pam_unix
-          # prompts the user for password so we run it once with 'required' at an
-          # earlier point and it will run again with 'sufficient' further down.
-          # We use try_first_pass the second time to avoid prompting password twice
-          (optionalString (cfg.unixAuth &&
-          (config.security.pam.enableEcryptfs
-            || cfg.pamMount
-            || cfg.enableKwallet
-            || cfg.enableGnomeKeyring
-            || cfg.googleAuthenticator.enable
-            || cfg.gnupg.enable
-            || cfg.duoSecurity.enable)) ''
-              auth required pam_unix.so ${optionalString cfg.allowNullPassword "nullok"} ${optionalString cfg.nodelay "nodelay"} likeauth
-              ${optionalString config.security.pam.enableEcryptfs
-                "auth optional ${pkgs.ecryptfs}/lib/security/pam_ecryptfs.so unwrap"}
-              ${optionalString cfg.pamMount
-                "auth optional ${pkgs.pam_mount}/lib/security/pam_mount.so"}
-              ${optionalString cfg.enableKwallet
-                ("auth optional ${pkgs.plasma5.kwallet-pam}/lib/security/pam_kwallet5.so" +
-                 " kwalletd=${pkgs.kdeFrameworks.kwallet.bin}/bin/kwalletd5")}
-              ${optionalString cfg.enableGnomeKeyring
-                "auth optional ${pkgs.gnome3.gnome-keyring}/lib/security/pam_gnome_keyring.so"}
-              ${optionalString cfg.gnupg.enable
-                "auth optional ${pkgs.pam_gnupg}/lib/security/pam_gnupg.so"
-                + optionalString cfg.gnupg.storeOnly " store-only"
-               }
-              ${optionalString cfg.googleAuthenticator.enable
-                "auth required ${pkgs.googleAuthenticator}/lib/security/pam_google_authenticator.so no_increment_hotp"}
-              ${optionalString cfg.duoSecurity.enable
-                "auth required ${pkgs.duo-unix}/lib/security/pam_duo.so"}
-            '') + ''
-          ${optionalString cfg.unixAuth
-              "auth sufficient pam_unix.so ${optionalString cfg.allowNullPassword "nullok"} ${optionalString cfg.nodelay "nodelay"} likeauth try_first_pass"}
-          ${optionalString cfg.otpwAuth
-              "auth sufficient ${pkgs.otpw}/lib/security/pam_otpw.so"}
-          ${optionalString use_ldap
-              "auth sufficient ${pam_ldap}/lib/security/pam_ldap.so use_first_pass"}
-          ${optionalString config.services.sssd.enable
-              "auth sufficient ${pkgs.sssd}/lib/security/pam_sss.so use_first_pass"}
-          ${optionalString config.krb5.enable ''
-            auth [default=ignore success=1 service_err=reset] ${pam_krb5}/lib/security/pam_krb5.so use_first_pass
-            auth [default=die success=done] ${pam_ccreds}/lib/security/pam_ccreds.so action=validate use_first_pass
-            auth sufficient ${pam_ccreds}/lib/security/pam_ccreds.so action=store use_first_pass
-          ''}
-          auth required pam_deny.so
-
-          # Password management.
-          password sufficient pam_unix.so nullok sha512
-          ${optionalString config.security.pam.enableEcryptfs
-              "password optional ${pkgs.ecryptfs}/lib/security/pam_ecryptfs.so"}
-          ${optionalString cfg.pamMount
-              "password optional ${pkgs.pam_mount}/lib/security/pam_mount.so"}
-          ${optionalString use_ldap
-              "password sufficient ${pam_ldap}/lib/security/pam_ldap.so"}
-          ${optionalString config.services.sssd.enable
-              "password sufficient ${pkgs.sssd}/lib/security/pam_sss.so use_authtok"}
-          ${optionalString config.krb5.enable
-              "password sufficient ${pam_krb5}/lib/security/pam_krb5.so use_first_pass"}
-          ${optionalString cfg.enableGnomeKeyring
-              "password optional ${pkgs.gnome3.gnome-keyring}/lib/security/pam_gnome_keyring.so use_authtok"}
-
-          # Session management.
-          ${optionalString cfg.setEnvironment ''
-            session required pam_env.so conffile=${config.system.build.pamEnvironment} readenv=0
-          ''}
-          session required pam_unix.so
-          ${optionalString cfg.setLoginUid
-              "session ${
-                if config.boot.isContainer then "optional" else "required"
-              } pam_loginuid.so"}
-          ${optionalString cfg.makeHomeDir
-              "session required ${pkgs.pam}/lib/security/pam_mkhomedir.so silent skel=${config.security.pam.makeHomeDir.skelDirectory} umask=0022"}
-          ${optionalString cfg.updateWtmp
-              "session required ${pkgs.pam}/lib/security/pam_lastlog.so silent"}
-          ${optionalString config.security.pam.enableEcryptfs
-              "session optional ${pkgs.ecryptfs}/lib/security/pam_ecryptfs.so"}
-          ${optionalString cfg.pamMount
-              "session optional ${pkgs.pam_mount}/lib/security/pam_mount.so"}
-          ${optionalString use_ldap
-              "session optional ${pam_ldap}/lib/security/pam_ldap.so"}
-          ${optionalString config.services.sssd.enable
-              "session optional ${pkgs.sssd}/lib/security/pam_sss.so"}
-          ${optionalString config.krb5.enable
-              "session optional ${pam_krb5}/lib/security/pam_krb5.so"}
-          ${optionalString cfg.otpwAuth
-              "session optional ${pkgs.otpw}/lib/security/pam_otpw.so"}
-          ${optionalString cfg.startSession
-              "session optional ${pkgs.systemd}/lib/security/pam_systemd.so"}
-          ${optionalString cfg.forwardXAuth
-              "session optional pam_xauth.so xauthpath=${pkgs.xorg.xauth}/bin/xauth systemuser=99"}
-          ${optionalString (cfg.limits != [])
-              "session required ${pkgs.pam}/lib/security/pam_limits.so conf=${makeLimitsConf cfg.limits}"}
-          ${optionalString (cfg.showMotd && config.users.motd != null)
-              "session optional ${pkgs.pam}/lib/security/pam_motd.so motd=${motd}"}
-          ${optionalString (cfg.enableAppArmor && config.security.apparmor.enable)
-              "session optional ${pkgs.apparmor-pam}/lib/security/pam_apparmor.so order=user,group,default debug"}
-          ${optionalString (cfg.enableKwallet)
-              ("session optional ${pkgs.plasma5.kwallet-pam}/lib/security/pam_kwallet5.so" +
-               " kwalletd=${pkgs.kdeFrameworks.kwallet.bin}/bin/kwalletd5")}
-          ${optionalString (cfg.enableGnomeKeyring)
-              "session optional ${pkgs.gnome3.gnome-keyring}/lib/security/pam_gnome_keyring.so auto_start"}
-          ${optionalString cfg.gnupg.enable
-              "session optional ${pkgs.pam_gnupg}/lib/security/pam_gnupg.so"
-              + optionalString cfg.gnupg.noAutostart " no-autostart"
-           }
-          ${optionalString (config.virtualisation.lxc.lxcfs.enable)
-               "session optional ${pkgs.lxc}/lib/security/pam_cgfs.so -c all"}
-        '');
-    };
-
-  };
-
-
-  inherit (pkgs) pam_krb5 pam_ccreds;
-
-  use_ldap = (config.users.ldap.enable && config.users.ldap.loginPam);
-  pam_ldap = if config.users.ldap.daemon.enable then pkgs.nss_pam_ldapd else pkgs.pam_ldap;
-
-  # Create a limits.conf(5) file.
-  makeLimitsConf = limits:
-    pkgs.writeText "limits.conf"
-       (concatMapStrings ({ domain, type, item, value }:
-         "${domain} ${type} ${item} ${toString value}\n")
-         limits);
-
-  motd = pkgs.writeText "motd" config.users.motd;
-
-  makePAMService = name: service:
-    { name = "pam.d/${name}";
-      value.source = pkgs.writeText "${name}.pam" service.text;
-    };
-
-in
-
-{
-
-  imports = [
-    (mkRenamedOptionModule [ "security" "pam" "enableU2F" ] [ "security" "pam" "u2f" "enable" ])
-  ];
-
-  ###### interface
-
-  options = {
-
-    security.pam.loginLimits = mkOption {
-      default = [];
-      example =
-        [ { domain = "ftp";
-            type   = "hard";
-            item   = "nproc";
-            value  = "0";
-          }
-          { domain = "@student";
-            type   = "-";
-            item   = "maxlogins";
-            value  = "4";
-          }
-       ];
-
-     description =
-       '' Define resource limits that should apply to users or groups.
-          Each item in the list should be an attribute set with a
-          <varname>domain</varname>, <varname>type</varname>,
-          <varname>item</varname>, and <varname>value</varname>
-          attribute.  The syntax and semantics of these attributes
-          must be that described in the limits.conf(5) man page.
-
-          Note that these limits do not apply to systemd services,
-          whose limits can be changed via <option>systemd.extraConfig</option>
-          instead.
-       '';
-    };
-
-    security.pam.services = mkOption {
-      default = [];
-      type = with types; attrsOf (submodule pamOpts);
-      description =
-        ''
-          This option defines the PAM services.  A service typically
-          corresponds to a program that uses PAM,
-          e.g. <command>login</command> or <command>passwd</command>.
-          Each attribute of this set defines a PAM service, with the attribute name
-          defining the name of the service.
-        '';
-    };
-
-    security.pam.makeHomeDir.skelDirectory = mkOption {
-      type = types.str;
-      default = "/var/empty";
-      example =  "/etc/skel";
-      description = ''
-        Path to skeleton directory whose contents are copied to home
-        directories newly created by <literal>pam_mkhomedir</literal>.
-      '';
-    };
-
-    security.pam.enableSSHAgentAuth = mkOption {
-      type = types.bool;
-      default = false;
-      description =
-        ''
-          Enable sudo logins if the user's SSH agent provides a key
-          present in <filename>~/.ssh/authorized_keys</filename>.
-          This allows machines to exclusively use SSH keys instead of
-          passwords.
-        '';
-    };
-
-    security.pam.enableOTPW = mkEnableOption "the OTPW (one-time password) PAM module";
-
-    security.pam.p11 = {
-      enable = mkOption {
-        default = false;
-        type = types.bool;
-        description = ''
-          Enables P11 PAM (<literal>pam_p11</literal>) module.
-
-          If set, users can log in with SSH keys and PKCS#11 tokens.
-
-          More information can be found <link
-          xlink:href="https://github.com/OpenSC/pam_p11">here</link>.
-        '';
-      };
-
-      control = mkOption {
-        default = "sufficient";
-        type = types.enum [ "required" "requisite" "sufficient" "optional" ];
-        description = ''
-          This option sets pam "control".
-          If you want to have multi factor authentication, use "required".
-          If you want to use the PKCS#11 device instead of the regular password,
-          use "sufficient".
-
-          Read
-          <citerefentry>
-            <refentrytitle>pam.conf</refentrytitle>
-            <manvolnum>5</manvolnum>
-          </citerefentry>
-          for better understanding of this option.
-        '';
-      };
-    };
-
-    security.pam.u2f = {
-      enable = mkOption {
-        default = false;
-        type = types.bool;
-        description = ''
-          Enables U2F PAM (<literal>pam-u2f</literal>) module.
-
-          If set, users listed in
-          <filename>$XDG_CONFIG_HOME/Yubico/u2f_keys</filename> (or
-          <filename>$HOME/.config/Yubico/u2f_keys</filename> if XDG variable is
-          not set) are able to log in with the associated U2F key. The path can
-          be changed using <option>security.pam.u2f.authFile</option> option.
-
-          File format is:
-          <literal>username:first_keyHandle,first_public_key: second_keyHandle,second_public_key</literal>
-          This file can be generated using <command>pamu2fcfg</command> command.
-
-          More information can be found <link
-          xlink:href="https://developers.yubico.com/pam-u2f/">here</link>.
-        '';
-      };
-
-      authFile = mkOption {
-        default = null;
-        type = with types; nullOr path;
-        description = ''
-          By default <literal>pam-u2f</literal> module reads the keys from
-          <filename>$XDG_CONFIG_HOME/Yubico/u2f_keys</filename> (or
-          <filename>$HOME/.config/Yubico/u2f_keys</filename> if XDG variable is
-          not set).
-
-          If you want to change auth file locations or centralize database (for
-          example use <filename>/etc/u2f-mappings</filename>) you can set this
-          option.
-
-          File format is:
-          <literal>username:first_keyHandle,first_public_key: second_keyHandle,second_public_key</literal>
-          This file can be generated using <command>pamu2fcfg</command> command.
-
-          More information can be found <link
-          xlink:href="https://developers.yubico.com/pam-u2f/">here</link>.
-        '';
-      };
-
-      appId = mkOption {
-        default = null;
-        type = with types; nullOr str;
-        description = ''
-            By default <literal>pam-u2f</literal> module sets the application
-            ID to <literal>pam://$HOSTNAME</literal>.
-
-            When using <command>pamu2fcfg</command>, you can specify your
-            application ID with the <literal>-i</literal> flag.
-
-            More information can be found <link
-            xlink:href="https://developers.yubico.com/pam-u2f/Manuals/pam_u2f.8.html">
-            here</link>
-        '';
-      };
-
-      control = mkOption {
-        default = "sufficient";
-        type = types.enum [ "required" "requisite" "sufficient" "optional" ];
-        description = ''
-          This option sets pam "control".
-          If you want to have multi factor authentication, use "required".
-          If you want to use U2F device instead of regular password, use "sufficient".
-
-          Read
-          <citerefentry>
-            <refentrytitle>pam.conf</refentrytitle>
-            <manvolnum>5</manvolnum>
-          </citerefentry>
-          for better understanding of this option.
-        '';
-      };
-
-      debug = mkOption {
-        default = false;
-        type = types.bool;
-        description = ''
-          Debug output to stderr.
-        '';
-      };
-
-      interactive = mkOption {
-        default = false;
-        type = types.bool;
-        description = ''
-          Set to prompt a message and wait before testing the presence of a U2F device.
-          Recommended if your device doesn’t have a tactile trigger.
-        '';
-      };
-
-      cue = mkOption {
-        default = false;
-        type = types.bool;
-        description = ''
-          By default <literal>pam-u2f</literal> module does not inform user
-          that he needs to use the u2f device, it just waits without a prompt.
-
-          If you set this option to <literal>true</literal>,
-          <literal>cue</literal> option is added to <literal>pam-u2f</literal>
-          module and reminder message will be displayed.
-        '';
-      };
-    };
-
-    security.pam.yubico = {
-      enable = mkOption {
-        default = false;
-        type = types.bool;
-        description = ''
-          Enables Yubico PAM (<literal>yubico-pam</literal>) module.
-
-          If set, users listed in
-          <filename>~/.yubico/authorized_yubikeys</filename>
-          are able to log in with the associated Yubikey tokens.
-
-          The file must have only one line:
-          <literal>username:yubikey_token_id1:yubikey_token_id2</literal>
-          More information can be found <link
-          xlink:href="https://developers.yubico.com/yubico-pam/">here</link>.
-        '';
-      };
-      control = mkOption {
-        default = "sufficient";
-        type = types.enum [ "required" "requisite" "sufficient" "optional" ];
-        description = ''
-          This option sets pam "control".
-          If you want to have multi factor authentication, use "required".
-          If you want to use Yubikey instead of regular password, use "sufficient".
-
-          Read
-          <citerefentry>
-            <refentrytitle>pam.conf</refentrytitle>
-            <manvolnum>5</manvolnum>
-          </citerefentry>
-          for better understanding of this option.
-        '';
-      };
-      id = mkOption {
-        example = "42";
-        type = types.str;
-        description = "client id";
-      };
-
-      debug = mkOption {
-        default = false;
-        type = types.bool;
-        description = ''
-          Debug output to stderr.
-        '';
-      };
-      mode = mkOption {
-        default = "client";
-        type = types.enum [ "client" "challenge-response" ];
-        description = ''
-          Mode of operation.
-
-          Use "client" for online validation with a YubiKey validation service such as
-          the YubiCloud.
-
-          Use "challenge-response" for offline validation using YubiKeys with HMAC-SHA-1
-          Challenge-Response configurations. See the man-page ykpamcfg(1) for further
-          details on how to configure offline Challenge-Response validation.
-
-          More information can be found <link
-          xlink:href="https://developers.yubico.com/yubico-pam/Authentication_Using_Challenge-Response.html">here</link>.
-        '';
-      };
-    };
-
-    security.pam.enableEcryptfs = mkEnableOption "eCryptfs PAM module (mounting ecryptfs home directory on login)";
-
-    users.motd = mkOption {
-      default = null;
-      example = "Today is Sweetmorn, the 4th day of The Aftermath in the YOLD 3178.";
-      type = types.nullOr types.lines;
-      description = "Message of the day shown to users when they log in.";
-    };
-
-  };
-
-
-  ###### implementation
-
-  config = {
-
-    environment.systemPackages =
-      # Include the PAM modules in the system path mostly for the manpages.
-      [ pkgs.pam ]
-      ++ optional config.users.ldap.enable pam_ldap
-      ++ optional config.services.sssd.enable pkgs.sssd
-      ++ optionals config.krb5.enable [pam_krb5 pam_ccreds]
-      ++ optionals config.security.pam.enableOTPW [ pkgs.otpw ]
-      ++ optionals config.security.pam.oath.enable [ pkgs.oathToolkit ]
-      ++ optionals config.security.pam.p11.enable [ pkgs.pam_p11 ]
-      ++ optionals config.security.pam.u2f.enable [ pkgs.pam_u2f ];
-
-    boot.supportedFilesystems = optionals config.security.pam.enableEcryptfs [ "ecryptfs" ];
-
-    security.wrappers = {
-      unix_chkpwd = {
-        source = "${pkgs.pam}/sbin/unix_chkpwd.orig";
-        owner = "root";
-        setuid = true;
-      };
-    };
-
-    environment.etc = mapAttrs' makePAMService config.security.pam.services;
-
-    security.pam.services =
-      { other.text =
-          ''
-            auth     required pam_warn.so
-            auth     required pam_deny.so
-            account  required pam_warn.so
-            account  required pam_deny.so
-            password required pam_warn.so
-            password required pam_deny.so
-            session  required pam_warn.so
-            session  required pam_deny.so
-          '';
-
-        # Most of these should be moved to specific modules.
-        i3lock = {};
-        i3lock-color = {};
-        vlock = {};
-        xlock = {};
-        xscreensaver = {};
-
-        runuser = { rootOK = true; unixAuth = false; setEnvironment = false; };
-
-        /* FIXME: should runuser -l start a systemd session? Currently
-           it complains "Cannot create session: Already running in a
-           session". */
-        runuser-l = { rootOK = true; unixAuth = false; };
-      };
-
-  };
-
-}
diff --git a/nixos/modules/security/pam/default.nix b/nixos/modules/security/pam/default.nix
new file mode 100644
index 000000000000..0332e2d40348
--- /dev/null
+++ b/nixos/modules/security/pam/default.nix
@@ -0,0 +1,190 @@
+# This module provides configuration for the PAM (Pluggable
+# Authentication Modules) system.
+
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+  cfg = config.security.pam;
+  pamLib = cfg.lib;
+
+  pamEntryModule = entryType: { config, ... }: {
+    options = {
+      entryType = mkOption {
+        type = types.enum [ "account" "auth" "password" "session" ];
+        default = entryType;
+      };
+
+      control = mkOption {
+        type = pamLib.controlType;
+        description = ''
+          The PAM control for this module. It can be either on of the
+          historical basic control keywords, of a set of result-actions pairs.
+        '';
+        apply = value: if isString value then value else
+                      ("[" + concatStringsSep " " (mapAttrsToList (n: v: "${n}=${toString v}") value) + "]");
+      };
+
+      path = mkOption {
+        type = types.str;
+        description = "The path to this module shared library";
+      };
+
+      args = mkOption {
+        default = [];
+        type = types.listOf types.str;
+        description = "Arbitrary string arguments passed to this modules.";
+        apply = value: concatStringsSep " " (map toString value);
+      };
+
+      order = mkOption {
+        type = types.int;
+        description = ''
+          The order in which this module appears in the PAM service.
+          Lower means firster.
+        '';
+      };
+
+      text = mkOption {
+        type = types.str;
+        description = "The resulting line written to the PAM service.";
+        internal = true;
+      };
+    };
+
+    config = {
+      text = ''
+        ${config.entryType} ${config.control} ${config.path} ${config.args}
+      '';
+    };
+  };
+
+  entriesType = moduleName: types.orderOf {
+    before = a: b: a.value.order < b.value.order;
+    elemType = with types; (submodule (pamEntryModule moduleName));
+  };
+
+  mkEntriesOption = moduleType: mkOption {
+    type = entriesType moduleType;
+    description = ''
+      The ${moduleType}-type entries of this service.
+    '';
+
+  };
+
+  pamServiceModule = { config, ... }: {
+    options = {
+
+      account = mkEntriesOption "account";
+      auth = mkEntriesOption "auth";
+      password = mkEntriesOption "password";
+      session = mkEntriesOption "session";
+
+      text = mkOption {
+        type = types.str;
+        internal = true;
+        description = ''
+          The resulting text to be written to the PAM service file.
+        '';
+      };
+    };
+
+    config = {
+      # FIXME: this mkDefault should be removed once all modules move to the
+      # new PAM interface.
+      text = mkDefault (concatStringsSep "\n" (map (entry: entry.text) (
+        config.account ++ config.auth ++ config.password ++ config.session
+      )));
+    };
+  };
+
+  makePAMService = name: service: {
+    name = "pam.d/${name}";
+    value.text = service.text;
+  };
+in
+{
+  imports = [
+    ./modules
+  ];
+
+  options = {
+    security.pam = {
+      services = mkOption {
+        type = with types; attrsOf (submodule pamServiceModule);
+        description = ''
+          This option defines the PAM services. A services typically
+          corresponds to a program that uses PAM, e.g. <command>login</command>
+          or <command>passwd</command>.
+          Each attribute of this set defines a PAM service, with the attribute
+          name defining the name of the service.
+        '';
+      };
+
+      lib = mkOption {
+        default = {};
+        type = types.attrs;
+        internal = true;
+        description = ''
+          PAM specific functions that are used throughout modules hooking into
+          the PAM one.
+        '';
+      };
+    };
+  };
+
+  config = {
+    security.pam.lib = import ./lib.nix { inherit lib; };
+
+    environment.systemPackages = [ pkgs.pam ];
+
+    security.wrappers = {
+      unix_chkpwd = {
+        source = "${pkgs.pam}/sbin/unix_chkpwd.orig";
+        owner = "root";
+        setuid = true;
+      };
+    };
+
+    environment.etc = mapAttrs' makePAMService config.security.pam.services;
+
+    security.pam.services = {
+      other =
+        let
+          otherEntries = {
+            warn = {
+              control = "required";
+              path = "pam_warn.so";
+              order = 1;
+            };
+            deny = {
+              control = "required";
+              path = "pam_warn.so";
+              order = 2;
+            };
+          };
+        in
+        { # TODO: find out what happens if we remove these mkForce
+          auth = mkForce otherEntries;
+          account = mkForce otherEntries;
+          password = mkForce otherEntries;
+          session = mkForce otherEntries;
+        };
+
+      # Most of these should be moved to specific modules.
+      i3lock = {};
+      i3lock-color = {};
+      vlock = {};
+      xlock = {};
+      xscreensaver = {};
+
+      runuser.modules = { rootOK = true; unix.enableAuth = true; setEnvironment = false; };
+
+      /* FIXME: should runuser -l start a systemd session? Currently
+         it complains "Cannot create session: Already running in a
+         session". */
+      runuser-l.modules = { rootOK = true; unix.enableAuth = false; };
+    };
+  };
+}
diff --git a/nixos/modules/security/pam/lib.nix b/nixos/modules/security/pam/lib.nix
new file mode 100644
index 000000000000..e970cfe02642
--- /dev/null
+++ b/nixos/modules/security/pam/lib.nix
@@ -0,0 +1,21 @@
+{ lib }:
+
+with lib;
+
+rec {
+  returnCode = types.enum [
+    "success" "open_err" "symbol_err" "service_err" "system_err" "buf_err"
+    "perm_denied" "auth_err" "cred_insufficient" "authinfo_unavail"
+    "user_unknown" "maxtries" "new_authtok_reqd" "acct_expired" "session_err"
+    "cred_unavail" "cred_expired" "cred_err" "no_module_data" "conv_err"
+    "authtok_err" "authtok_recover_err" "authtok_lock_busy"
+    "authtok_disable_aging" "try_again" "ignore" "abort" "authtok_expired"
+    "module_unknown" "bad_item" "conv_again" "incomplete" "default"
+  ];
+
+  action = types.either types.int (types.enum ["ignore" "bad" "die" "ok" "done" "reset"]);
+
+  controlType = types.either
+    (types.enum [ "required" "requisite" "sufficient" "optional" "include" "substack" ])
+    (types.addCheck (types.attrsOf action) (x: all returnCode.check (attrNames x)));
+}
diff --git a/nixos/modules/security/pam/modules/app-armor.nix b/nixos/modules/security/pam/modules/app-armor.nix
new file mode 100644
index 000000000000..3de217b8a95f
--- /dev/null
+++ b/nixos/modules/security/pam/modules/app-armor.nix
@@ -0,0 +1,52 @@
+{ config, pkgs, lib, ... }:
+
+with lib;
+
+let
+  topCfg = config;
+  pamCfg = config.security.pam;
+  cfg = pamCfg.modules.appArmor;
+
+  moduleOptions = global: {
+    enable = mkOption {
+      default = if global then false else cfg.enable;
+      type = types.bool;
+      description = ''
+        Enable support for attaching AppArmor profiles at the
+        user/group level, e.g., as part of a role based access
+        control scheme.
+      '';
+    };
+  };
+in
+{
+  options = {
+    security.pam = {
+      services = mkOption {
+        type = with types; attrsOf (submodule
+          ({ config, ... }: {
+            options = {
+              modules.appArmor = moduleOptions false;
+            };
+
+            config = mkIf (config.modules.appArmor.enable && topCfg.security.apparmor.enable) {
+              session = {
+                appArmor = {
+                  control = "optional";
+                  path = "${pkgs.apparmor-pam}/lib/security/pam_apparmor.so";
+                  args = [
+                    "order=user,group,default"
+                    "debug"
+                  ];
+                  order = 15000;
+                };
+              };
+            };
+          })
+        );
+      };
+
+      modules.appArmor = moduleOptions true;
+    };
+  };
+}
diff --git a/nixos/modules/security/pam/modules/default.nix b/nixos/modules/security/pam/modules/default.nix
new file mode 100644
index 000000000000..3fb3672fb652
--- /dev/null
+++ b/nixos/modules/security/pam/modules/default.nix
@@ -0,0 +1,200 @@
+{ config, pkgs, lib, ... }:
+
+with lib;
+
+let
+  topCfg = config;
+  pamCfg = config.security.pam;
+  cfg = pamCfg.modules;
+
+  moduleOptions = global: {
+    rootOK = mkOption {
+      type = types.bool;
+      default = if global then false else cfg.rootOK;
+      description = ''
+      If true, root doesn't need to authenticate (e.g. for the
+      <command>useradd</command> service).
+      '';
+    };
+
+    startSession = mkOption {
+      default = if global then false else cfg.startSession;
+      type = types.bool;
+      description = ''
+        If set, the service will register a new session with
+        systemd's login manager.  For local sessions, this will give
+        the user access to audio devices, CD-ROM drives.  In the
+        default PolicyKit configuration, it also allows the user to
+        reboot the system.
+      '';
+    };
+
+    setEnvironment = mkOption {
+      type = types.bool;
+      default = if global then true else cfg.setEnvironment;
+      description = ''
+        Whether the service should set the environment variables
+        listed in <option>environment.sessionVariables</option>
+        using <literal>pam_env.so</literal>.
+      '';
+    };
+
+    setLoginUid = mkOption {
+      type = types.bool;
+      default = if global then cfg.startSession else cfg.setLoginUid;
+      description = ''
+        Set the login uid of the process
+        (<filename>/proc/self/loginuid</filename>) for auditing
+        purposes.  The login uid is only set by ‘entry points’ like
+        <command>login</command> and <command>sshd</command>, not by
+        commands like <command>sudo</command>.
+      '';
+    };
+
+    forwardXAuth = mkOption {
+      default = if global then false else cfg.forwardXAuth;
+      type = types.bool;
+      description = ''
+        Whether X authentication keys should be passed from the
+        calling user to the target user (e.g. for
+        <command>su</command>)
+      '';
+    };
+
+    requireWheel = mkOption {
+      default = if global then false else cfg.requireWheel;
+      type = types.bool;
+      description = ''
+        Whether to permit root access only to members of group wheel.
+      '';
+    };
+
+    updateWtmp = mkOption {
+      default = if global then false else cfg.updateWtmp;
+      type = types.bool;
+      description = "Whether to update <filename>/var/log/wtmp</filename>.";
+    };
+
+    logFailures = mkOption {
+      default = if global then false else cfg.logFailures;
+      type = types.bool;
+      description = ''
+        Whether to log authentication failures in
+        <filename>/var/log/faillog</filename>.
+      '';
+    };
+  };
+in
+{
+  options = {
+    security.pam = {
+      services = mkOption {
+        type = with types; attrsOf (submodule
+          ({ config, ... }: {
+            options = {
+              modules = moduleOptions false;
+            };
+
+            config = {
+              modules.setLoginUid = mkDefault config.modules.startSession;
+
+              auth = {
+                deny = {
+                  control = "required";
+                  path = "pam_deny.so";
+                  order = 100000;
+                };
+
+                logFailures = mkIf config.modules.logFailures {
+                  control = "required";
+                  path = "pam_tally.so";
+                  order = 13000;
+                };
+
+                requireWheel = mkIf config.modules.requireWheel {
+                  control = "required";
+                  path = "pam_wheel.so";
+                  args = [ "use_uid" ];
+                  order = 12000;
+                };
+
+                rootOK = mkIf config.modules.rootOK {
+                  control = "sufficient";
+                  path = "pam_rootok.so";
+                  order = 11000;
+                };
+              };
+
+              session = {
+                forwardXAuth = mkIf config.modules.forwardXAuth {
+                  control = "optional";
+                  path = "pam_xauth.so";
+                  args = [
+                    "xauthpath=${pkgs.xorg.xauth}/bin/xauth"
+                    "systemuser=99"
+                  ];
+                  order = 12000;
+                };
+
+                setEnvironment = mkIf config.modules.setEnvironment {
+                  control = "required";
+                  path = "pam_env.so";
+                  args = [
+                    "conffile=${topCfg.system.build.pamEnvironment}"
+                    "readenv=0"
+                  ];
+                  order = 500;
+                };
+
+                setLoginUid = mkIf config.modules.setLoginUid {
+                  control = if topCfg.boot.isContainer then "optional" else "required";
+                  path = "pam_loginuid.so";
+                  order = 2000;
+                };
+
+                startSession = mkIf config.modules.startSession {
+                  control = "optional";
+                  path = "${pkgs.systemd}/lib/security/pam_systemd.so";
+                  order = 11000;
+                };
+
+                updateWtmp = mkIf config.modules.updateWtmp {
+                  control = "required";
+                  path = "${pkgs.pam}/lib/security/pam_lastlog.so";
+                  args = [ "silent" ];
+                  order = 4000;
+                };
+              };
+            };
+          })
+        );
+      };
+
+      modules = moduleOptions true;
+    };
+  };
+
+  imports = [
+    ./app-armor.nix
+    ./duo-security.nix
+    ./ecryptfs.nix
+    ./fprintd.nix
+    ./gnome-keyring.nix
+    ./gnupg.nix
+    ./google-authenticator.nix
+    ./google-os-login.nix
+    ./kwallet.nix
+    ./limits.nix
+    ./make-home-dir.nix
+    ./motd.nix
+    ./mount.nix
+    ./oath.nix
+    ./otpw.nix
+    ./p11.nix
+    ./ssh-agent.nix
+    ./u2f.nix
+    ./unix.nix
+    ./usb.nix
+    ./yubico.nix
+  ];
+}
diff --git a/nixos/modules/security/pam/modules/duo-security.nix b/nixos/modules/security/pam/modules/duo-security.nix
new file mode 100644
index 000000000000..9c3132cd4ac7
--- /dev/null
+++ b/nixos/modules/security/pam/modules/duo-security.nix
@@ -0,0 +1,45 @@
+{ config, pkgs, lib, ... }:
+
+with lib;
+
+let
+  pamCfg = config.security.pam;
+  cfg = pamCfg.modules.duoSecurity;
+
+  moduleOptions = global: {
+    enable = mkOption {
+      default = if global then false else cfg.enable;
+      type = types.bool;
+      description = ''
+        If set, use the Duo Security pam module
+        <literal>pam_duo</literal> for authentication.  Requires
+        configuration of <option>security.duosec</option> options.
+      '';
+    };
+  };
+in
+{
+  options = {
+    security.pam = {
+      services = mkOption {
+        type = with types; attrsOf (submodule
+          ({ config, ... }: {
+            options = {
+              modules.duoSecurity = moduleOptions false;
+            };
+
+            config = mkIf config.modules.duoSecurity.enable {
+              auth.duoSecurity = {
+                control = "required";
+                path = "${pkgs.duo-unix}/lib/security/pam_duo.so";
+                order = 28000;
+              };
+            };
+          })
+        );
+      };
+
+      modules.duoSecurity = moduleOptions true;
+    };
+  };
+}
diff --git a/nixos/modules/security/pam/modules/ecryptfs.nix b/nixos/modules/security/pam/modules/ecryptfs.nix
new file mode 100644
index 000000000000..6675d53edaa4
--- /dev/null
+++ b/nixos/modules/security/pam/modules/ecryptfs.nix
@@ -0,0 +1,62 @@
+{ config, pkgs, lib, ... }:
+
+with lib;
+
+let
+  pamCfg = config.security.pam;
+  cfg = pamCfg.modules.ecryptfs;
+
+  anyEnable = any (attrByPath [ "modules" "ecryptfs" "enable" ] false) (attrValues pamCfg.services);
+
+  moduleOptions = global: {
+    enable = mkOption {
+      default = if global then false else cfg.enable;
+      type = types.bool;
+      description = ''
+        Whether to enable the eCryptfs (one-time password) PAM module (mounting
+        ecryptfs home directory on login).
+      '';
+    };
+  };
+
+  commonEntryConfig = {
+    control = "optional";
+    path = "${pkgs.ecryptfs}/lib/security/pam_ecryptfs.so";
+  };
+in
+{
+  options = {
+    security.pam = {
+      services = mkOption {
+        type = with types; attrsOf (submodule
+          ({ config, ... }: {
+            options = {
+              modules.ecryptfs = moduleOptions false;
+            };
+
+            config = mkIf config.modules.ecryptfs.enable {
+              auth.ecryptfs = commonEntryConfig // {
+                args = [ "unwrap" ];
+                order = 22000;
+              };
+
+              password.ecryptfs = commonEntryConfig // {
+                order = 2000;
+              };
+
+              session.ecryptfs = commonEntryConfig // {
+                order = 5000;
+              };
+            };
+          })
+        );
+      };
+
+      modules.ecryptfs = moduleOptions true;
+    };
+  };
+
+  config = mkIf (cfg.enable || anyEnable) {
+    boot.supportedFilesystems = [ "ecryptfs" ];
+  };
+}
diff --git a/nixos/modules/security/pam/modules/fprintd.nix b/nixos/modules/security/pam/modules/fprintd.nix
new file mode 100644
index 000000000000..8315215c77a4
--- /dev/null
+++ b/nixos/modules/security/pam/modules/fprintd.nix
@@ -0,0 +1,48 @@
+{ config, pkgs, lib, ... }:
+
+with lib;
+
+# TODO: move this to its module
+
+let
+  pamCfg = config.security.pam;
+  cfg = pamCfg.modules.fprintd;
+
+  moduleOptions = global: {
+    enable = mkOption {
+      default = if global then config.services.fprintd.enable else cfg.enable;
+      type = types.bool;
+      description = ''
+        If true, fingerprint reader will be used (if exists and
+        your fingerprints are enrolled).
+      '';
+    };
+  };
+in
+{
+  options = {
+    security.pam = {
+      services = mkOption {
+        type = with types; attrsOf (submodule
+          ({ config, ... }: {
+            options = {
+              modules.fprintd = moduleOptions false;
+            };
+
+            config = mkIf config.modules.fprintd.enable {
+              auth = {
+                fprintd = {
+                  control = "sufficient";
+                  path = "${pkgs.fprintd}/lib/security/pam_fprintd.so";
+                  order = 15000;
+                };
+              };
+            };
+          })
+        );
+      };
+
+      modules.fprintd = moduleOptions true;
+    };
+  };
+}
diff --git a/nixos/modules/security/pam/modules/gnome-keyring.nix b/nixos/modules/security/pam/modules/gnome-keyring.nix
new file mode 100644
index 000000000000..44fb80683fd6
--- /dev/null
+++ b/nixos/modules/security/pam/modules/gnome-keyring.nix
@@ -0,0 +1,61 @@
+{ config, pkgs, lib, ... }:
+
+with lib;
+
+let
+  topCfg = config;
+  pamCfg = config.security.pam;
+  cfg = pamCfg.modules.gnomeKeyring;
+
+  moduleOptions = global: {
+    enable = mkOption {
+      default = if global then false else cfg.enable;
+      type = types.bool;
+      description = ''
+        If enabled, pam_gnome_keyring will attempt to automatically unlock the
+        user's default Gnome keyring upon login. If the user login password
+        does not match their keyring password, Gnome Keyring will prompt
+        separately after login.
+      '';
+    };
+  };
+in
+{
+  options = {
+    security.pam = {
+      services = mkOption {
+        type = with types; attrsOf (submodule
+          ({ config, ... }: {
+            options = {
+              modules.gnomeKeyring = moduleOptions false;
+            };
+
+            config = mkIf config.modules.gnomeKeyring.enable {
+              auth.gnomeKeyring = {
+                control = "optional";
+                path = "${pkgs.gnome3.gnome-keyring}/lib/security/pam_gnome_keyring.so";
+                order = 25000;
+              };
+
+              password.gnomeKeyring = {
+                control = "optional";
+                path = "${pkgs.gnome3.gnome-keyring}/lib/security/pam_gnome_keyring.so";
+                args = [ "use_authtok" ];
+                order = 10000;
+              };
+
+              session.gnomeKeyring = {
+                control = "optional";
+                path = "${pkgs.gnome3.gnome-keyring}/lib/security/pam_gnome_keyring.so";
+                args = [ "auto_start" ];
+                order = 17000;
+              };
+            };
+          })
+        );
+      };
+
+      modules.gnomeKeyring = moduleOptions true;
+    };
+  };
+}
diff --git a/nixos/modules/security/pam/modules/gnupg.nix b/nixos/modules/security/pam/modules/gnupg.nix
new file mode 100644
index 000000000000..a309b1cf8ad8
--- /dev/null
+++ b/nixos/modules/security/pam/modules/gnupg.nix
@@ -0,0 +1,78 @@
+{ config, pkgs, lib, ... }:
+
+with lib;
+
+let
+  topCfg = config;
+  pamCfg = config.security.pam;
+  cfg = pamCfg.modules.gnupg;
+
+  moduleOptions = global: {
+    enable = mkOption {
+      type = types.bool;
+      default = if global then false else cfg.enable;
+      description = ''
+        If enabled, pam_gnupg will attempt to automatically unlock the
+        user's GPG keys with the login password via
+        <command>gpg-agent</command>. The keygrips of all keys to be
+        unlocked should be written to <filename>~/.pam-gnupg</filename>,
+        and can be queried with <command>gpg -K --with-keygrip</command>.
+        Presetting passphrases must be enabled by adding
+        <literal>allow-preset-passphrase</literal> in
+        <filename>~/.gnupg/gpg-agent.conf</filename>.
+      '';
+    };
+
+    noAutostart = mkOption {
+      type = types.bool;
+      default = if global then false else cfg.noAutostart;
+      description = ''
+        Don't start <command>gpg-agent</command> if it is not running.
+        Useful in conjunction with starting <command>gpg-agent</command> as
+        a systemd user service.
+      '';
+    };
+
+    storeOnly = mkOption {
+      type = types.bool;
+      default = if global then false else cfg.storeOnly;
+      description = ''
+        Don't send the password immediately after login, but store for PAM
+        <literal>session</literal>.
+      '';
+    };
+  };
+in
+{
+  options = {
+    security.pam = {
+      services = mkOption {
+        type = with types; attrsOf (submodule
+          ({ config, ... }: {
+            options = {
+              modules.gnupg = moduleOptions false;
+            };
+
+            config = mkIf config.modules.gnupg.enable {
+              auth.gnupg = {
+                control = "optional";
+                path = "${pkgs.pam_gnupg}/lib/security/pam_gnupg.so";
+                args = optional config.modules.gnupg.storeOnly "store-only";
+                order = 26000;
+              };
+
+              session.gnupg = {
+                control = "optional";
+                path = "${pkgs.pam_gnupg}/lib/security/pam_gnupg.so";
+                args = optional config.modules.gnupg.noAutostart "no-autostart";
+                order = 18000;
+              };
+            };
+          })
+        );
+      };
+
+      modules.gnupg = moduleOptions true;
+    };
+  };
+}
diff --git a/nixos/modules/security/pam/modules/google-authenticator.nix b/nixos/modules/security/pam/modules/google-authenticator.nix
new file mode 100644
index 000000000000..22537431a5c4
--- /dev/null
+++ b/nixos/modules/security/pam/modules/google-authenticator.nix
@@ -0,0 +1,46 @@
+{ config, pkgs, lib, ... }:
+
+with lib;
+
+let
+  pamCfg = config.security.pam;
+  cfg = pamCfg.modules.googleAuthenticator;
+
+  moduleOptions = global: {
+    enable = mkOption {
+      default = if global then false else cfg.enable;
+      type = types.bool;
+      description = ''
+        If set, users with enabled Google Authenticator (created
+        <filename>~/.google_authenticator</filename>) will be required
+        to provide Google Authenticator token to log in.
+      '';
+    };
+  };
+in
+{
+  options = {
+    security.pam = {
+      services = mkOption {
+        type = with types; attrsOf (submodule
+          ({ config, ... }: {
+            options = {
+              modules.googleAuthenticator = moduleOptions false;
+            };
+
+            config = mkIf config.modules.googleAuthenticator.enable {
+              auth.googleAuthenticator = {
+                control = "required";
+                path = "${pkgs.googleAuthenticator}/lib/security/pam_google_authenticator.so";
+                args = [ "no_increment_hotp" ];
+                order = 27000;
+              };
+            };
+          })
+        );
+      };
+
+      modules.googleAuthenticator = moduleOptions true;
+    };
+  };
+}
diff --git a/nixos/modules/security/pam/modules/google-os-login.nix b/nixos/modules/security/pam/modules/google-os-login.nix
new file mode 100644
index 000000000000..8197d5689a2a
--- /dev/null
+++ b/nixos/modules/security/pam/modules/google-os-login.nix
@@ -0,0 +1,74 @@
+{ config, pkgs, lib, ... }:
+
+# TODO: move this to google-os-login
+
+with lib;
+
+let
+  pamCfg = config.security.pam;
+  cfg = pamCfg.modules.googleOsLogin;
+
+  moduleOptions = global: {
+    enableAccountVerification = mkOption {
+      default = if global then false else cfg.enableAccountVerification;
+      type = types.bool;
+      description = ''
+        If true, will use the Google OS Login PAM modules
+        (<literal>pam_oslogin_login</literal>,
+        <literal>pam_oslogin_admin</literal>) to verify possible OS Login
+        users and set sudoers configuration accordingly.
+        This only makes sense to enable for the <literal>sshd</literal> PAM
+        service.
+      '';
+    };
+
+    enableAuthentication = mkOption {
+      default = if global then false else cfg.enableAuthentication;
+      type = types.bool;
+      description = ''
+        If true, will use the <literal>pam_oslogin_login</literal>'s user
+        authentication methods to authenticate users using 2FA.
+        This only makes sense to enable for the <literal>sshd</literal> PAM
+        service.
+      '';
+    };
+  };
+in
+{
+  options = {
+    security.pam = {
+      services = mkOption {
+        type = with types; attrsOf (submodule
+          ({ config, ... }: {
+            options = {
+              modules.googleOsLogin = moduleOptions false;
+            };
+
+            config = {
+              account = mkIf config.modules.googleOsLogin.enableAccountVerification {
+                googleOsLoginDie = {
+                  control = { success = "ok"; ignore = "ignore"; default = "die"; };
+                  path = "${pkgs.google-compute-engine-oslogin}/lib/pam_oslogin_login.so";
+                  order = 10000;
+                };
+                googleOsLoginIgnore = {
+                  control = { success = "ok"; default = "ignore"; };
+                  path = "${pkgs.google-compute-engine-oslogin}/lib/pam_oslogin_admin.so";
+                  order = 10500;
+                };
+              };
+
+              auth.googleOsLogin = mkIf config.modules.googleOsLogin.enableAuthentication {
+                control = { success = "done";  perm_denied = "bad";  default = "ignore"; };
+                path = "${pkgs.google-compute-engine-oslogin}/lib/pam_oslogin_login.so";
+                order = 10000;
+              };
+            };
+          })
+        );
+      };
+
+      modules.googleOsLogin = moduleOptions true;
+    };
+  };
+}
diff --git a/nixos/modules/security/pam/modules/kwallet.nix b/nixos/modules/security/pam/modules/kwallet.nix
new file mode 100644
index 000000000000..776dc4c9e92b
--- /dev/null
+++ b/nixos/modules/security/pam/modules/kwallet.nix
@@ -0,0 +1,59 @@
+{ config, pkgs, lib, ... }:
+
+with lib;
+
+let
+  topCfg = config;
+  pamCfg = config.security.pam;
+  cfg = pamCfg.modules.kwallet;
+
+  moduleOptions = global: {
+    enable = mkOption {
+      default = if global then false else cfg.enable;
+      type = types.bool;
+      description = ''
+        If enabled, pam_wallet will attempt to automatically unlock the user's
+        default KDE wallet upon login. If the user has no wallet named
+        "kdewallet", or the login password does not match their wallet
+        password, KDE will prompt separately after login.
+      '';
+    };
+  };
+in
+{
+  options = {
+    security.pam = {
+      services = mkOption {
+        type = with types; attrsOf (submodule
+          ({ config, ... }: {
+            options = {
+              modules.kwallet = moduleOptions false;
+            };
+
+            config = mkIf config.modules.kwallet.enable {
+              auth.kwallet = {
+                control = "optional";
+                path = "${pkgs.plasma5.kwallet-pam}/lib/security/pam_kwallet5.so";
+                args = [
+                  "kwalletd=${pkgs.kdeFrameworks.kwallet.bin}/bin/kwalletd5"
+                ];
+                order = 24000;
+              };
+
+              session.kwallet = {
+                control = "optional";
+                path = "${pkgs.plasma5.kwallet-pam}/lib/security/pam_kwallet5.so";
+                args = [
+                  "kwalletd=${pkgs.kdeFrameworks.kwallet.bin}/bin/kwalletd5"
+                ];
+                order = 16000;
+              };
+            };
+          })
+        );
+      };
+
+      modules.kwallet = moduleOptions true;
+    };
+  };
+}
diff --git a/nixos/modules/security/pam/modules/limits.nix b/nixos/modules/security/pam/modules/limits.nix
new file mode 100644
index 000000000000..7ab08b3f7e8b
--- /dev/null
+++ b/nixos/modules/security/pam/modules/limits.nix
@@ -0,0 +1,77 @@
+{ config, pkgs, lib, ... }:
+
+with lib;
+
+let
+  pamCfg = config.security.pam;
+  cfg = pamCfg.modules.limits;
+
+  limitSubmodule = {
+    options = {
+      domain = mkOption {
+        type = types.str;
+      };
+      type = mkOption {
+        type = types.str;
+      };
+      item = mkOption {
+        type = types.str;
+      };
+      value = mkOption {
+        type = with types; oneOf [ str int ];
+      };
+    };
+  };
+
+  moduleOption = mkOption {
+    type = with types; listOf (submodule limitSubmodule);
+    default = [];
+    description = ''
+      Define resource limits that should apply to users or groups.
+      Each item in the list should be an attribute set with a
+      <varname>domain</varname>, <varname>type</varname>,
+      <varname>item</varname>, and <varname>value</varname>
+      attribute. The syntax and semantics of these attributes
+      must be that described in the limits.conf(5) man page.
+
+      Note that these limits do not apply to systemd services,
+      whose limits can be changed via <option>systemd.extraConfig</option>
+      instead.
+    '';
+  };
+
+  makeLimitsConf = limits: pkgs.writeText "limits.conf"
+    (concatMapStringsSep "\n" ({ domain, type, item, value }:
+      "${domain} ${type} ${item} ${toString value}")
+    limits);
+in
+{
+  options = {
+    security.pam = {
+      services = mkOption {
+        type = with types; attrsOf (submodule
+          ({ config, ... }: {
+            options = {
+              modules.limits = moduleOption;
+            };
+
+            config = {
+              modules.limits = mkDefault cfg;
+
+              session.limits = mkIf (config.modules.limits != []) {
+                control = "required";
+                path = "${pkgs.pam}/lib/security/pam_limits.so";
+                args = [
+                  "conf=${makeLimitsConf config.modules.limits}"
+                ];
+                order = 13000;
+              };
+            };
+          })
+        );
+      };
+
+      modules.limits = moduleOption;
+    };
+  };
+}
diff --git a/nixos/modules/security/pam/modules/make-home-dir.nix b/nixos/modules/security/pam/modules/make-home-dir.nix
new file mode 100644
index 000000000000..ac5131c2e70b
--- /dev/null
+++ b/nixos/modules/security/pam/modules/make-home-dir.nix
@@ -0,0 +1,60 @@
+{ config, pkgs, lib, ... }:
+
+with lib;
+
+let
+  pamCfg = config.security.pam;
+  cfg = pamCfg.modules.makeHomeDir;
+
+  moduleOptions = global: {
+    enable = mkOption {
+      default = if global then false else cfg.enable;
+      type = types.bool;
+      description = ''
+        Whether to try to create home directories for users
+        with <literal>$HOME</literal>s pointing to nonexistent
+        locations on session login.
+      '';
+    };
+
+    skelDirectory = mkOption {
+      type = types.str;
+      default = if global then "/var/empty" else cfg.skelDirectory;
+      example =  "/etc/skel";
+      description = ''
+        Path to skeleton directory whose contents are copied to home
+        directories newly created by <literal>pam_mkhomedir</literal>.
+      '';
+    };
+  };
+in
+{
+  options = {
+    security.pam = {
+      services = mkOption {
+        type = with types; attrsOf (submodule
+          ({ config, ... }: {
+            options = {
+              modules.makeHomeDir = moduleOptions false;
+            };
+
+            config = mkIf config.modules.makeHomeDir.enable {
+              session.makeHomeDir = {
+                control = "required";
+                path = "${pkgs.pam}/lib/security/pam_mkhomedir.so";
+                args = [
+                  "silent"
+                  "skel=${config.modules.makeHomeDir.skelDirectory}"
+                  "umask=0022"
+                ];
+                order = 3000;
+              };
+            };
+          })
+        );
+      };
+
+      modules.makeHomeDir = moduleOptions true;
+    };
+  };
+}
diff --git a/nixos/modules/security/pam/modules/motd.nix b/nixos/modules/security/pam/modules/motd.nix
new file mode 100644
index 000000000000..63de0831a705
--- /dev/null
+++ b/nixos/modules/security/pam/modules/motd.nix
@@ -0,0 +1,56 @@
+{ config, pkgs, lib, ... }:
+
+with lib;
+
+let
+  topCfg = config;
+  pamCfg = config.security.pam;
+  cfg = pamCfg.modules.motd;
+
+  moduleOptions = global: {
+    enable = mkOption {
+      default = if global then false else cfg.enable;
+      type = types.bool;
+      description = "Whether to show the message of the day.";
+    };
+
+    motdFile = mkOption {
+      type = types.path;
+      default = pkgs.writeText "motd" config.users.motd;
+      description = "The path to the motd file.";
+    };
+  };
+in
+{
+  options = {
+    security.pam = {
+      services = mkOption {
+        type = with types; attrsOf (submodule
+          ({ config, ... }: {
+            options = {
+              modules.motd = moduleOptions false;
+            };
+
+            config = mkIf (config.modules.motd.enable && topCfg.users.motd != null) {
+              session.motd = {
+                control = "optional";
+                path = "${pkgs.pam}/lib/security/pam_motd.so";
+                args = [ "motd=${config.motdFile}" ];
+                order = 14000;
+              };
+            };
+          })
+        );
+      };
+
+      modules.motd = moduleOptions true;
+    };
+
+    users.motd = mkOption {
+      default = null;
+      type = types.nullOr types.lines;
+      description = "Message of the day shown to users when they log in.";
+      example = "Today is Sweetmorn, the 4th day of The Aftermath in the YOLD 3178.";
+    };
+  };
+}
diff --git a/nixos/modules/security/pam/modules/mount.nix b/nixos/modules/security/pam/modules/mount.nix
new file mode 100644
index 000000000000..c69805cf8643
--- /dev/null
+++ b/nixos/modules/security/pam/modules/mount.nix
@@ -0,0 +1,102 @@
+{ config, pkgs, lib, ... }:
+
+with lib;
+
+let
+  pamCfg = config.security.pam;
+  cfg = pamCfg.modules.mount;
+
+  anyEnable = any (attrByPath [ "modules" "mount" "enable" ] false) (attrValues pamCfg.services);
+
+  moduleOptions = global: {
+    enable = mkOption {
+      type = types.bool;
+      default = if global then false else cfg.enable;
+      description = ''
+        Enable PAM mount system to mount fileystems on user login.
+      '';
+    };
+
+    extraVolumes = mkOption {
+      type = types.listOf types.str;
+      default = if global then [] else cfg.extraVolumes;
+      description = ''
+        List of volume definitions for pam_mount.
+        For more information, visit <link
+        xlink:href="http://pam-mount.sourceforge.net/pam_mount.conf.5.html" />.
+      '';
+    };
+  };
+in
+{
+  options = {
+    security.pam = {
+      services = mkOption {
+        type = with types; attrsOf (submodule
+          ({ config, ... }: {
+            options = {
+              # Extra volumes can only be defined globally
+              modules.mount = removeAttrs (moduleOptions false) [ "extraVolumes" ];
+            };
+
+            config = mkIf config.modules.mount.enable {
+              auth.mount = {
+                control = "optional";
+                path = "${pkgs.pam_mount}/lib/security/pam_mount.so";
+                order = 23000;
+              };
+
+              password.mount = {
+                control = "optional";
+                path = "${pkgs.pam_mount}/lib/security/pam_mount.so";
+                order = 3000;
+              };
+
+              session.mount = {
+                control = "optional";
+                path = "${pkgs.pam_mount}/lib/security/pam_mount.so";
+                order = 6000;
+              };
+            };
+          })
+        );
+      };
+
+      modules.mount = moduleOptions true;
+    };
+  };
+
+  config = mkIf (cfg.enable || anyEnable) {
+    environment.systemPackages = [ pkgs.pam_mount ];
+    environment.etc."security/pam_mount.conf.xml" = {
+      source =
+        let
+          extraUserVolumes = filterAttrs (n: u: u.cryptHomeLuks != null) config.users.users;
+          userVolumeEntry = user: "<volume user=\"${user.name}\" path=\"${user.cryptHomeLuks}\" mountpoint=\"${user.home}\" />\n";
+        in
+        pkgs.writeText "pam_mount.conf.xml" ''
+          <?xml version="1.0" encoding="utf-8" ?>
+          <!DOCTYPE pam_mount SYSTEM "pam_mount.conf.xml.dtd">
+          <!-- auto generated from Nixos: modules/config/users-groups.nix -->
+          <pam_mount>
+          <debug enable="0" />
+
+          <!-- if activated, requires ofl from hxtools to be present -->
+          <logout wait="0" hup="no" term="no" kill="no" />
+          <!-- set PATH variable for pam_mount module -->
+          <path>${pkgs.utillinux}/bin</path>
+          <!-- create mount point if not present -->
+          <mkmountpoint enable="1" remove="true" />
+
+          <!-- specify the binaries to be called -->
+          <cryptmount>${pkgs.pam_mount}/bin/mount.crypt %(VOLUME) %(MNTPT)</cryptmount>
+          <cryptumount>${pkgs.pam_mount}/bin/umount.crypt %(MNTPT)</cryptumount>
+          <pmvarrun>${pkgs.pam_mount}/bin/pmvarrun -u %(USER) -o %(OPERATION)</pmvarrun>
+
+          ${concatStrings (map userVolumeEntry (attrValues extraUserVolumes))}
+          ${concatStringsSep "\n" cfg.extraVolumes}
+          </pam_mount>
+        '';
+    };
+  };
+}
diff --git a/nixos/modules/security/pam/modules/oath.nix b/nixos/modules/security/pam/modules/oath.nix
new file mode 100644
index 000000000000..d43c270626d9
--- /dev/null
+++ b/nixos/modules/security/pam/modules/oath.nix
@@ -0,0 +1,83 @@
+{ config, pkgs, lib, ... }:
+
+with lib;
+
+let
+  pamCfg = config.security.pam;
+  cfg = pamCfg.modules.oath;
+
+  anyEnable = any (attrByPath [ "modules" "oath" "enable" ] false) (attrValues pamCfg.services);
+
+  moduleOptions = global: {
+    enable = mkOption {
+      type = types.bool;
+      default = if global then false else cfg.enable;
+      description = ''
+        Enable the OATH (one-time password) PAM module.
+      '';
+    };
+
+    digits = mkOption {
+      type = types.enum [ 6 7 8 ];
+      default = if global then 6 else cfg.digits;
+      description = ''
+        Specify the length of the one-time password in number of
+        digits.
+      '';
+    };
+
+    window = mkOption {
+      type = types.int;
+      default = if global then 5 else cfg.window;
+      description = ''
+        Specify the number of one-time passwords to check in order
+        to accommodate for situations where the system and the
+        client are slightly out of sync (iteration for HOTP or time
+        steps for TOTP).
+      '';
+    };
+
+    usersFile = mkOption {
+      type = types.path;
+      default = if global then "/etc/users.oath" else cfg.usersFile;
+      description = ''
+        Set the path to file where the user's credentials are
+        stored. This file must not be world readable!
+      '';
+    };
+  };
+in
+{
+  options = {
+    security.pam = {
+      services = mkOption {
+        type = with types; attrsOf (submodule
+          ({ config, ... }: {
+            options = {
+              modules.oath = moduleOptions false;
+            };
+
+            config = mkIf config.modules.oath.enable {
+              auth.oath = {
+                control = "requisite";
+                path = "${pkgs.oathToolkit}/lib/security/pam_oath.so";
+                args = [
+                  "window=${toString config.modules.oath.window}"
+                  "usersfile=${toString config.modules.oath.usersFile}"
+                  "digits=${toString config.modules.oath.digits}"
+                ];
+                order = 19000;
+              };
+            };
+          })
+        );
+      };
+
+      modules.oath = moduleOptions true;
+    };
+  };
+
+  config = mkIf (cfg.enable || anyEnable) {
+    environment.systemPackages = [ pkgs.oathToolkit ];
+  };
+}
diff --git a/nixos/modules/security/pam/modules/otpw.nix b/nixos/modules/security/pam/modules/otpw.nix
new file mode 100644
index 000000000000..ac7f8986291c
--- /dev/null
+++ b/nixos/modules/security/pam/modules/otpw.nix
@@ -0,0 +1,57 @@
+{ config, pkgs, lib, ... }:
+
+with lib;
+
+let
+  pamCfg = config.security.pam;
+  cfg = pamCfg.modules.otpw;
+
+  anyEnable = any (attrByPath [ "modules" "otpw" "enable" ] false) (attrValues pamCfg.services);
+
+  moduleOptions = global: {
+    enable = mkOption {
+      default = if global then false else cfg.enable;
+      type = types.bool;
+      description = ''
+        Whether to enable the OTPW (one-time password) PAM module.
+        If true, the OTPW system will be used (if <filename>~/.otpw</filename>
+        exists).
+      '';
+    };
+  };
+in
+{
+  options = {
+    security.pam = {
+      services = mkOption {
+        type = with types; attrsOf (submodule
+          ({ config, ... }: {
+            options = {
+              modules.otpw = moduleOptions false;
+            };
+
+            config = mkIf config.modules.otpw.enable {
+              auth.otpw = {
+                control = "sufficient";
+                path = "${pkgs.otpw}/lib/security/pam_otpw.so";
+                order = 31000;
+              };
+
+              session.otpw = {
+                control = "optional";
+                path = "${pkgs.otpw}/lib/security/pam_otpw.so";
+                order = 10000;
+              };
+            };
+          })
+        );
+      };
+
+      modules.otpw = moduleOptions true;
+    };
+  };
+
+  config = mkIf (cfg.enable || anyEnable) {
+    environment.systemPackages = [ pkgs.otpw ];
+  };
+}
diff --git a/nixos/modules/security/pam/modules/p11.nix b/nixos/modules/security/pam/modules/p11.nix
new file mode 100644
index 000000000000..f9933926aa3e
--- /dev/null
+++ b/nixos/modules/security/pam/modules/p11.nix
@@ -0,0 +1,76 @@
+{ config, pkgs, lib, ... }:
+
+with lib;
+
+let
+  pamCfg = config.security.pam;
+  pamLib = pamCfg.lib;
+  cfg = pamCfg.modules.p11;
+
+  anyEnable = any (attrByPath [ "modules" "p11" "enable" ] false) (attrValues pamCfg.services);
+
+  moduleOptions = global: {
+    enable = mkOption {
+      default = if global then false else cfg.enable;
+      type = types.bool;
+      description = ''
+        Enables P11 PAM (<literal>pam_p11</literal>) module.
+
+        If set, users can log in with SSH keys and PKCS#11 tokens.
+
+        More information can be found <link
+        xlink:href="https://github.com/OpenSC/pam_p11">here</link>.
+      '';
+    };
+
+    control = mkOption {
+      default = if global then "sufficient" else cfg.control;
+      type = pamLib.controlType;
+      description = ''
+        This option sets pam "control".
+        If you want to have multi factor authentication, use "required".
+        If you want to use the PKCS#11 device instead of the regular
+        password, use "sufficient".
+
+        Read
+        <citerefentry>
+          <refentrytitle>pam.conf</refentrytitle>
+          <manvolnum>5</manvolnum>
+        </citerefentry>
+        for better understanding of this option.
+      '';
+    };
+  };
+in
+{
+  options = {
+    security.pam = {
+      services = mkOption {
+        type = with types; attrsOf (submodule
+          ({ config, ... }: {
+            options = {
+              modules.p11 = moduleOptions false;
+            };
+
+            config = mkIf config.modules.p11.enable {
+              auth = {
+                p11 = {
+                  inherit (configmodules.p11) control;
+                  path = "${pkgs.pam_p11}/lib/security/pam_p11.so";
+                  args = [ "${pkgs.opensc}/lib/opensc-pkcs11.so" ];
+                  order = 16000;
+                };
+              };
+            };
+          })
+        );
+      };
+
+      modules.p11 = moduleOptions true;
+    };
+  };
+
+  config = mkIf (cfg.enable || anyEnable) {
+    environment.systemPackages = [ pkgs.pam_p11 ];
+  };
+}
diff --git a/nixos/modules/security/pam/modules/ssh-agent.nix b/nixos/modules/security/pam/modules/ssh-agent.nix
new file mode 100644
index 000000000000..7443b40f96cf
--- /dev/null
+++ b/nixos/modules/security/pam/modules/ssh-agent.nix
@@ -0,0 +1,52 @@
+{ config, pkgs, lib, ... }:
+
+with lib;
+
+let
+  topCfg = config;
+  pamCfg = config.security.pam;
+  cfg = pamCfg.modules.sshAgent;
+
+  moduleOptions = global: {
+    enable = mkOption {
+      default = if global then false else cfg.enable;
+      type = types.bool;
+      description = ''
+        Enable sudo logins if the user's SSH agent provides a key
+        present in <filename>~/.ssh/authorized_keys</filename>.
+        This allows machines to exclusively use SSH keys instead of
+        passwords.
+      '';
+    };
+  };
+in
+{
+  options = {
+    security.pam = {
+      services = mkOption {
+        type = with types; attrsOf (submodule
+          ({ config, ... }: {
+            options = {
+              modules.sshAgent = moduleOptions false;
+            };
+
+            config = mkIf config.modules.sshAgent.enable {
+              auth = {
+                sshAgent = {
+                  control = "sufficient";
+                  path = "${pkgs.pam_ssh_agent_auth}/libexec/pam_ssh_agent_auth.so";
+                  args = [
+                    "file=${lib.concatStringsSep ":" topCfg.services.openssh.authorizedKeysFiles}"
+                  ];
+                  order = 14000;
+                };
+              };
+            };
+          })
+        );
+      };
+
+      modules.sshAgent = moduleOptions true;
+    };
+  };
+}
diff --git a/nixos/modules/security/pam/modules/u2f.nix b/nixos/modules/security/pam/modules/u2f.nix
new file mode 100644
index 000000000000..e217e466bdfc
--- /dev/null
+++ b/nixos/modules/security/pam/modules/u2f.nix
@@ -0,0 +1,145 @@
+{ config, pkgs, lib, ... }:
+
+with lib;
+
+let
+  pamCfg = config.security.pam;
+  pamLib = pamCfg.lib;
+  cfg = pamCfg.modules.u2f;
+
+  anyEnable = any (attrByPath [ "modules" "u2f" "enable" ] false) (attrValues pamCfg.services);
+
+  moduleOptions = global: {
+    enable = mkOption {
+      default = if global then false else cfg.enable;
+      type = types.bool;
+      description = ''
+        Enables U2F PAM (<literal>pam-u2f</literal>) module.
+        If set, users listed in
+        <filename>$XDG_CONFIG_HOME/Yubico/u2f_keys</filename> (or
+        <filename>$HOME/.config/Yubico/u2f_keys</filename> if XDG variable is
+        not set) are able to log in with the associated U2F key. The path can
+        be changed using <option>security.pam.u2f.authFile</option> option.
+        File format is:
+        <literal>username:first_keyHandle,first_public_key: second_keyHandle,second_public_key</literal>
+        This file can be generated using <command>pamu2fcfg</command> command.
+        More information can be found <link
+        xlink:href="https://developers.yubico.com/pam-u2f/">here</link>.
+      '';
+    };
+
+    authFile = mkOption {
+      default = if global then null else cfg.authFile;
+      type = with types; nullOr path;
+      description = ''
+        By default <literal>pam-u2f</literal> module reads the keys from
+        <filename>$XDG_CONFIG_HOME/Yubico/u2f_keys</filename> (or
+        <filename>$HOME/.config/Yubico/u2f_keys</filename> if XDG variable is
+        not set).
+        If you want to change auth file locations or centralize database (for
+        example use <filename>/etc/u2f-mappings</filename>) you can set this
+        option.
+        File format is:
+        <literal>username:first_keyHandle,first_public_key: second_keyHandle,second_public_key</literal>
+        This file can be generated using <command>pamu2fcfg</command> command.
+        More information can be found <link
+        xlink:href="https://developers.yubico.com/pam-u2f/">here</link>.
+      '';
+    };
+
+    appId = mkOption {
+      default = if global then null else cfg.appId;
+      type = with types; nullOr str;
+      description = ''
+        By default <literal>pam-u2f</literal> module sets the application
+        ID to <literal>pam://$HOSTNAME</literal>.
+        When using <command>pamu2fcfg</command>, you can specify your
+        application ID with the <literal>-i</literal> flag.
+        More information can be found <link
+        xlink:href="https://developers.yubico.com/pam-u2f/Manuals/pam_u2f.8.html">
+        here</link>
+      '';
+    };
+
+    control = mkOption {
+      default = if global then "sufficient" else cfg.control;
+      type = pamLib.controlType;
+      description = ''
+        This option sets pam "control".
+        If you want to have multi factor authentication, use "required".
+        If you want to use U2F device instead of regular password, use "sufficient".
+        Read
+        <citerefentry>
+        <refentrytitle>pam.conf</refentrytitle>
+        <manvolnum>5</manvolnum>
+        </citerefentry>
+        for better understanding of this option.
+      '';
+    };
+
+    debug = mkOption {
+      default = if global then false else cfg.debug;
+      type = types.bool;
+      description = ''
+        Debug output to stderr.
+      '';
+    };
+
+    interactive = mkOption {
+      default = if global then false else cfg.interactive;
+      type = types.bool;
+      description = ''
+        Set to prompt a message and wait before testing the presence of a U2F device.
+        Recommended if your device doesn’t have a tactile trigger.
+      '';
+    };
+
+    cue = mkOption {
+      default = if global then false else cfg.cue;
+      type = types.bool;
+      description = ''
+        By default <literal>pam-u2f</literal> module does not inform user
+        that he needs to use the u2f device, it just waits without a prompt.
+        If you set this option to <literal>true</literal>,
+        <literal>cue</literal> option is added to <literal>pam-u2f</literal>
+        module and reminder message will be displayed.
+      '';
+    };
+  };
+in
+{
+  options = {
+    security.pam = {
+      services = mkOption {
+        type = with types; attrsOf (submodule
+          ({ config, ... }: {
+            options = {
+              modules.u2f = moduleOptions false;
+            };
+
+            config = mkIf config.modules.u2f.enable {
+              auth.u2f = {
+                inherit (config.modules.u2f) control;
+                path = "${pkgs.pam_u2f}/lib/security/pam_u2f.so";
+                args = flatten [
+                  (optional config.modules.u2f.debug "debug")
+                  (optional (config.modules.u2f.authFile != null) "authFile=${config.modules.u2f.authFile}")
+                  (optional config.modules.u2f.interactive "interactive")
+                  (optional config.modules.u2f.cue "cue")
+                  (optional (config.modules.u2f.appId != null) "appid=${config.modules.u2f.appId}")
+                ];
+                order = 17000;
+              };
+            };
+          })
+        );
+      };
+
+      modules.u2f = moduleOptions true;
+    };
+  };
+
+  config = mkIf (cfg.enable || anyEnable) {
+    environment.systemPackages = [ pkgs.pam_u2f ];
+  };
+}
diff --git a/nixos/modules/security/pam/modules/unix.nix b/nixos/modules/security/pam/modules/unix.nix
new file mode 100644
index 000000000000..2c22cab953b6
--- /dev/null
+++ b/nixos/modules/security/pam/modules/unix.nix
@@ -0,0 +1,119 @@
+{ config, pkgs, lib, ... }:
+
+with lib;
+
+let
+  topCfg = config;
+  pamCfg = config.security.pam;
+  cfg = pamCfg.modules.unix;
+
+  moduleOptions = global: {
+    enableAuth = mkOption {
+      default = if global then true else cfg.enableAuth;
+      type = types.bool;
+      description = ''
+        Whether users can log in with passwords defined in
+        <filename>/etc/shadow</filename>.
+      '';
+    };
+
+    allowNullPassword = mkOption {
+      default = if global then false else cfg.allowNullPassword;
+      type = types.bool;
+      description = ''
+        Whether to allow logging into accounts that have no password
+        set (i.e., have an empty password field in
+        <filename>/etc/passwd</filename> or
+        <filename>/etc/group</filename>).  This does not enable
+        logging into disabled accounts (i.e., that have the password
+        field set to <literal>!</literal>).  Note that regardless of
+        what the pam_unix documentation says, accounts with hashed
+        empty passwords are always allowed to log in.
+      '';
+    };
+
+    nodelay = mkOption {
+      default = if global then false else cfg.nodelay;
+      type = types.bool;
+      description = ''
+        Whether the delay after typing a wrong password should be disabled.
+      '';
+    };
+  };
+
+  # Modules in this block require having the password set in PAM_AUTHTOK.
+  # pam_unix is marked as 'sufficient' on NixOS which means nothing will run
+  # after it succeeds. Certain modules need to run after pam_unix
+  # prompts the user for password so we run it once with 'required' at an
+  # earlier point and it will run again with 'sufficient' further down.
+  # We use try_first_pass the second time to avoid prompting password twice
+  needRequired = moduleCfg: moduleCfg.ecryptfs.enable
+                         || moduleCfg.mount.enable
+                         || moduleCfg.kwallet.enable
+                         || moduleCfg.gnomeKeyring.enable
+                         || moduleCfg.googleAuthenticator.enable
+                         || moduleCfg.gnupg.enable
+                         || moduleCfg.duoSecurity.enable;
+in
+{
+  options = {
+    security.pam = {
+      services = mkOption {
+        type = with types; attrsOf (submodule
+          ({ config, ... }: {
+            options = {
+              modules.unix = moduleOptions false;
+            };
+
+            config = {
+              account.unix = {
+                control = "required";
+                path = "pam_unix.so";
+                order = 1000;
+              };
+
+              auth = mkIf config.modules.unix.enableAuth {
+                unixRequired = mkIf (needRequired config.modules) {
+                  control = "required";
+                  path = "pam_unix.so";
+                  args = flatten [
+                    (optional config.modules.unix.allowNullPassword "nullok")
+                    (optionalString config.modules.unix.nodelay "nodelay")
+                    "likeauth"
+                  ];
+                  order = 21000;
+                };
+                unix = {
+                  control = "sufficient";
+                  path = "pam_unix.so";
+                  args = flatten [
+                    (optional config.modules.unix.allowNullPassword "nullok")
+                    (optional config.modules.unix.nodelay "nodelay")
+                    "likeauth"
+                    "try_first_pass"
+                  ];
+                  order = 30000;
+                };
+              };
+
+              password.unix = {
+                control = "sufficient";
+                path = "pam_unix.so";
+                args = [ "nullok" "sha512" ];
+                order = 1000;
+              };
+
+              session.unix = {
+                control = "required";
+                path = "pam_unix.so";
+                order = 1000;
+              };
+            };
+          })
+        );
+      };
+
+      modules.unix = moduleOptions true;
+    };
+  };
+}
diff --git a/nixos/modules/security/pam/modules/usb.nix b/nixos/modules/security/pam/modules/usb.nix
new file mode 100644
index 000000000000..e322b9655148
--- /dev/null
+++ b/nixos/modules/security/pam/modules/usb.nix
@@ -0,0 +1,57 @@
+{ config, pkgs, lib, ... }:
+
+with lib;
+
+let
+  pamCfg = config.security.pam;
+  cfg = pamCfg.modules.usb;
+
+  anyEnable = any (attrByPath [ "modules" "usb" "enable" ] false) (attrValues pamCfg.services);
+
+  moduleOptions = global: {
+    enable = mkOption {
+      type = types.bool;
+      default = if global then false else cfg.enable;
+      description = ''
+        Enable USB login for all login systems that support it. For more
+        information, visit <link
+        xlink:href="https://github.com/aluzzardi/pam_usb/wiki/Getting-Started#setting-up-devices-and-users" />.
+      '';
+    };
+  };
+in
+{
+  options = {
+    security.pam = {
+      services = mkOption {
+        type = with types; attrsOf (submodule
+          ({ config, ... }: {
+            options = {
+              modules.usb = moduleOptions false;
+            };
+
+            config = mkIf config.modules.usb.enable {
+              auth.usb = {
+                control = "sufficient";
+                path = "${pkgs.pam_usb}/lib/security/pam_usb.so";
+                order = 18000;
+              };
+            };
+          })
+        );
+      };
+
+      modules.usb = moduleOptions true;
+    };
+  };
+
+  config = mkIf (cfg.enable || anyEnable) {
+    # Make sure pmount and pumount are setuid wrapped.
+    security.wrappers = {
+      pmount.source = "${pkgs.pmount.out}/bin/pmount";
+      pumount.source = "${pkgs.pmount.out}/bin/pumount";
+    };
+
+    environment.systemPackages = [ pkgs.pmount ];
+  };
+}
diff --git a/nixos/modules/security/pam/modules/yubico.nix b/nixos/modules/security/pam/modules/yubico.nix
new file mode 100644
index 000000000000..c0e963636351
--- /dev/null
+++ b/nixos/modules/security/pam/modules/yubico.nix
@@ -0,0 +1,97 @@
+{ config, pkgs, lib, ... }:
+
+with lib;
+
+let
+  pamCfg = config.security.pam;
+  pamLib = pamCfg.lib;
+  cfg = pamCfg.modules.yubico;
+
+  moduleOptions = global: {
+    enable = mkOption {
+      default = if global then false else cfg.enable;
+      type = types.bool;
+      description = ''
+        Enables Yubico PAM (<literal>yubico-pam</literal>) module.
+        If set, users listed in
+        <filename>~/.yubico/authorized_yubikeys</filename>
+        are able to log in with the associated Yubikey tokens.
+        The file must have only one line:
+        <literal>username:yubikey_token_id1:yubikey_token_id2</literal>
+        More information can be found <link
+        xlink:href="https://developers.yubico.com/yubico-pam/">here</link>.
+      '';
+    };
+    control = mkOption {
+      default = if global then "sufficient" else cfg.control;
+      type = pamLib.controlType;
+      description = ''
+        This option sets pam "control".
+        If you want to have multi factor authentication, use "required".
+        If you want to use Yubikey instead of regular password, use "sufficient".
+        Read
+        <citerefentry>
+        <refentrytitle>pam.conf</refentrytitle>
+        <manvolnum>5</manvolnum>
+        </citerefentry>
+        for better understanding of this option.
+      '';
+    };
+    id = mkOption {
+      default = null;
+      example = if global then 42 else cfg.id;
+      type = with types; nullOr int;
+      description = "client id";
+    };
+    debug = mkOption {
+      default = if global then false else cfg.debug;
+      type = types.bool;
+      description = ''
+        Debug output to stderr.
+      '';
+    };
+    mode = mkOption {
+      default = if global then "client" else cfg.mode;
+      type = types.enum [ "client" "challenge-response" ];
+      description = ''
+        Mode of operation.
+        Use "client" for online validation with a YubiKey validation service such as
+        the YubiCloud.
+        Use "challenge-response" for offline validation using YubiKeys with HMAC-SHA-1
+        Challenge-Response configurations. See the man-page ykpamcfg(1) for further
+        details on how to configure offline Challenge-Response validation.
+        More information can be found <link
+        xlink:href="https://developers.yubico.com/yubico-pam/Authentication_Using_Challenge-Response.html">here</link>.
+      '';
+    };
+  };
+in
+{
+  options = {
+    security.pam = {
+      services = mkOption {
+        type = with types; attrsOf (submodule
+          ({ config, ... }: {
+            options = {
+              modules.yubico = moduleOptions false;
+            };
+
+            config = mkIf config.modules.yubico.enable {
+              auth.yubico = {
+                inherit (config.modules.yubico) control;
+                path = "${pkgs.yubico-pam}/lib/security/pam_yubico.so";
+                args = flatten [
+                  "mode=${toString config.modules.yubico.mode}"
+                  (optional (config.modules.yubico.mode == "client") "id=${toString config.modules.yubico.id}")
+                  (optional config.modules.yubico.debug "debug")
+                ];
+              };
+            };
+          })
+        );
+      };
+
+      modules.yubico = moduleOptions true;
+    };
+  };
+}
diff --git a/nixos/modules/security/pam_mount.nix b/nixos/modules/security/pam_mount.nix
deleted file mode 100644
index 9a0143c155c5..000000000000
--- a/nixos/modules/security/pam_mount.nix
+++ /dev/null
@@ -1,79 +0,0 @@
-{ config, lib, pkgs, ... }:
-
-with lib;
-
-let
-  cfg = config.security.pam.mount;
-
-  anyPamMount = any (attrByPath ["pamMount"] false) (attrValues config.security.pam.services);
-in
-
-{
-  options = {
-
-    security.pam.mount = {
-      enable = mkOption {
-        type = types.bool;
-        default = false;
-        description = ''
-          Enable PAM mount system to mount fileystems on user login.
-        '';
-      };
-
-      extraVolumes = mkOption {
-        type = types.listOf types.str;
-        default = [];
-        description = ''
-          List of volume definitions for pam_mount.
-          For more information, visit <link
-          xlink:href="http://pam-mount.sourceforge.net/pam_mount.conf.5.html" />.
-        '';
-      };
-    };
-
-  };
-
-  config = mkIf (cfg.enable || anyPamMount) {
-
-    environment.systemPackages = [ pkgs.pam_mount ];
-    environment.etc."security/pam_mount.conf.xml" = {
-      source =
-        let
-          extraUserVolumes = filterAttrs (n: u: u.cryptHomeLuks != null || u.pamMount != {}) config.users.users;
-          mkAttr = k: v: ''${k}="${v}"'';
-          userVolumeEntry = user: let
-            attrs = {
-              user = user.name;
-              path = user.cryptHomeLuks;
-              mountpoint = user.home;
-            } // user.pamMount;
-          in
-            "<volume ${concatStringsSep " " (mapAttrsToList mkAttr attrs)} />\n";
-        in
-         pkgs.writeText "pam_mount.conf.xml" ''
-          <?xml version="1.0" encoding="utf-8" ?>
-          <!DOCTYPE pam_mount SYSTEM "pam_mount.conf.xml.dtd">
-          <!-- auto generated from Nixos: modules/config/users-groups.nix -->
-          <pam_mount>
-          <debug enable="0" />
-
-          <!-- if activated, requires ofl from hxtools to be present -->
-          <logout wait="0" hup="no" term="no" kill="no" />
-          <!-- set PATH variable for pam_mount module -->
-          <path>${pkgs.util-linux}/bin</path>
-          <!-- create mount point if not present -->
-          <mkmountpoint enable="1" remove="true" />
-
-          <!-- specify the binaries to be called -->
-          <cryptmount>${pkgs.pam_mount}/bin/mount.crypt %(VOLUME) %(MNTPT)</cryptmount>
-          <cryptumount>${pkgs.pam_mount}/bin/umount.crypt %(MNTPT)</cryptumount>
-          <pmvarrun>${pkgs.pam_mount}/bin/pmvarrun -u %(USER) -o %(OPERATION)</pmvarrun>
-
-          ${concatStrings (map userVolumeEntry (attrValues extraUserVolumes))}
-          ${concatStringsSep "\n" cfg.extraVolumes}
-          </pam_mount>
-          '';
-    };
-
-  };
-}
diff --git a/nixos/modules/security/pam_usb.nix b/nixos/modules/security/pam_usb.nix
deleted file mode 100644
index c695ba075ca9..000000000000
--- a/nixos/modules/security/pam_usb.nix
+++ /dev/null
@@ -1,42 +0,0 @@
-{ config, lib, pkgs, ... }:
-
-with lib;
-
-let
-
-  cfg = config.security.pam.usb;
-
-  anyUsbAuth = any (attrByPath ["usbAuth"] false) (attrValues config.security.pam.services);
-
-in
-
-{
-  options = {
-
-    security.pam.usb = {
-      enable = mkOption {
-        type = types.bool;
-        default = false;
-        description = ''
-          Enable USB login for all login systems that support it.  For
-          more information, visit <link
-          xlink:href="https://github.com/aluzzardi/pam_usb/wiki/Getting-Started#setting-up-devices-and-users" />.
-        '';
-      };
-
-    };
-
-  };
-
-  config = mkIf (cfg.enable || anyUsbAuth) {
-
-    # Make sure pmount and pumount are setuid wrapped.
-    security.wrappers = {
-      pmount.source = "${pkgs.pmount.out}/bin/pmount";
-      pumount.source = "${pkgs.pmount.out}/bin/pumount";
-    };
-
-    environment.systemPackages = [ pkgs.pmount ];
-
-  };
-}
diff --git a/nixos/modules/security/sudo.nix b/nixos/modules/security/sudo.nix
index cc3ff3d11b91..db5ad2624f1b 100644
--- a/nixos/modules/security/sudo.nix
+++ b/nixos/modules/security/sudo.nix
@@ -223,7 +223,7 @@ in
 
     environment.systemPackages = [ sudo ];
 
-    security.pam.services.sudo = { sshAgentAuth = true; };
+    security.pam.services.sudo.modules = { sshAgent.enable = true; };
 
     environment.etc.sudoers =
       { source =
diff --git a/nixos/modules/services/audio/jack.nix b/nixos/modules/services/audio/jack.nix
index bee97dbfc6b3..63f74fce396b 100644
--- a/nixos/modules/services/audio/jack.nix
+++ b/nixos/modules/services/audio/jack.nix
@@ -226,8 +226,8 @@ in {
         isSystemUser = true;
       };
       # http://jackaudio.org/faq/linux_rt_config.html
-      security.pam.loginLimits = [
-        { domain = "@jackaudio"; type = "-"; item = "rtprio"; value = "99"; }
+      security.pam.modules.limits = [
+        { domain = "@jackaudio"; type = "-"; item = "rtprio"; value = 99; }
         { domain = "@jackaudio"; type = "-"; item = "memlock"; value = "unlimited"; }
       ];
       users.groups.jackaudio = {};
diff --git a/nixos/modules/services/desktops/gnome3/gnome-keyring.nix b/nixos/modules/services/desktops/gnome3/gnome-keyring.nix
index 2916a3c82b34..57334d4df9b3 100644
--- a/nixos/modules/services/desktops/gnome3/gnome-keyring.nix
+++ b/nixos/modules/services/desktops/gnome3/gnome-keyring.nix
@@ -41,7 +41,7 @@ with lib;
 
     xdg.portal.extraPortals = [ pkgs.gnome3.gnome-keyring ];
 
-    security.pam.services.login.enableGnomeKeyring = true;
+    security.pam.services.login.modules.gnomeKeyring.enable = true;
 
     security.wrappers.gnome-keyring-daemon = {
       source = "${pkgs.gnome3.gnome-keyring}/bin/gnome-keyring-daemon";
diff --git a/nixos/modules/services/misc/sssd.nix b/nixos/modules/services/misc/sssd.nix
index 386281e2b7cc..19d35443ffe0 100644
--- a/nixos/modules/services/misc/sssd.nix
+++ b/nixos/modules/services/misc/sssd.nix
@@ -38,7 +38,69 @@ in {
           For this to work, the <literal>ssh</literal> SSS service must be enabled in the sssd configuration.
         '';
       };
+
+      enableStrictAccess = mkOption {
+        default = false;
+        type = types.bool;
+        description = "enforce sssd access control";
+      };
     };
+
+    security.pam =
+      let
+        pamModuleCfg = config.security.pam.modules.ldap;
+        moduleOptions = global: {
+          enable = mkOption {
+            type = types.bool;
+            default = if global then true else pamModuleCfg.enable;
+            description = ''
+              Whether to include authentication against SSSD in PAM
+            '';
+          };
+        };
+      in
+      {
+        services = mkOption {
+          type = with types; attrsOf (submodule
+            ({ config, ... }: {
+              options = {
+                modules.sssd = moduleOptions false;
+              };
+
+              config = mkIf (cfg.enable && config.modules.sssd.enable) {
+                account.sssd = {
+                  control = if cfg.enableStrictAccess then { default = "bad"; success = "ok"; user_unknown = "ignore"; } else "sufficient";
+                  path = "${pkgs.sssd}/lib/security/pam_sss.so";
+                  order = 3000;
+                };
+
+                auth.sssd = {
+                  control = "sufficient";
+                  path = "${pkgs.sssd}/lib/security/pam_sss.so";
+                  args = [ "use_first_pass" ];
+                  order = 33000;
+                };
+
+                password.sssd = {
+                  control = "sufficient";
+                  path = "${pkgs.sssd}/lib/security/pam_sss.so";
+                  args = [ "use_authtok" ];
+                  order = 5000;
+                };
+
+                session.sssd = {
+                  control = "optional";
+                  path = "${pkgs.sssd}/lib/security/pam_sss.so";
+                  order = 8000;
+                };
+              };
+            })
+          );
+        };
+
+        modules.sssd = moduleOptions true;
+      };
+
   };
   config = mkMerge [
     (mkIf cfg.enable {
@@ -64,6 +126,8 @@ in {
         };
       };
 
+      environment.systemPackages = [ pkgs.sssd ];
+
       environment.etc."sssd/sssd.conf" = {
         text = cfg.config;
         mode = "0400";
diff --git a/nixos/modules/services/monitoring/netdata.nix b/nixos/modules/services/monitoring/netdata.nix
index db51fdbd2c61..6fae711b2f2b 100644
--- a/nixos/modules/services/monitoring/netdata.nix
+++ b/nixos/modules/services/monitoring/netdata.nix
@@ -219,9 +219,9 @@ in {
       permissions = "u+rx,g+rx,o-rx";
     };
 
-    security.pam.loginLimits = [
-      { domain = "netdata"; type = "soft"; item = "nofile"; value = "10000"; }
-      { domain = "netdata"; type = "hard"; item = "nofile"; value = "30000"; }
+    security.pam.modules.limits = [
+      { domain = "netdata"; type = "soft"; item = "nofile"; value = 10000; }
+      { domain = "netdata"; type = "hard"; item = "nofile"; value = 30000; }
     ];
 
     users.users = optionalAttrs (cfg.user == defaultUser) {
diff --git a/nixos/modules/services/network-filesystems/netatalk.nix b/nixos/modules/services/network-filesystems/netatalk.nix
index ca9d32311f5f..612ba0cf9a36 100644
--- a/nixos/modules/services/network-filesystems/netatalk.nix
+++ b/nixos/modules/services/network-filesystems/netatalk.nix
@@ -142,7 +142,7 @@ in
 
     };
 
-    security.pam.services.netatalk.unixAuth = true;
+    security.pam.services.netatalk.modules.unix.enableAuth = true;
 
   };
 
diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
index 3cc77e4cb938..1e58d4715875 100644
--- a/nixos/modules/services/networking/ssh/sshd.nix
+++ b/nixos/modules/services/networking/ssh/sshd.nix
@@ -467,10 +467,10 @@ in
 
     networking.firewall.allowedTCPPorts = if cfg.openFirewall then cfg.ports else [];
 
-    security.pam.services.sshd =
+    security.pam.services.sshd.modules =
       { startSession = true;
-        showMotd = true;
-        unixAuth = cfg.passwordAuthentication;
+        motd.enable = true;
+        unix.enableAuth = cfg.passwordAuthentication;
       };
 
     # These values are merged with the ones defined externally, see:
diff --git a/nixos/modules/services/networking/xrdp.nix b/nixos/modules/services/networking/xrdp.nix
index b7dd1c5d99dd..7cbc491e36fc 100644
--- a/nixos/modules/services/networking/xrdp.nix
+++ b/nixos/modules/services/networking/xrdp.nix
@@ -165,7 +165,7 @@ in
     };
     users.groups.xrdp = {};
 
-    security.pam.services.xrdp-sesman = { allowNullPassword = true; startSession = true; };
+    security.pam.services.xrdp-sesman.modules = { unix.allowNullPassword = true; startSession = true; };
   };
 
 }
diff --git a/nixos/modules/services/x11/desktop-managers/gnome3.nix b/nixos/modules/services/x11/desktop-managers/gnome3.nix
index 68a65d77d62f..44c6215da642 100644
--- a/nixos/modules/services/x11/desktop-managers/gnome3.nix
+++ b/nixos/modules/services/x11/desktop-managers/gnome3.nix
@@ -249,7 +249,7 @@ in
             } ++ cfg.flashback.customSessions);
 
       security.pam.services.gnome-flashback = {
-        enableGnomeKeyring = true;
+        modules.gnomeKeyring.enable = true;
       };
 
       systemd.packages = with pkgs.gnome3; [
diff --git a/nixos/modules/services/x11/desktop-managers/mate.nix b/nixos/modules/services/x11/desktop-managers/mate.nix
index f236c14fcf3e..f0bc1d51c3a0 100644
--- a/nixos/modules/services/x11/desktop-managers/mate.nix
+++ b/nixos/modules/services/x11/desktop-managers/mate.nix
@@ -103,7 +103,7 @@ in
     services.gvfs.enable = true;
     services.upower.enable = config.powerManagement.enable;
 
-    security.pam.services.mate-screensaver.unixAuth = true;
+    security.pam.services.mate-screensaver.modules.unix.enableAuth = true;
 
     environment.pathsToLink = [ "/share" ];
   };
diff --git a/nixos/modules/services/x11/desktop-managers/plasma5.nix b/nixos/modules/services/x11/desktop-managers/plasma5.nix
index 8cc579af2ca0..6554eda5623a 100644
--- a/nixos/modules/services/x11/desktop-managers/plasma5.nix
+++ b/nixos/modules/services/x11/desktop-managers/plasma5.nix
@@ -357,14 +357,8 @@ in
         theme = mkDefault "breeze";
       };
 
-      security.pam.services.kde = { allowNullPassword = true; };
-
-      # Doing these one by one seems silly, but we currently lack a better
-      # construct for handling common pam configs.
-      security.pam.services.gdm.enableKwallet = true;
-      security.pam.services.kdm.enableKwallet = true;
-      security.pam.services.lightdm.enableKwallet = true;
-      security.pam.services.sddm.enableKwallet = true;
+      security.pam.services.kde = { modules.unix.allowNullPassword = true; };
+      security.pam.modules.kwallet.enable = true;
 
       xdg.portal.enable = true;
       xdg.portal.extraPortals = [ plasma5.xdg-desktop-portal-kde ];
diff --git a/nixos/modules/services/x11/display-managers/sddm.nix b/nixos/modules/services/x11/display-managers/sddm.nix
index a39bb55b38c4..708f442be882 100644
--- a/nixos/modules/services/x11/display-managers/sddm.nix
+++ b/nixos/modules/services/x11/display-managers/sddm.nix
@@ -212,8 +212,8 @@ in
     };
 
     security.pam.services = {
-      sddm = {
-        allowNullPassword = true;
+      sddm.modules = {
+        unix.allowNullPassword = true;
         startSession = true;
       };
 
diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
index c22264b3e92d..71c1ae0d489d 100644
--- a/nixos/modules/system/boot/systemd.nix
+++ b/nixos/modules/system/boot/systemd.nix
@@ -1137,7 +1137,7 @@ in
 
     # Provide the systemd-user PAM service, required to run systemd
     # user instances.
-    security.pam.services.systemd-user =
+    security.pam.services.systemd-user.modules =
       { # Ensure that pam_systemd gets included. This is special-cased
         # in systemd to provide XDG_RUNTIME_DIR.
         startSession = true;
diff --git a/nixos/modules/virtualisation/lxcfs.nix b/nixos/modules/virtualisation/lxcfs.nix
index b2457403463a..b200e549f732 100644
--- a/nixos/modules/virtualisation/lxcfs.nix
+++ b/nixos/modules/virtualisation/lxcfs.nix
@@ -10,19 +10,56 @@ in {
   meta.maintainers = [ maintainers.mic92 ];
 
   ###### interface
-  options.virtualisation.lxc.lxcfs = {
-    enable =
-      mkOption {
-        type = types.bool;
-        default = false;
-        description = ''
-          This enables LXCFS, a FUSE filesystem for LXC.
-          To use lxcfs in include the following configuration in your
-          container configuration:
-          <code>
-            virtualisation.lxc.defaultConfig = "lxc.include = ''${pkgs.lxcfs}/share/lxc/config/common.conf.d/00-lxcfs.conf";
-          </code>
-        '';
+  options = {
+    virtualisation.lxc.lxcfs = {
+      enable = mkOption {
+       type = types.bool;
+       default = false;
+       description = ''
+         This enables LXCFS, a FUSE filesystem for LXC.
+         To use lxcfs in include the following configuration in your
+         container configuration:
+         <code>
+           virtualisation.lxc.defaultConfig = "lxc.include = ''${pkgs.lxcfs}/share/lxc/config/common.conf.d/00-lxcfs.conf";
+         </code>
+       '';
+      };
+    };
+
+    security.pam =
+      let
+        pamModuleCfg = config.security.pam.modules.lxcfs;
+        moduleOptions = global: {
+          enable = mkOption {
+            type = types.bool;
+            default = if global then cfg.enable else pamModuleCfg.enable;
+            description = ''
+              Whether to authenticate against lxcfs using PAM
+            '';
+          };
+        };
+      in
+      {
+        services = mkOption {
+          type = with types; attrsOf (submodule
+            ({ config, ... }: {
+              options = {
+                modules.lxcfs = moduleOptions false;
+              };
+
+              config = mkIf config.modules.lxcfs.enable {
+                session.lxcfs = {
+                  control = "optional";
+                  path = "${pkgs.lxc}/lib/security/pam_cgfs.so";
+                  args = [ "-c" "all" ];
+                  order = 19000;
+                };
+              };
+            })
+          );
+        };
+
+        modules.lxcfs = moduleOptions true;
       };
   };
 
diff --git a/nixos/tests/ecryptfs.nix b/nixos/tests/ecryptfs.nix
index ef7bd13eb92c..5140b545c3bd 100644
--- a/nixos/tests/ecryptfs.nix
+++ b/nixos/tests/ecryptfs.nix
@@ -5,7 +5,7 @@ import ./make-test-python.nix ({ ... }:
   machine = { pkgs, ... }: {
     imports = [ ./common/user-account.nix ];
     boot.kernelModules = [ "ecryptfs" ];
-    security.pam.enableEcryptfs = true;
+    security.pam.modules.ecryptfs.enable = true;
     environment.systemPackages = with pkgs; [ keyutils ];
   };
 
diff --git a/nixos/tests/openssh.nix b/nixos/tests/openssh.nix
index e9692b503272..aeb3e2e8b144 100644
--- a/nixos/tests/openssh.nix
+++ b/nixos/tests/openssh.nix
@@ -15,7 +15,7 @@ in {
 
       {
         services.openssh.enable = true;
-        security.pam.services.sshd.limits =
+        security.pam.services.sshd.modules.limits =
           [ { domain = "*"; item = "memlock"; type = "-"; value = 1024; } ];
         users.users.root.openssh.authorizedKeys.keys = [
           snakeOilPublicKey
@@ -27,7 +27,7 @@ in {
 
       {
         services.openssh = { enable = true; startWhenNeeded = true; };
-        security.pam.services.sshd.limits =
+        security.pam.services.sshd.modules.limits =
           [ { domain = "*"; item = "memlock"; type = "-"; value = 1024; } ];
         users.users.root.openssh.authorizedKeys.keys = [
           snakeOilPublicKey
diff --git a/nixos/tests/pam-oath-login.nix b/nixos/tests/pam-oath-login.nix
index 6d48199eda97..637876a6a72f 100644
--- a/nixos/tests/pam-oath-login.nix
+++ b/nixos/tests/pam-oath-login.nix
@@ -24,7 +24,7 @@ in
   machine =
     { ... }:
     {
-      security.pam.oath = {
+      security.pam.modules.oath = {
         enable = true;
       };
 
diff --git a/nixos/tests/pam-u2f.nix b/nixos/tests/pam-u2f.nix
index f492baa9e139..57d2602826d4 100644
--- a/nixos/tests/pam-u2f.nix
+++ b/nixos/tests/pam-u2f.nix
@@ -6,7 +6,7 @@ import ./make-test-python.nix ({ ... }:
   machine =
     { ... }:
     {
-      security.pam.u2f = {
+      security.pam.modules.u2f = {
         control = "required";
         cue = true;
         debug = true;
