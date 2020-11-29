From: "Marc 'risson' Schmitt" <marc.schmitt@risson.space>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/23] security.pam.services: allow creation of empty services with using mkForce
Date: Sun, 29 Nov 2020 05:05:58 +0000
Message-ID: <105319.patch.87a43ed5c3b0@nixpkgs.nixlore.dev>
In-Reply-To: <105319@nixpkgs.nixlore.dev>
References: <105319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105319/commits/87a43ed5c3b0720ad6a531bbe5cd3c4d182197c5
X-GitHub-Login: rissson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marc 'risson' Schmitt <marc.schmitt@risson.space>
---
 nixos/modules/config/krb5/default.nix         | 34 +++++++-----
 nixos/modules/config/ldap.nix                 | 46 +++++++++-------
 .../security/pam/modules/app-armor.nix        |  2 +-
 .../modules/security/pam/modules/default.nix  | 42 +++++++--------
 .../security/pam/modules/duo-security.nix     | 10 ++--
 .../modules/security/pam/modules/ecryptfs.nix | 20 ++++---
 .../modules/security/pam/modules/fprintd.nix  |  2 +-
 .../security/pam/modules/gnome-keyring.nix    | 34 +++++++-----
 nixos/modules/security/pam/modules/gnupg.nix  | 24 +++++----
 .../pam/modules/google-authenticator.nix      | 12 +++--
 .../security/pam/modules/google-os-login.nix  | 14 ++---
 .../modules/security/pam/modules/kwallet.nix  | 32 ++++++-----
 nixos/modules/security/pam/modules/limits.nix | 18 ++++---
 .../security/pam/modules/make-home-dir.nix    | 20 +++----
 nixos/modules/security/pam/modules/motd.nix   | 12 +++--
 nixos/modules/security/pam/modules/oath.nix   | 20 +++----
 nixos/modules/security/pam/modules/otpw.nix   | 20 ++++---
 nixos/modules/security/pam/modules/p11.nix    |  2 +-
 .../security/pam/modules/pam_mount.nix        | 30 ++++++-----
 .../security/pam/modules/ssh-agent.nix        |  2 +-
 nixos/modules/security/pam/modules/u2f.nix    | 24 +++++----
 nixos/modules/security/pam/modules/unix.nix   | 53 +++++++++++--------
 nixos/modules/security/pam/modules/usb.nix    | 10 ++--
 nixos/modules/security/pam/modules/yubico.nix | 18 ++++---
 nixos/modules/services/misc/sssd.nix          | 44 ++++++++-------
 25 files changed, 312 insertions(+), 233 deletions(-)

diff --git a/nixos/modules/config/krb5/default.nix b/nixos/modules/config/krb5/default.nix
index 78cfc399ee6f..fdc744c57d3f 100644
--- a/nixos/modules/config/krb5/default.nix
+++ b/nixos/modules/config/krb5/default.nix
@@ -312,13 +312,15 @@ in {
               };
 
               config = mkIf (cfg.enable && config.modules.krb5.enable) {
-                account.krb5 = {
-                  control = "sufficient";
-                  path = "${pkgs.pam_krb5}/lib/security/pam_krb5.so";
-                  order = 4000;
+                account = mkDefault {
+                  krb5 = {
+                    control = "sufficient";
+                    path = "${pkgs.pam_krb5}/lib/security/pam_krb5.so";
+                    order = 4000;
+                  };
                 };
 
-                auth = {
+                auth = mkDefault {
                   krb5 = {
                     control = { default = "ignore"; success = 1; service_err = "reset"; };
                     path = "${pkgs.pam_krb5}/lib/security/pam_krb5.so";
@@ -339,17 +341,21 @@ in {
                   };
                 };
 
-                password.krb5 = {
-                  control = "sufficient";
-                  path = "${pkgs.pam_krb5}/lib/security/pam_krb5.so";
-                  args = [ "use_first_pass" ];
-                  order = 6000;
+                password = mkDefault {
+                  krb5 = {
+                    control = "sufficient";
+                    path = "${pkgs.pam_krb5}/lib/security/pam_krb5.so";
+                    args = [ "use_first_pass" ];
+                    order = 6000;
+                  };
                 };
 
-                session.krb5 = {
-                  control = "optional";
-                  path = "${pkgs.pam_krb5}/lib/security/pam_krb5.so";
-                  order = 9000;
+                session = mkDefault {
+                  krb5 = {
+                    control = "optional";
+                    path = "${pkgs.pam_krb5}/lib/security/pam_krb5.so";
+                    order = 9000;
+                  };
                 };
               };
             })
diff --git a/nixos/modules/config/ldap.nix b/nixos/modules/config/ldap.nix
index 9b2e2dc403da..e7c1e93babbe 100644
--- a/nixos/modules/config/ldap.nix
+++ b/nixos/modules/config/ldap.nix
@@ -238,29 +238,37 @@ in
               };
 
               config = mkIf (cfg.enable && config.modules.ldap.enable) {
-                account.ldap = {
-                  control = "sufficient";
-                  path = "${pam_ldap}/lib/security/pam_ldap.so";
-                  order = 2000;
+                account = mkDefault {
+                  ldap = {
+                    control = "sufficient";
+                    path = "${pam_ldap}/lib/security/pam_ldap.so";
+                    order = 2000;
+                  };
                 };
 
-                auth.ldap = {
-                  control = "sufficient";
-                  path = "${pam_ldap}/lib/security/pam_ldap.so";
-                  args = [ "use_first_pass" ];
-                  order = 32000;
+                auth = mkDefault {
+                  ldap = {
+                    control = "sufficient";
+                    path = "${pam_ldap}/lib/security/pam_ldap.so";
+                    args = [ "use_first_pass" ];
+                    order = 32000;
+                  };
                 };
 
-                password.ldap = {
-                  control = "sufficient";
-                  path = "${pam_ldap}/lib/security/pam_ldap.so";
-                  order = 4000;
+                password = mkDefault {
+                  ldap = {
+                    control = "sufficient";
+                    path = "${pam_ldap}/lib/security/pam_ldap.so";
+                    order = 4000;
+                  };
                 };
 
-                session.ldap = {
-                  control = "optional";
-                  path = "${pam_ldap}/lib/security/pam_ldap.so";
-                  order = 7000;
+                session = mkDefault {
+                  ldap = {
+                    control = "optional";
+                    path = "${pam_ldap}/lib/security/pam_ldap.so";
+                    order = 7000;
+                  };
                 };
               };
             })
@@ -276,7 +284,7 @@ in
 
   config = mkIf cfg.enable {
 
-    environment.systemPackages = optional pamAnyEnable pam_ldap;
+    #environment.systemPackages = optional pamAnyEnable pam_ldap;
 
     environment.etc = optionalAttrs (!cfg.daemon.enable) {
       "ldap.conf" = ldapConfig;
@@ -350,6 +358,6 @@ in
 
   imports = [
     (mkRenamedOptionModule [ "users" "ldap" "bind" "password" ] [ "users" "ldap" "bind" "passwordFile" ])
-    (mkRenamedOptionModule [ "users" "ldap" "loginPam" ] [ "security" "pam" "modules" "ldap" "enable" ])
+    #(mkRenamedOptionModule [ "users" "ldap" "loginPam" ] [ "security" "pam" "modules" "ldap" "enable" ])
   ];
 }
diff --git a/nixos/modules/security/pam/modules/app-armor.nix b/nixos/modules/security/pam/modules/app-armor.nix
index 3de217b8a95f..44985746ea34 100644
--- a/nixos/modules/security/pam/modules/app-armor.nix
+++ b/nixos/modules/security/pam/modules/app-armor.nix
@@ -30,7 +30,7 @@ in
             };
 
             config = mkIf (config.modules.appArmor.enable && topCfg.security.apparmor.enable) {
-              session = {
+              session = mkDefault {
                 appArmor = {
                   control = "optional";
                   path = "${pkgs.apparmor-pam}/lib/security/pam_apparmor.so";
diff --git a/nixos/modules/security/pam/modules/default.nix b/nixos/modules/security/pam/modules/default.nix
index 1bbcef22b988..94d7564790df 100644
--- a/nixos/modules/security/pam/modules/default.nix
+++ b/nixos/modules/security/pam/modules/default.nix
@@ -98,7 +98,7 @@ in
             config = {
               modules.setLoginUid = mkDefault config.modules.startSession;
 
-              auth = {
+              auth = mkDefault {
                 deny = {
                   control = "required";
                   path = "pam_deny.so";
@@ -125,7 +125,7 @@ in
                 };
               };
 
-              session = {
+              session = mkDefault {
                 forwardXAuth = mkIf config.modules.forwardXAuth {
                   control = "optional";
                   path = "pam_xauth.so";
@@ -175,26 +175,26 @@ in
   };
 
   imports = [
-    ./app-armor.nix
-    ./duo-security.nix
-    ./ecryptfs.nix
-    ./fprintd.nix
-    ./gnome-keyring.nix
-    ./gnupg.nix
-    ./google-authenticator.nix
-    ./google-os-login.nix
-    ./kwallet.nix
-    ./limits.nix
-    ./make-home-dir.nix
-    ./motd.nix
-    ./oath.nix
-    ./otpw.nix
-    ./p11.nix
-    ./pam_mount.nix
-    ./ssh-agent.nix
+   ./app-armor.nix
+   ./duo-security.nix
+   ./ecryptfs.nix
+   ./fprintd.nix
+   ./gnome-keyring.nix
+   ./gnupg.nix
+   ./google-authenticator.nix
+   ./google-os-login.nix
+   ./kwallet.nix
+   ./limits.nix
+   ./make-home-dir.nix
+   ./motd.nix
+   ./oath.nix
+   ./otpw.nix
+   ./p11.nix
+   ./pam_mount.nix
+   ./ssh-agent.nix
     ./u2f.nix
     ./unix.nix
-    ./usb.nix
-    ./yubico.nix
+   ./usb.nix
+   ./yubico.nix
   ];
 }
diff --git a/nixos/modules/security/pam/modules/duo-security.nix b/nixos/modules/security/pam/modules/duo-security.nix
index 9c3132cd4ac7..0efb022f0879 100644
--- a/nixos/modules/security/pam/modules/duo-security.nix
+++ b/nixos/modules/security/pam/modules/duo-security.nix
@@ -29,10 +29,12 @@ in
             };
 
             config = mkIf config.modules.duoSecurity.enable {
-              auth.duoSecurity = {
-                control = "required";
-                path = "${pkgs.duo-unix}/lib/security/pam_duo.so";
-                order = 28000;
+              auth = mkDefault {
+                duoSecurity = {
+                  control = "required";
+                  path = "${pkgs.duo-unix}/lib/security/pam_duo.so";
+                  order = 28000;
+                };
               };
             };
           })
diff --git a/nixos/modules/security/pam/modules/ecryptfs.nix b/nixos/modules/security/pam/modules/ecryptfs.nix
index 6675d53edaa4..e008e80fe286 100644
--- a/nixos/modules/security/pam/modules/ecryptfs.nix
+++ b/nixos/modules/security/pam/modules/ecryptfs.nix
@@ -35,17 +35,23 @@ in
             };
 
             config = mkIf config.modules.ecryptfs.enable {
-              auth.ecryptfs = commonEntryConfig // {
-                args = [ "unwrap" ];
-                order = 22000;
+              auth = mkDefault {
+                ecryptfs = commonEntryConfig // {
+                  args = [ "unwrap" ];
+                  order = 22000;
+                };
               };
 
-              password.ecryptfs = commonEntryConfig // {
-                order = 2000;
+              password = mkDefault {
+                ecryptfs = commonEntryConfig // {
+                  order = 2000;
+                };
               };
 
-              session.ecryptfs = commonEntryConfig // {
-                order = 5000;
+              session = mkDefault {
+                ecryptfs = commonEntryConfig // {
+                  order = 5000;
+                };
               };
             };
           })
diff --git a/nixos/modules/security/pam/modules/fprintd.nix b/nixos/modules/security/pam/modules/fprintd.nix
index 8315215c77a4..651de6ac5e02 100644
--- a/nixos/modules/security/pam/modules/fprintd.nix
+++ b/nixos/modules/security/pam/modules/fprintd.nix
@@ -30,7 +30,7 @@ in
             };
 
             config = mkIf config.modules.fprintd.enable {
-              auth = {
+              auth = mkDefault {
                 fprintd = {
                   control = "sufficient";
                   path = "${pkgs.fprintd}/lib/security/pam_fprintd.so";
diff --git a/nixos/modules/security/pam/modules/gnome-keyring.nix b/nixos/modules/security/pam/modules/gnome-keyring.nix
index 44fb80683fd6..3bc8cfa0667b 100644
--- a/nixos/modules/security/pam/modules/gnome-keyring.nix
+++ b/nixos/modules/security/pam/modules/gnome-keyring.nix
@@ -31,24 +31,30 @@ in
             };
 
             config = mkIf config.modules.gnomeKeyring.enable {
-              auth.gnomeKeyring = {
-                control = "optional";
-                path = "${pkgs.gnome3.gnome-keyring}/lib/security/pam_gnome_keyring.so";
-                order = 25000;
+              auth = mkDefault {
+                gnomeKeyring = {
+                  control = "optional";
+                  path = "${pkgs.gnome3.gnome-keyring}/lib/security/pam_gnome_keyring.so";
+                  order = 25000;
+                };
               };
 
-              password.gnomeKeyring = {
-                control = "optional";
-                path = "${pkgs.gnome3.gnome-keyring}/lib/security/pam_gnome_keyring.so";
-                args = [ "use_authtok" ];
-                order = 10000;
+              password = mkDefault {
+                gnomeKeyring = {
+                  control = "optional";
+                  path = "${pkgs.gnome3.gnome-keyring}/lib/security/pam_gnome_keyring.so";
+                  args = [ "use_authtok" ];
+                  order = 10000;
+                };
               };
 
-              session.gnomeKeyring = {
-                control = "optional";
-                path = "${pkgs.gnome3.gnome-keyring}/lib/security/pam_gnome_keyring.so";
-                args = [ "auto_start" ];
-                order = 17000;
+              session = mkDefault {
+                gnomeKeyring = {
+                  control = "optional";
+                  path = "${pkgs.gnome3.gnome-keyring}/lib/security/pam_gnome_keyring.so";
+                  args = [ "auto_start" ];
+                  order = 17000;
+                };
               };
             };
           })
diff --git a/nixos/modules/security/pam/modules/gnupg.nix b/nixos/modules/security/pam/modules/gnupg.nix
index a309b1cf8ad8..1a1c81411f1e 100644
--- a/nixos/modules/security/pam/modules/gnupg.nix
+++ b/nixos/modules/security/pam/modules/gnupg.nix
@@ -54,18 +54,22 @@ in
             };
 
             config = mkIf config.modules.gnupg.enable {
-              auth.gnupg = {
-                control = "optional";
-                path = "${pkgs.pam_gnupg}/lib/security/pam_gnupg.so";
-                args = optional config.modules.gnupg.storeOnly "store-only";
-                order = 26000;
+              auth = mkDefault {
+                gnupg = {
+                  control = "optional";
+                  path = "${pkgs.pam_gnupg}/lib/security/pam_gnupg.so";
+                  args = optional config.modules.gnupg.storeOnly "store-only";
+                  order = 26000;
+                };
               };
 
-              session.gnupg = {
-                control = "optional";
-                path = "${pkgs.pam_gnupg}/lib/security/pam_gnupg.so";
-                args = optional config.modules.gnupg.noAutostart "no-autostart";
-                order = 18000;
+              session = mkDefault {
+                gnupg = {
+                  control = "optional";
+                  path = "${pkgs.pam_gnupg}/lib/security/pam_gnupg.so";
+                  args = optional config.modules.gnupg.noAutostart "no-autostart";
+                  order = 18000;
+                };
               };
             };
           })
diff --git a/nixos/modules/security/pam/modules/google-authenticator.nix b/nixos/modules/security/pam/modules/google-authenticator.nix
index 22537431a5c4..9585260c8300 100644
--- a/nixos/modules/security/pam/modules/google-authenticator.nix
+++ b/nixos/modules/security/pam/modules/google-authenticator.nix
@@ -29,11 +29,13 @@ in
             };
 
             config = mkIf config.modules.googleAuthenticator.enable {
-              auth.googleAuthenticator = {
-                control = "required";
-                path = "${pkgs.googleAuthenticator}/lib/security/pam_google_authenticator.so";
-                args = [ "no_increment_hotp" ];
-                order = 27000;
+              auth = mkDefault {
+                googleAuthenticator = {
+                  control = "required";
+                  path = "${pkgs.googleAuthenticator}/lib/security/pam_google_authenticator.so";
+                  args = [ "no_increment_hotp" ];
+                  order = 27000;
+                };
               };
             };
           })
diff --git a/nixos/modules/security/pam/modules/google-os-login.nix b/nixos/modules/security/pam/modules/google-os-login.nix
index 8197d5689a2a..826ea6c7678b 100644
--- a/nixos/modules/security/pam/modules/google-os-login.nix
+++ b/nixos/modules/security/pam/modules/google-os-login.nix
@@ -45,7 +45,7 @@ in
             };
 
             config = {
-              account = mkIf config.modules.googleOsLogin.enableAccountVerification {
+              account = mkIf config.modules.googleOsLogin.enableAccountVerification (mkDefault {
                 googleOsLoginDie = {
                   control = { success = "ok"; ignore = "ignore"; default = "die"; };
                   path = "${pkgs.google-compute-engine-oslogin}/lib/pam_oslogin_login.so";
@@ -56,12 +56,14 @@ in
                   path = "${pkgs.google-compute-engine-oslogin}/lib/pam_oslogin_admin.so";
                   order = 10500;
                 };
-              };
+              });
 
-              auth.googleOsLogin = mkIf config.modules.googleOsLogin.enableAuthentication {
-                control = { success = "done";  perm_denied = "bad";  default = "ignore"; };
-                path = "${pkgs.google-compute-engine-oslogin}/lib/pam_oslogin_login.so";
-                order = 10000;
+              auth = mkDefault {
+                googleOsLogin = mkIf config.modules.googleOsLogin.enableAuthentication {
+                  control = { success = "done";  perm_denied = "bad";  default = "ignore"; };
+                  path = "${pkgs.google-compute-engine-oslogin}/lib/pam_oslogin_login.so";
+                  order = 10000;
+                };
               };
             };
           })
diff --git a/nixos/modules/security/pam/modules/kwallet.nix b/nixos/modules/security/pam/modules/kwallet.nix
index 776dc4c9e92b..6bdeeca4faaa 100644
--- a/nixos/modules/security/pam/modules/kwallet.nix
+++ b/nixos/modules/security/pam/modules/kwallet.nix
@@ -31,22 +31,26 @@ in
             };
 
             config = mkIf config.modules.kwallet.enable {
-              auth.kwallet = {
-                control = "optional";
-                path = "${pkgs.plasma5.kwallet-pam}/lib/security/pam_kwallet5.so";
-                args = [
-                  "kwalletd=${pkgs.kdeFrameworks.kwallet.bin}/bin/kwalletd5"
-                ];
-                order = 24000;
+              auth = mkDefault {
+                kwallet = {
+                  control = "optional";
+                  path = "${pkgs.plasma5.kwallet-pam}/lib/security/pam_kwallet5.so";
+                  args = [
+                    "kwalletd=${pkgs.kdeFrameworks.kwallet.bin}/bin/kwalletd5"
+                  ];
+                  order = 24000;
+                };
               };
 
-              session.kwallet = {
-                control = "optional";
-                path = "${pkgs.plasma5.kwallet-pam}/lib/security/pam_kwallet5.so";
-                args = [
-                  "kwalletd=${pkgs.kdeFrameworks.kwallet.bin}/bin/kwalletd5"
-                ];
-                order = 16000;
+              session = mkDefault {
+                kwallet = {
+                  control = "optional";
+                  path = "${pkgs.plasma5.kwallet-pam}/lib/security/pam_kwallet5.so";
+                  args = [
+                    "kwalletd=${pkgs.kdeFrameworks.kwallet.bin}/bin/kwalletd5"
+                  ];
+                  order = 16000;
+                };
               };
             };
           })
diff --git a/nixos/modules/security/pam/modules/limits.nix b/nixos/modules/security/pam/modules/limits.nix
index f4c046102561..2208db002e9a 100644
--- a/nixos/modules/security/pam/modules/limits.nix
+++ b/nixos/modules/security/pam/modules/limits.nix
@@ -61,7 +61,7 @@ let
 
   moduleOption = mkOption {
     type = with types; attrsOf (submodule limitSubmodule);
-    default = [];
+    default = {};
     description = ''
       Define resource limits that should apply to users or groups.
       Each item in the list should be an attribute set with a
@@ -94,13 +94,15 @@ in
             config = {
               modules.limits = mkDefault cfg;
 
-              session.limits = mkIf (config.modules.limits != []) {
-                control = "required";
-                path = "${pkgs.pam}/lib/security/pam_limits.so";
-                args = [
-                  "conf=${makeLimitsConf config.modules.limits}"
-                ];
-                order = 13000;
+              session = mkDefault {
+                limits = mkIf (config.modules.limits != []) {
+                  control = "required";
+                  path = "${pkgs.pam}/lib/security/pam_limits.so";
+                  args = [
+                    "conf=${makeLimitsConf config.modules.limits}"
+                  ];
+                  order = 13000;
+                };
               };
             };
           })
diff --git a/nixos/modules/security/pam/modules/make-home-dir.nix b/nixos/modules/security/pam/modules/make-home-dir.nix
index ac5131c2e70b..bb1e7883d4aa 100644
--- a/nixos/modules/security/pam/modules/make-home-dir.nix
+++ b/nixos/modules/security/pam/modules/make-home-dir.nix
@@ -39,15 +39,17 @@ in
             };
 
             config = mkIf config.modules.makeHomeDir.enable {
-              session.makeHomeDir = {
-                control = "required";
-                path = "${pkgs.pam}/lib/security/pam_mkhomedir.so";
-                args = [
-                  "silent"
-                  "skel=${config.modules.makeHomeDir.skelDirectory}"
-                  "umask=0022"
-                ];
-                order = 3000;
+              session = mkDefault {
+                makeHomeDir = {
+                  control = "required";
+                  path = "${pkgs.pam}/lib/security/pam_mkhomedir.so";
+                  args = [
+                    "silent"
+                    "skel=${config.modules.makeHomeDir.skelDirectory}"
+                    "umask=0022"
+                  ];
+                  order = 3000;
+                };
               };
             };
           })
diff --git a/nixos/modules/security/pam/modules/motd.nix b/nixos/modules/security/pam/modules/motd.nix
index 63de0831a705..60d75e0d1575 100644
--- a/nixos/modules/security/pam/modules/motd.nix
+++ b/nixos/modules/security/pam/modules/motd.nix
@@ -32,11 +32,13 @@ in
             };
 
             config = mkIf (config.modules.motd.enable && topCfg.users.motd != null) {
-              session.motd = {
-                control = "optional";
-                path = "${pkgs.pam}/lib/security/pam_motd.so";
-                args = [ "motd=${config.motdFile}" ];
-                order = 14000;
+              session = mkDefault {
+                motd = {
+                  control = "optional";
+                  path = "${pkgs.pam}/lib/security/pam_motd.so";
+                  args = [ "motd=${config.motdFile}" ];
+                  order = 14000;
+                };
               };
             };
           })
diff --git a/nixos/modules/security/pam/modules/oath.nix b/nixos/modules/security/pam/modules/oath.nix
index d43c270626d9..36d057a1db19 100644
--- a/nixos/modules/security/pam/modules/oath.nix
+++ b/nixos/modules/security/pam/modules/oath.nix
@@ -58,15 +58,17 @@ in
             };
 
             config = mkIf config.modules.oath.enable {
-              auth.oath = {
-                control = "requisite";
-                path = "${pkgs.oathToolkit}/lib/security/pam_oath.so";
-                args = [
-                  "window=${toString config.modules.oath.window}"
-                  "usersfile=${toString config.modules.oath.usersFile}"
-                  "digits=${toString config.modules.oath.digits}"
-                ];
-                order = 19000;
+              auth = mkDefault {
+                oath = {
+                  control = "requisite";
+                  path = "${pkgs.oathToolkit}/lib/security/pam_oath.so";
+                  args = [
+                    "window=${toString config.modules.oath.window}"
+                    "usersfile=${toString config.modules.oath.usersFile}"
+                    "digits=${toString config.modules.oath.digits}"
+                  ];
+                  order = 19000;
+                };
               };
             };
           })
diff --git a/nixos/modules/security/pam/modules/otpw.nix b/nixos/modules/security/pam/modules/otpw.nix
index ac7f8986291c..4a11b7c9d100 100644
--- a/nixos/modules/security/pam/modules/otpw.nix
+++ b/nixos/modules/security/pam/modules/otpw.nix
@@ -31,16 +31,20 @@ in
             };
 
             config = mkIf config.modules.otpw.enable {
-              auth.otpw = {
-                control = "sufficient";
-                path = "${pkgs.otpw}/lib/security/pam_otpw.so";
-                order = 31000;
+              auth = mkDefault {
+                otpw = {
+                  control = "sufficient";
+                  path = "${pkgs.otpw}/lib/security/pam_otpw.so";
+                  order = 31000;
+                };
               };
 
-              session.otpw = {
-                control = "optional";
-                path = "${pkgs.otpw}/lib/security/pam_otpw.so";
-                order = 10000;
+              session = mkDefault {
+                otpw = {
+                  control = "optional";
+                  path = "${pkgs.otpw}/lib/security/pam_otpw.so";
+                  order = 10000;
+                };
               };
             };
           })
diff --git a/nixos/modules/security/pam/modules/p11.nix b/nixos/modules/security/pam/modules/p11.nix
index f9933926aa3e..aa3599f08bd9 100644
--- a/nixos/modules/security/pam/modules/p11.nix
+++ b/nixos/modules/security/pam/modules/p11.nix
@@ -53,7 +53,7 @@ in
             };
 
             config = mkIf config.modules.p11.enable {
-              auth = {
+              auth = mkDefault {
                 p11 = {
                   inherit (configmodules.p11) control;
                   path = "${pkgs.pam_p11}/lib/security/pam_p11.so";
diff --git a/nixos/modules/security/pam/modules/pam_mount.nix b/nixos/modules/security/pam/modules/pam_mount.nix
index a11cc78af4db..dacec3a4074c 100644
--- a/nixos/modules/security/pam/modules/pam_mount.nix
+++ b/nixos/modules/security/pam/modules/pam_mount.nix
@@ -40,22 +40,28 @@ in
             };
 
             config = mkIf config.modules.pam_mount.enable {
-              auth.pam_mount = {
-                control = "optional";
-                path = "${pkgs.pam_mount}/lib/security/pam_mount.so";
-                order = 23000;
+              auth = mkDefault {
+                pam_mount = {
+                  control = "optional";
+                  path = "${pkgs.pam_mount}/lib/security/pam_mount.so";
+                  order = 23000;
+                };
               };
 
-              password.pam_mount = {
-                control = "optional";
-                path = "${pkgs.pam_mount}/lib/security/pam_mount.so";
-                order = 3000;
+              password = mkDefault {
+                pam_mount = {
+                  control = "optional";
+                  path = "${pkgs.pam_mount}/lib/security/pam_mount.so";
+                  order = 3000;
+                };
               };
 
-              session.pam_mount = {
-                control = "optional";
-                path = "${pkgs.pam_mount}/lib/security/pam_mount.so";
-                order = 6000;
+              session = mkDefault {
+                pam_mount = {
+                  control = "optional";
+                  path = "${pkgs.pam_mount}/lib/security/pam_mount.so";
+                  order = 6000;
+                };
               };
             };
           })
diff --git a/nixos/modules/security/pam/modules/ssh-agent.nix b/nixos/modules/security/pam/modules/ssh-agent.nix
index 7443b40f96cf..b865ae548399 100644
--- a/nixos/modules/security/pam/modules/ssh-agent.nix
+++ b/nixos/modules/security/pam/modules/ssh-agent.nix
@@ -31,7 +31,7 @@ in
             };
 
             config = mkIf config.modules.sshAgent.enable {
-              auth = {
+              auth = mkDefault {
                 sshAgent = {
                   control = "sufficient";
                   path = "${pkgs.pam_ssh_agent_auth}/libexec/pam_ssh_agent_auth.so";
diff --git a/nixos/modules/security/pam/modules/u2f.nix b/nixos/modules/security/pam/modules/u2f.nix
index e217e466bdfc..c100efed99dd 100644
--- a/nixos/modules/security/pam/modules/u2f.nix
+++ b/nixos/modules/security/pam/modules/u2f.nix
@@ -118,17 +118,19 @@ in
             };
 
             config = mkIf config.modules.u2f.enable {
-              auth.u2f = {
-                inherit (config.modules.u2f) control;
-                path = "${pkgs.pam_u2f}/lib/security/pam_u2f.so";
-                args = flatten [
-                  (optional config.modules.u2f.debug "debug")
-                  (optional (config.modules.u2f.authFile != null) "authFile=${config.modules.u2f.authFile}")
-                  (optional config.modules.u2f.interactive "interactive")
-                  (optional config.modules.u2f.cue "cue")
-                  (optional (config.modules.u2f.appId != null) "appid=${config.modules.u2f.appId}")
-                ];
-                order = 17000;
+              auth = mkDefault {
+                u2f = {
+                  inherit (config.modules.u2f) control;
+                  path = "${pkgs.pam_u2f}/lib/security/pam_u2f.so";
+                  args = flatten [
+                    (optional config.modules.u2f.debug "debug")
+                    (optional (config.modules.u2f.authFile != null) "authFile=${config.modules.u2f.authFile}")
+                    (optional config.modules.u2f.interactive "interactive")
+                    (optional config.modules.u2f.cue "cue")
+                    (optional (config.modules.u2f.appId != null) "appid=${config.modules.u2f.appId}")
+                  ];
+                  order = 17000;
+                };
               };
             };
           })
diff --git a/nixos/modules/security/pam/modules/unix.nix b/nixos/modules/security/pam/modules/unix.nix
index a54f2a476f54..0bfa6be4244b 100644
--- a/nixos/modules/security/pam/modules/unix.nix
+++ b/nixos/modules/security/pam/modules/unix.nix
@@ -55,13 +55,14 @@ let
   # prompts the user for password so we run it once with 'required' at an
   # earlier point and it will run again with 'sufficient' further down.
   # We use try_first_pass the second time to avoid prompting password twice
-  needRequired = moduleCfg: moduleCfg.ecryptfs.enable
+  /*needRequired = moduleCfg: moduleCfg.ecryptfs.enable
                          || moduleCfg.mount.enable
                          || moduleCfg.kwallet.enable
                          || moduleCfg.gnomeKeyring.enable
                          || moduleCfg.googleAuthenticator.enable
                          || moduleCfg.gnupg.enable
-                         || moduleCfg.duoSecurity.enable;
+                         || moduleCfg.duoSecurity.enable;*/
+  needRequired = _: false;
 in
 {
   options = {
@@ -74,14 +75,16 @@ in
             };
 
             config = {
-              account.unix = {
-                control = "required";
-                path = "pam_unix.so";
-                args = optional config.modules.unix.debug "debug";
-                order = 1000;
+              account = mkDefault {
+                unix = {
+                  control = "required";
+                  path = "pam_unix.so";
+                  args = optional config.modules.unix.debug "debug";
+                  order = 1000;
+                };
               };
 
-              auth = mkIf config.modules.unix.enableAuth {
+              auth = mkIf config.modules.unix.enableAuth (mkDefault {
                 unixRequired = mkIf (needRequired config.modules) {
                   control = "required";
                   path = "pam_unix.so";
@@ -105,24 +108,28 @@ in
                   ];
                   order = 30000;
                 };
-              };
+              });
 
-              password.unix = {
-                control = "sufficient";
-                path = "pam_unix.so";
-                args = flatten [
-                  "nullok"
-                  "sha512"
-                  (optional config.modules.unix.debug "debug")
-                ];
-                order = 1000;
+              password = mkDefault {
+                unix = {
+                  control = "sufficient";
+                  path = "pam_unix.so";
+                  args = flatten [
+                    "nullok"
+                    "sha512"
+                    (optional config.modules.unix.debug "debug")
+                  ];
+                  order = 1000;
+                };
               };
 
-              session.unix = {
-                control = "required";
-                path = "pam_unix.so";
-                order = 1000;
-                args = optional config.modules.unix.debug "debug";
+              session = mkDefault {
+                unix = {
+                  control = "required";
+                  path = "pam_unix.so";
+                  args = optional config.modules.unix.debug "debug";
+                  order = 1000;
+                };
               };
             };
           })
diff --git a/nixos/modules/security/pam/modules/usb.nix b/nixos/modules/security/pam/modules/usb.nix
index e322b9655148..764243036aac 100644
--- a/nixos/modules/security/pam/modules/usb.nix
+++ b/nixos/modules/security/pam/modules/usb.nix
@@ -31,10 +31,12 @@ in
             };
 
             config = mkIf config.modules.usb.enable {
-              auth.usb = {
-                control = "sufficient";
-                path = "${pkgs.pam_usb}/lib/security/pam_usb.so";
-                order = 18000;
+              auth = mkDefault {
+                usb = {
+                  control = "sufficient";
+                  path = "${pkgs.pam_usb}/lib/security/pam_usb.so";
+                  order = 18000;
+                };
               };
             };
           })
diff --git a/nixos/modules/security/pam/modules/yubico.nix b/nixos/modules/security/pam/modules/yubico.nix
index c0e963636351..69147403af67 100644
--- a/nixos/modules/security/pam/modules/yubico.nix
+++ b/nixos/modules/security/pam/modules/yubico.nix
@@ -77,14 +77,16 @@ in
             };
 
             config = mkIf config.modules.yubico.enable {
-              auth.yubico = {
-                inherit (config.modules.yubico) control;
-                path = "${pkgs.yubico-pam}/lib/security/pam_yubico.so";
-                args = flatten [
-                  "mode=${toString config.modules.yubico.mode}"
-                  (optional (config.modules.yubico.mode == "client") "id=${toString config.modules.yubico.id}")
-                  (optional config.modules.yubico.debug "debug")
-                ];
+              auth = mkDefault {
+                yubico = {
+                  inherit (config.modules.yubico) control;
+                  path = "${pkgs.yubico-pam}/lib/security/pam_yubico.so";
+                  args = flatten [
+                    "mode=${toString config.modules.yubico.mode}"
+                    (optional (config.modules.yubico.mode == "client") "id=${toString config.modules.yubico.id}")
+                    (optional config.modules.yubico.debug "debug")
+                  ];
+                };
               };
             };
           })
diff --git a/nixos/modules/services/misc/sssd.nix b/nixos/modules/services/misc/sssd.nix
index 19d35443ffe0..951e066f08e0 100644
--- a/nixos/modules/services/misc/sssd.nix
+++ b/nixos/modules/services/misc/sssd.nix
@@ -68,30 +68,38 @@ in {
               };
 
               config = mkIf (cfg.enable && config.modules.sssd.enable) {
-                account.sssd = {
-                  control = if cfg.enableStrictAccess then { default = "bad"; success = "ok"; user_unknown = "ignore"; } else "sufficient";
-                  path = "${pkgs.sssd}/lib/security/pam_sss.so";
-                  order = 3000;
+                account = mkDefault {
+                  sssd = {
+                    control = if cfg.enableStrictAccess then { default = "bad"; success = "ok"; user_unknown = "ignore"; } else "sufficient";
+                    path = "${pkgs.sssd}/lib/security/pam_sss.so";
+                    order = 3000;
+                  };
                 };
 
-                auth.sssd = {
-                  control = "sufficient";
-                  path = "${pkgs.sssd}/lib/security/pam_sss.so";
-                  args = [ "use_first_pass" ];
-                  order = 33000;
+                auth = mkDefault {
+                  sssd = {
+                    control = "sufficient";
+                    path = "${pkgs.sssd}/lib/security/pam_sss.so";
+                    args = [ "use_first_pass" ];
+                    order = 33000;
+                  };
                 };
 
-                password.sssd = {
-                  control = "sufficient";
-                  path = "${pkgs.sssd}/lib/security/pam_sss.so";
-                  args = [ "use_authtok" ];
-                  order = 5000;
+                password = mkDefault {
+                  sssd = {
+                    control = "sufficient";
+                    path = "${pkgs.sssd}/lib/security/pam_sss.so";
+                    args = [ "use_authtok" ];
+                    order = 5000;
+                  };
                 };
 
-                session.sssd = {
-                  control = "optional";
-                  path = "${pkgs.sssd}/lib/security/pam_sss.so";
-                  order = 8000;
+                session = mkDefault {
+                  sssd = {
+                    control = "optional";
+                    path = "${pkgs.sssd}/lib/security/pam_sss.so";
+                    order = 8000;
+                  };
                 };
               };
             })
