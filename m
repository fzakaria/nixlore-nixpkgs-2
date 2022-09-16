From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/38] nixos/testing: Add nodes.config backcompat to nodes module argument
Date: Fri, 16 Sep 2022 18:45:06 +0000
Message-ID: <191540.patch.666e969da02e@nixpkgs.nixlore.dev>
In-Reply-To: <191540@nixpkgs.nixlore.dev>
References: <191540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191540/commits/666e969da02e809ccd9f933e50d5759712286f8b
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/testing/nodes.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/lib/testing/nodes.nix b/nixos/lib/testing/nodes.nix
index 624fc384c7ec..c2d4ad6e61bc 100644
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
