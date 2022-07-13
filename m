From: "Zhaofeng Li" <hello@zhaofeng.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nat: Use the package specified in networking.firewall.package
Date: Wed, 13 Jul 2022 09:21:58 +0000
Message-ID: <181334.patch.7689468a4ba2@nixpkgs.nixlore.dev>
In-Reply-To: <181334@nixpkgs.nixlore.dev>
References: <181334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181334/commits/7689468a4ba2bfbaeaaf30c29bd19c9607a1dd99
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise the system path is inconsistent if you do something like

    networking.firewall.package = pkgs.iptables-legacy;
---
 nixos/modules/services/networking/nat.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/nat.nix b/nixos/modules/services/networking/nat.nix
index 2e58cd699b25..c33c3db186e6 100644
--- a/nixos/modules/services/networking/nat.nix
+++ b/nixos/modules/services/networking/nat.nix
@@ -319,7 +319,10 @@ in
         }
       ];
 
-      environment.systemPackages = [ pkgs.iptables ];
+      # Use the same iptables package as in config.networking.firewall.
+      # When the firewall is enabled, this should be deduplicated without any
+      # error.
+      environment.systemPackages = [ config.networking.firewall.package ];
 
       boot = {
         kernelModules = [ "nf_nat_ftp" ];
@@ -347,7 +350,7 @@ in
         description = "Network Address Translation";
         wantedBy = [ "network.target" ];
         after = [ "network-pre.target" "systemd-modules-load.service" ];
-        path = [ pkgs.iptables ];
+        path = [ config.networking.firewall.package ];
         unitConfig.ConditionCapability = "CAP_NET_ADMIN";
 
         serviceConfig = {
