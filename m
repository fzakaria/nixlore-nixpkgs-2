From: "mib" <mib@mib.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/pam: fix typo in fscrypt enable option
Date: Mon, 11 Sep 2023 10:10:57 +0000
Message-ID: <254531.patch.2e66f109edbe@nixpkgs.nixlore.dev>
In-Reply-To: <254531@nixpkgs.nixlore.dev>
References: <254531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254531/commits/2e66f109edbe8bc2d9242abe8bf91023a5c69e15
X-GitHub-Login: mibmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mkEnableOption prepends "Whether to enable" to text, so this became
"Whether to enable Enables fscrypt ..."
---
 nixos/modules/security/pam.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
index a431817fe1bb..d83259ccbebc 100644
--- a/nixos/modules/security/pam.nix
+++ b/nixos/modules/security/pam.nix
@@ -1303,7 +1303,7 @@ in
 
     security.pam.enableEcryptfs = mkEnableOption (lib.mdDoc "eCryptfs PAM module (mounting ecryptfs home directory on login)");
     security.pam.enableFscrypt = mkEnableOption (lib.mdDoc ''
-      Enables fscrypt to automatically unlock directories with the user's login password.
+      fscrypt to automatically unlock directories with the user's login password.
 
       This also enables a service at security.pam.services.fscrypt which is used by
       fscrypt to verify the user's password when setting up a new protector. If you
