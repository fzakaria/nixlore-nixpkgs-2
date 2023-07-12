From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/19] nixos/services/networking/adguardhome: use writeTextFile derivationArgs.installCheckPhase
Date: Wed, 12 Jul 2023 08:12:18 +0000
Message-ID: <243023.patch.df0cbe671163@nixpkgs.nixlore.dev>
In-Reply-To: <243023@nixpkgs.nixlore.dev>
References: <243023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243023/commits/df0cbe671163d612301f23e98ef71e8472ad6455
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/adguardhome.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/adguardhome.nix b/nixos/modules/services/networking/adguardhome.nix
index 6958bcccf54c..55c74ec4a3e4 100644
--- a/nixos/modules/services/networking/adguardhome.nix
+++ b/nixos/modules/services/networking/adguardhome.nix
@@ -15,7 +15,7 @@ let
   configFile = pkgs.writeTextFile {
     name = "AdGuardHome.yaml";
     text = builtins.toJSON cfg.settings;
-    checkPhase = "${pkgs.adguardhome}/bin/adguardhome -c $out --check-config";
+    derivationArgs.installCheckPhase = "${pkgs.adguardhome}/bin/adguardhome -c $out --check-config";
   };
   defaultBindPort = 3000;
 
