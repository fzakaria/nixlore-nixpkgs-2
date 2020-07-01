From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/mullvad-vpn: enable iproute2 config
Date: Wed, 01 Jul 2020 10:46:58 +0000
Message-ID: <91929.patch.ac7cad76d6ab@nixpkgs.nixlore.dev>
In-Reply-To: <91929@nixpkgs.nixlore.dev>
References: <91929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91929/commits/ac7cad76d6ab600174cab9a0eb20dc113b72ba0f
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since 2020.5 mullvad-daemon will try to write to /etc/iproute2/rt_tables
This change enables the copying of those config files over to /etc
---
 nixos/modules/services/networking/mullvad-vpn.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/networking/mullvad-vpn.nix b/nixos/modules/services/networking/mullvad-vpn.nix
index cc98414257ca..9c3279f1188c 100644
--- a/nixos/modules/services/networking/mullvad-vpn.nix
+++ b/nixos/modules/services/networking/mullvad-vpn.nix
@@ -15,6 +15,8 @@ with lib;
   config = mkIf cfg.enable {
     boot.kernelModules = [ "tun" ];
 
+    networking.iproute2.enable = true;
+
     systemd.services.mullvad-daemon = {
       description = "Mullvad VPN daemon";
       wantedBy = [ "multi-user.target" ];
