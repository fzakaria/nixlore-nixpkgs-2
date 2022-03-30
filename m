From: "Malte Tammena" <malte.tammena@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/pam: Deprecate global pam service options
Date: Wed, 30 Mar 2022 15:06:36 +0000
Message-ID: <166429.patch.25e6d51c46c6@nixpkgs.nixlore.dev>
In-Reply-To: <166429@nixpkgs.nixlore.dev>
References: <166429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166429/commits/25e6d51c46c69e1425bb2090ceb4fb269299ea60
X-GitHub-Login: MalteT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Global PAM options set the default value for all PAM services which has security implications.
---
 nixos/modules/security/oath.nix    |  4 ++
 nixos/modules/security/pam.nix     | 64 +++++++++++++++++++++++++++---
 nixos/modules/security/pam_usb.nix | 10 +++++
 3 files changed, 72 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/security/oath.nix b/nixos/modules/security/oath.nix
index 93bdc851117a..a50fe9b11fa5 100644
--- a/nixos/modules/security/oath.nix
+++ b/nixos/modules/security/oath.nix
@@ -12,6 +12,10 @@ with lib;
         type = types.bool;
         default = false;
         description = ''
+          DEPRECATED, please use <literal>security.pam.services.*.oathAuth</literal>
+          instead, as this option is very coarse-grained.
+          I.e. <literal>security.pam.services.login.oathAuth = true</literal>
+
           Enable the OATH (one-time password) PAM module.
         '';
       };
diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
index c0ef8b5f30bd..39a8af4aac07 100644
--- a/nixos/modules/security/pam.nix
+++ b/nixos/modules/security/pam.nix
@@ -783,13 +783,27 @@ in
         '';
     };
 
-    security.pam.enableOTPW = mkEnableOption "the OTPW (one-time password) PAM module";
+    security.pam.enableOTPW = mkOption {
+      type = types.bool;
+      default = false;
+      description = ''
+        DEPRECATED, please use <literal>security.pam.services.*.otpwAuth</literal>
+        instead, as this option is very coarse-grained.
+        I.e. <literal>security.pam.services.login.otpwAuth = true</literal>
+
+        Whether to enable the OTPW (one-time password) PAM module.
+      '';
+    };
 
     security.pam.p11 = {
       enable = mkOption {
         default = false;
         type = types.bool;
         description = ''
+          DEPRECATED, please use <literal>security.pam.services.*.p11Auth</literal>
+          instead, as this option is very coarse-grained.
+          I.e. <literal>security.pam.services.login.p11Auth = true</literal>
+
           Enables P11 PAM (<literal>pam_p11</literal>) module.
 
           If set, users can log in with SSH keys and PKCS#11 tokens.
@@ -823,6 +837,10 @@ in
         default = false;
         type = types.bool;
         description = ''
+          DEPRECATED, please use <literal>security.pam.services.*.u2fAuth</literal>
+          instead, as this option is very coarse-grained.
+          I.e. <literal>security.pam.services.login.u2fAuth = true</literal>
+
           Enables U2F PAM (<literal>pam-u2f</literal>) module.
 
           If set, users listed in
@@ -931,6 +949,10 @@ in
         default = false;
         type = types.bool;
         description = ''
+          DEPRECATED, please use <literal>security.pam.services.*.yubicoAuth</literal>
+          instead, as this option is very coarse-grained.
+          I.e. <literal>security.pam.services.login.yubicoAuth = true</literal>
+
           Enables Yubico PAM (<literal>yubico-pam</literal>) module.
 
           If set, users listed in
@@ -1017,16 +1039,46 @@ in
 
   config = {
 
-    environment.systemPackages =
+    warnings = flatten [
+      (optional config.security.pam.p11.enable ''
+        DEPRECATED, please use `security.pam.services.<name>.p11Auth`
+        instead, as this option is very coarse-grained.
+        I.e. `security.pam.services.login.p11Auth = true`
+      '')
+      (optional config.security.pam.u2f.enable ''
+        DEPRECATED, please use `security.pam.services.<name>.u2fAuth`
+        instead, as this option is very coarse-grained.
+        I.e. `security.pam.services.login.u2fAuth = true`
+      '')
+      (optional config.security.pam.yubico.enable ''
+        DEPRECATED, please use `security.pam.services.<name>.yubicoAuth`
+        instead, as this option is very coarse-grained.
+        I.e. `security.pam.services.login.yubicoAuth = true`
+      '')
+      (optional config.security.pam.enableOTPW ''
+        DEPRECATED, please use `security.pam.services.<name>.otpwAuth`
+        instead, as this option is very coarse-grained.
+        I.e. `security.pam.services.login.otpwAuth = true`
+      '')
+      (optional config.security.pam.oath.enable ''
+        DEPRECATED, please use `security.pam.services.<name>.oathAuth`
+        instead, as this option is very coarse-grained.
+        I.e. `security.pam.services.login.oathAuth = true`
+      '')
+    ];
+
+    environment.systemPackages = let
+      anyAuth = attr: any (attrByPath [attr] false) (attrValues config.security.pam.services);
+    in
       # Include the PAM modules in the system path mostly for the manpages.
       [ pkgs.pam ]
       ++ optional config.users.ldap.enable pam_ldap
       ++ optional config.services.sssd.enable pkgs.sssd
       ++ optionals config.krb5.enable [pam_krb5 pam_ccreds]
-      ++ optionals config.security.pam.enableOTPW [ pkgs.otpw ]
-      ++ optionals config.security.pam.oath.enable [ pkgs.oathToolkit ]
-      ++ optionals config.security.pam.p11.enable [ pkgs.pam_p11 ]
-      ++ optionals config.security.pam.u2f.enable [ pkgs.pam_u2f ];
+      ++ optionals (config.security.pam.enableOTPW || anyAuth "otpwAuth") [ pkgs.otpw ]
+      ++ optionals (config.security.pam.oath.enable || anyAuth "oathAuth") [ pkgs.oathToolkit ]
+      ++ optionals (config.security.pam.p11.enable || anyAuth "p11Auth") [ pkgs.pam_p11 ]
+      ++ optionals (config.security.pam.u2f.enable || anyAuth "u2fAuth") [ pkgs.pam_u2f ];
 
     boot.supportedFilesystems = optionals config.security.pam.enableEcryptfs [ "ecryptfs" ];
 
diff --git a/nixos/modules/security/pam_usb.nix b/nixos/modules/security/pam_usb.nix
index 51d81e823f86..2c74e6985d73 100644
--- a/nixos/modules/security/pam_usb.nix
+++ b/nixos/modules/security/pam_usb.nix
@@ -18,6 +18,10 @@ in
         type = types.bool;
         default = false;
         description = ''
+          DEPRECATED, please use <literal>security.pam.services.*.usbAuth</literal>
+          instead, as this option is very coarse-grained.
+          I.e. <literal>security.pam.services.login.usbAuth = true</literal>
+
           Enable USB login for all login systems that support it.  For
           more information, visit <link
           xlink:href="https://github.com/aluzzardi/pam_usb/wiki/Getting-Started#setting-up-devices-and-users" />.
@@ -30,6 +34,12 @@ in
 
   config = mkIf (cfg.enable || anyUsbAuth) {
 
+    warnings =  optional config.security.pam.usb.enable ''
+      DEPRECATED, please use `security.pam.services.<name>.usbAuth`
+      instead, as this option is very coarse-grained.
+      I.e. `security.pam.services.login.usbAuth = true`
+    '';
+
     # Make sure pmount and pumount are setuid wrapped.
     security.wrappers = {
       pmount =
