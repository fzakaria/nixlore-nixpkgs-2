From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/79] nixos/containers-next: allow static configuration for a virtual zone as well
Date: Tue, 05 Oct 2021 19:46:31 +0000
Message-ID: <140669.patch.891b9984cf81@nixpkgs.nixlore.dev>
In-Reply-To: <140669@nixpkgs.nixlore.dev>
References: <140669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140669/commits/891b9984cf81afaa436499c6a64ca0a60f81b1a3
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is already the case for dynamically assigned addresses (e.g. via
SLAAC or DHCPv4) where `0.0.0.0/24` and `::/64` provides a pool of
private IPs. However if such a zone is supposed to be fully static, the
same should be possible as well.
---
 nixos/modules/virtualisation/containers-next.nix | 10 ++++++++++
 nixos/tests/containers-next.nix                  |  3 +--
 2 files changed, 11 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/virtualisation/containers-next.nix b/nixos/modules/virtualisation/containers-next.nix
index af0f6a625207..97f03f52116c 100644
--- a/nixos/modules/virtualisation/containers-next.nix
+++ b/nixos/modules/virtualisation/containers-next.nix
@@ -127,6 +127,15 @@ let
       assert elem type [ "veth" "zone" ]; {
         v4 = mkIPOptions 4;
         v6 = mkIPOptions 6;
+      } // optionalAttrs (type == "zone") {
+        hostAddresses = mkOption {
+          default = [];
+          type = types.listOf types.str;
+          description = ''
+            Address of the container on the host-side, i.e. the
+            subnet and address assigned to <literal>vz-&lt;name&gt;</literal>.
+          '';
+        };
       };
 
   mkImage = name: config:
@@ -418,6 +427,7 @@ in {
             matchConfig = mkMatchCfg "zone" name;
             address = zone.v4.addrPool
               ++ zone.v6.addrPool
+              ++ zone.hostAddresses
               ++ (flatten (flip mapAttrsToList cfg
                 (name: config: optionals (config.zone != null && config.network != null)
                   (config.network.v4.static.hostAddresses ++ config.network.v6.static.hostAddresses)
diff --git a/nixos/tests/containers-next.nix b/nixos/tests/containers-next.nix
index ebb5f7b4a433..189b10c540af 100644
--- a/nixos/tests/containers-next.nix
+++ b/nixos/tests/containers-next.nix
@@ -187,7 +187,6 @@ import ./make-test-python.nix ({ pkgs, lib, ... }: {
         network.v6.addrPool = lib.mkForce [];
         network.v4.addrPool = lib.mkForce [];
         network.v4.static.containerPool = [ "10.100.200.10/24" ];
-        network.v4.static.hostAddresses = [ "10.100.200.1/24" ];
         config = { pkgs, ... }: {
           environment.systemPackages = [ pkgs.hello pkgs.nmap pkgs.dnsutils ];
           systemd.services.systemd-networkd.environment.SYSTEMD_LOG_LEVEL = "debug";
@@ -205,7 +204,7 @@ import ./make-test-python.nix ({ pkgs, lib, ... }: {
     systemd.nspawn.publicnet.networkConfig.VirtualEthernet = "no";
 
     nixos.containers.zones = {
-      foo = {};
+      foo.hostAddresses = [ "10.100.200.1/24" ];
     };
 
     systemd.network.networks."20-ve-container1".networkConfig.DNS = "fd24::1";
