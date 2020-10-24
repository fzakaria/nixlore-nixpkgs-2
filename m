From: "Kamen Tomov" <7019247-kam_n@users.noreply.gitlab.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Fscrypt configuration as per the tool requirements
Date: Sat, 24 Oct 2020 22:16:46 +0000
Message-ID: <101604.patch.36a3b9d6b131@nixpkgs.nixlore.dev>
In-Reply-To: <101604@nixpkgs.nixlore.dev>
References: <101604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101604/commits/36a3b9d6b1316bc612a639ccfa85f66519bcd0ca
X-GitHub-Login: NeoTheFox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/pam.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
index a62c813ceedb..c0b78fb9215a 100644
--- a/nixos/modules/security/pam.nix
+++ b/nixos/modules/security/pam.nix
@@ -426,6 +426,7 @@ let
           # We use try_first_pass the second time to avoid prompting password twice
           (optionalString (cfg.unixAuth &&
           (config.security.pam.enableEcryptfs
+            || cfg.enableFscrypt
             || cfg.pamMount
             || cfg.enableKwallet
             || cfg.enableGnomeKeyring
@@ -473,7 +474,7 @@ let
           ${optionalString config.security.pam.enableEcryptfs
               "password optional ${pkgs.ecryptfs}/lib/security/pam_ecryptfs.so"}
           ${optionalString cfg.enableFscrypt
-              "auth optional ${pkgs.fscrypt-experimental}/lib/security/pam_fscrypt.so"}
+              "password optional ${pkgs.fscrypt-experimental}/lib/security/pam_fscrypt.so"}
           ${optionalString cfg.pamMount
               "password optional ${pkgs.pam_mount}/lib/security/pam_mount.so"}
           ${optionalString use_ldap
@@ -500,6 +501,8 @@ let
               "session required ${pkgs.pam}/lib/security/pam_lastlog.so silent"}
           ${optionalString config.security.pam.enableEcryptfs
               "session optional ${pkgs.ecryptfs}/lib/security/pam_ecryptfs.so"}
+          ${optionalString cfg.enableFscrypt
+              "session optional ${pkgs.fscrypt-experimental}/lib/security/pam_fscrypt.so drop_caches lock_policies"}
           ${optionalString cfg.pamMount
               "session optional ${pkgs.pam_mount}/lib/security/pam_mount.so"}
           ${optionalString use_ldap
