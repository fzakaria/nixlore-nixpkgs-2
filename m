From: "Jochen Kiemes" <jochen@kiemes.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/16] wg-netmanager: service needs package dependencies
Date: Sat, 15 Jan 2022 22:07:49 +0000
Message-ID: <155149.patch.61e581cedcb8@nixpkgs.nixlore.dev>
In-Reply-To: <155149@nixpkgs.nixlore.dev>
References: <155149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155149/commits/61e581cedcb885e29266b4625e96ec6b59264db2
X-GitHub-Login: gin66
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/wg-netmanager.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/networking/wg-netmanager.nix b/nixos/modules/services/networking/wg-netmanager.nix
index 07679cd85457..235b6bace0b7 100644
--- a/nixos/modules/services/networking/wg-netmanager.nix
+++ b/nixos/modules/services/networking/wg-netmanager.nix
@@ -20,6 +20,7 @@ in
       description = "Wireguard network manager";
       wantedBy = [ "multi-user.target" ];
       after = [ "network.target" ];
+      path = with pkgs; [ wireguard-tools iproute2 ];
       serviceConfig = {
         Type = "simple";
         Restart = "on-failure";
