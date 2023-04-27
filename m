From: "Jonas Chevalier" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update nixos/modules/services/monitoring/netdata.nix
Date: Thu, 27 Apr 2023 08:32:18 +0000
Message-ID: <228479.patch.db8b28dc5dcd@nixpkgs.nixlore.dev>
In-Reply-To: <228479@nixpkgs.nixlore.dev>
References: <228479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228479/commits/db8b28dc5dcd75009953f97762d6d196b9e519c2
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Ryan Lahfa <masterancpp@gmail.com>
---
 nixos/modules/services/monitoring/netdata.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/monitoring/netdata.nix b/nixos/modules/services/monitoring/netdata.nix
index b60ec85e7deb..0aa8acad10d9 100644
--- a/nixos/modules/services/monitoring/netdata.nix
+++ b/nixos/modules/services/monitoring/netdata.nix
@@ -257,7 +257,7 @@ in {
         PrivateMounts = true;
       } // (lib.optionalAttrs (cfg.claim_token_file != null) {
         LoadCredential = [
-          "netdata_claim_token:${cfg.claim_token_file}"
+          "netdata_claim_token:${cfg.claimTokenFile}"
         ];
 
         ExecStartPre = pkgs.writeShellScript "netdata-claim" ''
