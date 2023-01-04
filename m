From: "Olaf Tomalka" <olaf@tomalka.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 069/100] lighthouse: fix validator service not setting arguments properly
Date: Wed, 04 Jan 2023 17:30:03 +0000
Message-ID: <209067.patch.a3aef501b3ea@nixpkgs.nixlore.dev>
In-Reply-To: <209067@nixpkgs.nixlore.dev>
References: <209067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209067/commits/a3aef501b3ea901223c936af24616c297834f6c5
X-GitHub-Login: ryantrinkle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 956d79dfafbe71e91a05f8a58bb0b682e2e2465d)
---
 nixos/modules/services/blockchain/ethereum/lighthouse.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/blockchain/ethereum/lighthouse.nix b/nixos/modules/services/blockchain/ethereum/lighthouse.nix
index db72c62d3304..475f6b30e343 100644
--- a/nixos/modules/services/blockchain/ethereum/lighthouse.nix
+++ b/nixos/modules/services/blockchain/ethereum/lighthouse.nix
@@ -279,7 +279,7 @@ in {
         ${pkgs.lighthouse}/bin/lighthouse validator_client \
           --network ${cfg.network} \
           --beacon-nodes ${lib.concatStringsSep "," cfg.validator.beaconNodes} \
-          --datadir ${cfg.validator.dataDir}/${cfg.network}
+          --datadir ${cfg.validator.dataDir}/${cfg.network} \
           ${optionalString cfg.validator.metrics.enable ''--metrics --metrics-address ${cfg.validator.metrics.address} --metrics-port ${toString cfg.validator.metrics.port}''} \
           ${cfg.extraArgs} ${cfg.validator.extraArgs}
       '';
