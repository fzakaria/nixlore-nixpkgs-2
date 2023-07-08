From: "ckie" <git-525ff67@ckie.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nixos/networkd: clarify genericDhcpNetworks argument
Date: Sat, 08 Jul 2023 00:50:34 +0000
Message-ID: <242158.patch.42cb9b81cb41@nixpkgs.nixlore.dev>
In-Reply-To: <242158@nixpkgs.nixlore.dev>
References: <242158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242158/commits/42cb9b81cb41bc12e67e00d591f8ece23ea75b41
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was reading through this code and it was not apparent what this
mysterious boolean argument was.
---
 nixos/modules/tasks/network-interfaces-systemd.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/tasks/network-interfaces-systemd.nix b/nixos/modules/tasks/network-interfaces-systemd.nix
index dfa883a2c336..1b799cd407c4 100644
--- a/nixos/modules/tasks/network-interfaces-systemd.nix
+++ b/nixos/modules/tasks/network-interfaces-systemd.nix
@@ -44,7 +44,7 @@ let
       domains = override domains;
     };
 
-  genericDhcpNetworks = initrd: mkIf cfg.useDHCP {
+  genericDhcpNetworks = { initrd }: mkIf cfg.useDHCP {
     networks."99-ethernet-default-dhcp" = {
       # We want to match physical ethernet interfaces as commonly
       # found on laptops, desktops and servers, to provide an
@@ -182,7 +182,7 @@ in
     # Note this is if initrd.network.enable, not if
     # initrd.systemd.network.enable. By setting the latter and not the
     # former, the user retains full control over the configuration.
-    boot.initrd.systemd.network = mkMerge [(genericDhcpNetworks true) interfaceNetworks];
+    boot.initrd.systemd.network = mkMerge [(genericDhcpNetworks { initrd = true; }) interfaceNetworks];
   })
 
   (mkIf cfg.useNetworkd {
@@ -210,7 +210,7 @@ in
       mkMerge [ {
         enable = true;
       }
-      (genericDhcpNetworks false)
+      (genericDhcpNetworks { initrd = false; })
       interfaceNetworks
       (mkMerge (flip mapAttrsToList cfg.bridges (name: bridge: {
         netdevs."40-${name}" = {
