From: "Hedtke, Moritz" <Moritz.Hedtke@t-online.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] Add mohe2015 as maintainer to step-ca and nixos/step-ca
Date: Sun, 07 Feb 2021 18:59:18 +0000
Message-ID: <112322.patch.01b1ddfa7019@nixpkgs.nixlore.dev>
In-Reply-To: <112322@nixpkgs.nixlore.dev>
References: <112322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112322/commits/01b1ddfa701914e7eb8a2cba1fcc084cc7aa1404
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/security/step-ca.nix | 2 ++
 pkgs/tools/security/step-ca/default.nix     | 2 +-
 2 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/security/step-ca.nix b/nixos/modules/services/security/step-ca.nix
index b749ec6e56d0..64eee11f5880 100644
--- a/nixos/modules/services/security/step-ca.nix
+++ b/nixos/modules/services/security/step-ca.nix
@@ -4,6 +4,8 @@ let
   settingsFormat = (pkgs.formats.json { });
 in
 {
+  meta.maintainers = with lib.maintainers; [ mohe2015 ];
+
   options = {
     services.step-ca = {
       enable = lib.mkEnableOption "the smallstep certificate authority server";
diff --git a/pkgs/tools/security/step-ca/default.nix b/pkgs/tools/security/step-ca/default.nix
index 82afc06e1c51..84fe06e6c19c 100644
--- a/pkgs/tools/security/step-ca/default.nix
+++ b/pkgs/tools/security/step-ca/default.nix
@@ -49,7 +49,7 @@ buildGoModule rec {
     description = "A private certificate authority (X.509 & SSH) & ACME server for secure automated certificate management, so you can use TLS everywhere & SSO for SSH";
     homepage = "https://smallstep.com/certificates/";
     license = licenses.asl20;
-    maintainers = with maintainers; [ cmcdragonkai ];
+    maintainers = with maintainers; [ cmcdragonkai mohe2015 ];
     platforms = platforms.linux ++ platforms.darwin;
   };
 }
