From: "Iceman" <iceman@satisfiesvalues.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/geth: Change default to snap sync
Date: Tue, 03 Aug 2021 13:16:00 +0000
Message-ID: <132553.patch.090f33f78874@nixpkgs.nixlore.dev>
In-Reply-To: <132553@nixpkgs.nixlore.dev>
References: <132553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132553/commits/090f33f788749b9d2a9105ff17d6e1e5ff36019b
X-GitHub-Login: iceman-p
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Starting in v1.10.4, go-ethereum changed the default sync mode to snap
sync. This adds "snap" as one of valid types of syncmode and updates
`services.geth.syncmode` to use it by default instead of the previous
fast sync.
---
 nixos/modules/services/blockchain/ethereum/geth.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/blockchain/ethereum/geth.nix b/nixos/modules/services/blockchain/ethereum/geth.nix
index be3f40f6bd86..6c2df95886e7 100644
--- a/nixos/modules/services/blockchain/ethereum/geth.nix
+++ b/nixos/modules/services/blockchain/ethereum/geth.nix
@@ -83,8 +83,8 @@ let
       };
 
       syncmode = mkOption {
-        type = types.enum [ "fast" "full" "light" ];
-        default = "fast";
+        type = types.enum [ "snap" "fast" "full" "light" ];
+        default = "snap";
         description = "Blockchain sync mode.";
       };
 
