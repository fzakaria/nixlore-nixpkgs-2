From: "Shane" <me@shane.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/networkd: Add support for networking.defaultGateway.interface with networking.useNetworkd
Date: Tue, 21 Jul 2020 16:37:56 +0000
Message-ID: <93598.patch.ac3cc6da7d52@nixpkgs.nixlore.dev>
In-Reply-To: <93598@nixpkgs.nixlore.dev>
References: <93598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93598/commits/ac3cc6da7d52d8771b3e0bce0ccbbe8d0d97820e
X-GitHub-Login: duairc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit drops the assertions preventing the use of `networking.defaultGateway.interface` with `networking.useNetworkd`.

It changes the `genericNetwork` function in `network-interfaces-systemd.nix` to only consider a default gateway "globally" if its `interface` option is `null`.

It adds an `interfaceGateways` function, which returns the addresses specified in `network.defaultGateway{,6}.address` if their `interface` option is specified and matches the name of the given interface. Each interface now has these gateways added to its definition.
---
 .../tasks/network-interfaces-systemd.nix        | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/tasks/network-interfaces-systemd.nix b/nixos/modules/tasks/network-interfaces-systemd.nix
index 1657fabcd9b1..222e4da638a6 100644
--- a/nixos/modules/tasks/network-interfaces-systemd.nix
+++ b/nixos/modules/tasks/network-interfaces-systemd.nix
@@ -8,6 +8,12 @@ let
   cfg = config.networking;
   interfaces = attrValues cfg.interfaces;
 
+  interfaceGateways = i:
+    let
+      address = gw: optional (gw != null && (gw.address or "") != "" && (gw.interface or null) == i.name) gw.address;
+    in
+      address cfg.defaultGateway ++ address cfg.defaultGateway6;
+
   interfaceIps = i:
     i.ipv4.addresses
     ++ optionals cfg.enableIPv6 i.ipv6.addresses;
@@ -37,12 +43,6 @@ in
     assertions = [ {
       assertion = cfg.defaultGatewayWindowSize == null;
       message = "networking.defaultGatewayWindowSize is not supported by networkd.";
-    } {
-      assertion = cfg.defaultGateway == null || cfg.defaultGateway.interface == null;
-      message = "networking.defaultGateway.interface is not supported by networkd.";
-    } {
-      assertion = cfg.defaultGateway6 == null || cfg.defaultGateway6.interface == null;
-      message = "networking.defaultGateway6.interface is not supported by networkd.";
     } ] ++ flip mapAttrsToList cfg.bridges (n: { rstp, ... }: {
       assertion = !rstp;
       message = "networking.bridges.${n}.rstp is not supported by networkd.";
@@ -57,8 +57,8 @@ in
       let
         domains = cfg.search ++ (optional (cfg.domain != null) cfg.domain);
         genericNetwork = override:
-          let gateway = optional (cfg.defaultGateway != null && (cfg.defaultGateway.address or "") != "") cfg.defaultGateway.address
-            ++ optional (cfg.defaultGateway6 != null && (cfg.defaultGateway6.address or "") != "") cfg.defaultGateway6.address;
+          let gateway = optional (cfg.defaultGateway != null && (cfg.defaultGateway.address or "") != "" && (cfg.defaultGateway.interface or null) == null) cfg.defaultGateway.address
+                        ++ optional (cfg.defaultGateway6 != null && (cfg.defaultGateway6.address or "") != "" && (cfg.defaultGateway6.interface or null) == null) cfg.defaultGateway6.address;
               makeGateway = gateway: {
                 routeConfig = {
                   Gateway = gateway;
@@ -127,6 +127,7 @@ in
           name = mkDefault i.name;
           DHCP = mkForce (dhcpStr
             (if i.useDHCP != null then i.useDHCP else false));
+          gateway = let gws = interfaceGateways i; in mkIf (gws != []) gws;
           address = forEach (interfaceIps i)
             (ip: "${ip.address}/${toString ip.prefixLength}");
           routes = forEach (interfaceRoutes i)
