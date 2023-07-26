From: "DDoSolitary" <DDoSolitary@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netdata: remove PrivateTmp for netdata-ipc
Date: Wed, 26 Jul 2023 13:38:54 +0000
Message-ID: <245538.patch.34b8bc5b33ab@nixpkgs.nixlore.dev>
In-Reply-To: <245538@nixpkgs.nixlore.dev>
References: <245538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245538/commits/34b8bc5b33ab1480e3987449d20647292848e190
X-GitHub-Login: DDoSolitary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This exposes /tmp/netdata-ipc, making utilities like netdatacli and netdata-claim.sh usable.
---
 nixos/modules/services/monitoring/netdata.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/services/monitoring/netdata.nix b/nixos/modules/services/monitoring/netdata.nix
index 89a842023c88..8a3a29aa3e37 100644
--- a/nixos/modules/services/monitoring/netdata.nix
+++ b/nixos/modules/services/monitoring/netdata.nix
@@ -266,7 +266,6 @@ in {
         # Sandboxing
         ProtectSystem = "full";
         ProtectHome = "read-only";
-        PrivateTmp = true;
         ProtectControlGroups = true;
         PrivateMounts = true;
       } // (lib.optionalAttrs (cfg.claimTokenFile != null) {
