From: "rnhmjoj" <rnhmjoj@inventati.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/22] nixos/tests/wasabibackend: fix bitcoind config
Date: Wed, 22 Sep 2021 07:57:34 +0000
Message-ID: <138918.patch.699b8d671da8@nixpkgs.nixlore.dev>
In-Reply-To: <138918@nixpkgs.nixlore.dev>
References: <138918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138918/commits/699b8d671da815a5105529da405b0b4de2a8a0a0
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since c6017d98 services.bitcoind is submodule.
---
 nixos/tests/wasabibackend.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/wasabibackend.nix b/nixos/tests/wasabibackend.nix
index 1832698ab698..75730fe24d09 100644
--- a/nixos/tests/wasabibackend.nix
+++ b/nixos/tests/wasabibackend.nix
@@ -14,7 +14,7 @@ import ./make-test-python.nix ({ pkgs, ... }: {
           port = 18332;
         };
       };
-      services.bitcoind = {
+      services.bitcoind."testnet" = {
         enable = true;
         testnet = true;
         rpc.users = {
