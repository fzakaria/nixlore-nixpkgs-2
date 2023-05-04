From: "Brent George" <me@brentdgeorge.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/12] nixos/pam: add all existing pam tests to passthru.tests
Date: Thu, 04 May 2023 04:09:50 +0000
Message-ID: <229803.patch.94010109f6f6@nixpkgs.nixlore.dev>
In-Reply-To: <229803@nixpkgs.nixlore.dev>
References: <229803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229803/commits/94010109f6f6f5f033131fe157f9d7b31b81191a
X-GitHub-Login: bd-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/pam/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/pam/default.nix b/pkgs/os-specific/linux/pam/default.nix
index b16bebbe3d60..10bda6776cfc 100644
--- a/pkgs/os-specific/linux/pam/default.nix
+++ b/pkgs/os-specific/linux/pam/default.nix
@@ -44,7 +44,7 @@ stdenv.mkDerivation rec {
   doCheck = false; # fails
 
   passthru.tests = {
-    inherit (nixosTests) pam-oath-login pam-u2f shadow sssd-ldap;
+    inherit (nixosTests) pam-file-contents pam-oath-login pam-u2f pam-zfs-key shadow sssd-ldap;
   };
 
   meta = with lib; {
