From: "NeoTheFox" <soniczerops@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/security/pam: support fscrypt
Date: Sat, 24 Oct 2020 22:16:45 +0000
Message-ID: <101604.patch.e8a13c0a2c3b@nixpkgs.nixlore.dev>
In-Reply-To: <101604@nixpkgs.nixlore.dev>
References: <101604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101604/commits/e8a13c0a2c3bd457072702ec5f20668c363abb10
X-GitHub-Login: NeoTheFox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR enables fscrypt pam module from fscrypt package. It allows the end users to use their passphrase to unlock encrypted directories on supported filesystems while logging in.
---
 nixos/modules/security/pam.nix | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
index a517f9e51ce1..a62c813ceedb 100644
--- a/nixos/modules/security/pam.nix
+++ b/nixos/modules/security/pam.nix
@@ -207,6 +207,14 @@ let
         '';
       };
 
+      enableFscrypt = mkOption {
+        default = config.security.pam.enableFscrypt;
+        type = types.bool;
+          description = ''
+          Unlocks fscrypt-encrypted filesystems on login via PAM
+          '';
+      };
+
       pamMount = mkOption {
         default = config.security.pam.mount.enable;
         type = types.bool;
@@ -429,6 +437,8 @@ let
                 "auth optional ${pkgs.ecryptfs}/lib/security/pam_ecryptfs.so unwrap"}
               ${optionalString cfg.pamMount
                 "auth optional ${pkgs.pam_mount}/lib/security/pam_mount.so"}
+              ${optionalString cfg.enableFscrypt
+                "auth optional ${pkgs.fscrypt-experimental}/lib/security/pam_fscrypt.so"}
               ${optionalString cfg.enableKwallet
                 ("auth optional ${pkgs.plasma5.kwallet-pam}/lib/security/pam_kwallet5.so" +
                  " kwalletd=${pkgs.kdeFrameworks.kwallet.bin}/bin/kwalletd5")}
@@ -462,6 +472,8 @@ let
           password sufficient pam_unix.so nullok sha512
           ${optionalString config.security.pam.enableEcryptfs
               "password optional ${pkgs.ecryptfs}/lib/security/pam_ecryptfs.so"}
+          ${optionalString cfg.enableFscrypt
+              "auth optional ${pkgs.fscrypt-experimental}/lib/security/pam_fscrypt.so"}
           ${optionalString cfg.pamMount
               "password optional ${pkgs.pam_mount}/lib/security/pam_mount.so"}
           ${optionalString use_ldap
@@ -622,6 +634,8 @@ in
 
     security.pam.enableOTPW = mkEnableOption "the OTPW (one-time password) PAM module";
 
+    security.pam.enableFscrypt = mkEnableOption "fscrypt filesystem encryption PAM module";
+
     security.pam.p11 = {
       enable = mkOption {
         default = false;
@@ -851,6 +865,7 @@ in
       ++ optional config.services.sssd.enable pkgs.sssd
       ++ optionals config.krb5.enable [pam_krb5 pam_ccreds]
       ++ optionals config.security.pam.enableOTPW [ pkgs.otpw ]
+      ++ optionals config.security.pam.enableFscrypt [pkgs.fscrypt-experimental]
       ++ optionals config.security.pam.oath.enable [ pkgs.oathToolkit ]
       ++ optionals config.security.pam.p11.enable [ pkgs.pam_p11 ]
       ++ optionals config.security.pam.u2f.enable [ pkgs.pam_u2f ];
@@ -886,6 +901,7 @@ in
         vlock = {};
         xlock = {};
         xscreensaver = {};
+        fscrypt = {};
 
         runuser = { rootOK = true; unixAuth = false; setEnvironment = false; };
 
