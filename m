From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] erigon: add update script to derivation
Date: Sat, 17 Dec 2022 18:14:19 +0000
Message-ID: <206579.patch.116659eabd62@nixpkgs.nixlore.dev>
In-Reply-To: <206579@nixpkgs.nixlore.dev>
References: <206579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206579/commits/116659eabd6283cb95655b14e89d290bd4ce1c83
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/blockchains/erigon/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/blockchains/erigon/default.nix b/pkgs/applications/blockchains/erigon/default.nix
index f4e5b1de652c..5e1d0db82796 100644
--- a/pkgs/applications/blockchains/erigon/default.nix
+++ b/pkgs/applications/blockchains/erigon/default.nix
@@ -29,6 +29,8 @@ buildGoModule rec {
     "cmd/rlpdump"
   ];
 
+  passthru.updateScript = ./update.sh;
+
   meta = with lib; {
     homepage = "https://github.com/ledgerwatch/erigon/";
     description = "Ethereum node implementation focused on scalability and modularity";
