From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/netdata: fix claim_token_file -> claimTokenFile
Date: Sat, 17 Jun 2023 15:54:13 +0000
Message-ID: <238289.patch.2d7e29b60e01@nixpkgs.nixlore.dev>
In-Reply-To: <238289@nixpkgs.nixlore.dev>
References: <238289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238289/commits/2d7e29b60e0102add332fa29477bea55549348ad
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was forgotten in afc6f0d93babfd795bd25f828e3ef3cdb145953d.
---
 nixos/modules/services/monitoring/netdata.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/monitoring/netdata.nix b/nixos/modules/services/monitoring/netdata.nix
index d2b2b2f1747c..ebfbbf8f37c2 100644
--- a/nixos/modules/services/monitoring/netdata.nix
+++ b/nixos/modules/services/monitoring/netdata.nix
@@ -269,7 +269,7 @@ in {
         PrivateTmp = true;
         ProtectControlGroups = true;
         PrivateMounts = true;
-      } // (lib.optionalAttrs (cfg.claim_token_file != null) {
+      } // (lib.optionalAttrs (cfg.claimTokenFile != null) {
         LoadCredential = [
           "netdata_claim_token:${cfg.claimTokenFile}"
         ];
