From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 56/57] nixos/testing: Add nodes.config backcompat to nodes module argument
Date: Mon, 04 Jul 2022 02:13:35 +0000
Message-ID: <180071.patch.c60cf98857b1@nixpkgs.nixlore.dev>
In-Reply-To: <180071@nixpkgs.nixlore.dev>
References: <180071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180071/commits/c60cf98857b1a0e8dbcd3d37d07f7d9b088d936b
X-GitHub-Login: andrew-hoff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/testing/nodes.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/lib/testing/nodes.nix b/nixos/lib/testing/nodes.nix
index 5b29268dfd92..6978a44a6362 100644
--- a/nixos/lib/testing/nodes.nix
+++ b/nixos/lib/testing/nodes.nix
@@ -13,7 +13,7 @@ let
       baseModules = (import ../../modules/module-list.nix) ++
         [
           ./nixos-test-base.nix
-          { key = "nodes"; _module.args.nodes = nodes; }
+          { key = "nodes"; _module.args.nodes = config.nodesCompat; }
           ({ config, ... }:
             {
               virtualisation.qemu.package = testModuleArgs.config.qemu.package;
