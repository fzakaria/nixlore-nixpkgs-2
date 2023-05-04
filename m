From: "Brent George" <me@brentdgeorge.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/12] fix missing plus sign
Date: Thu, 04 May 2023 04:09:41 +0000
Message-ID: <229803.patch.ed591f4cb07e@nixpkgs.nixlore.dev>
In-Reply-To: <229803@nixpkgs.nixlore.dev>
References: <229803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229803/commits/ed591f4cb07e83674221740742fcb45e2dc24fa1
X-GitHub-Login: bd-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/pam.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
index 1e60bc0c537b..70c278821a9c 100644
--- a/nixos/modules/security/pam.nix
+++ b/nixos/modules/security/pam.nix
@@ -614,7 +614,7 @@ let
           '' +
           (optionalString (cfg.fprintAuth && cfg.fprintAuthAfterPassword) ''
             auth sufficient ${pkgs.fprintd}/lib/security/pam_fprintd.so
-          '')
+          '') +
           optionalString cfg.otpwAuth ''
             auth sufficient ${pkgs.otpw}/lib/security/pam_otpw.so
           '' +
