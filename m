From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/35] nixosTests.networking: Use module based runner
Date: Mon, 06 Jun 2022 14:17:02 +0000
Message-ID: <176557.patch.90c7db811143@nixpkgs.nixlore.dev>
In-Reply-To: <176557@nixpkgs.nixlore.dev>
References: <176557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176557/commits/90c7db81114332ea64bfe24b1c9967b4f7bff523
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/release-combined.nix | 52 ++++++++++-----------
 nixos/tests/all-tests.nix  |  3 +-
 nixos/tests/networking.nix | 96 +++++++++++---------------------------
 3 files changed, 55 insertions(+), 96 deletions(-)

diff --git a/nixos/release-combined.nix b/nixos/release-combined.nix
index ed698b63ee63..da8d9b644776 100644
--- a/nixos/release-combined.nix
+++ b/nixos/release-combined.nix
@@ -103,33 +103,33 @@ in rec {
         (onFullSupported "nixos.tests.nat.firewall-conntrack")
         (onFullSupported "nixos.tests.nat.firewall")
         (onFullSupported "nixos.tests.nat.standalone")
-        (onFullSupported "nixos.tests.networking.scripted.bond")
-        (onFullSupported "nixos.tests.networking.scripted.bridge")
-        (onFullSupported "nixos.tests.networking.scripted.dhcpOneIf")
-        (onFullSupported "nixos.tests.networking.scripted.dhcpSimple")
-        (onFullSupported "nixos.tests.networking.scripted.link")
-        (onFullSupported "nixos.tests.networking.scripted.loopback")
-        (onFullSupported "nixos.tests.networking.scripted.macvlan")
-        (onFullSupported "nixos.tests.networking.scripted.privacy")
-        (onFullSupported "nixos.tests.networking.scripted.routes")
-        (onFullSupported "nixos.tests.networking.scripted.sit")
-        (onFullSupported "nixos.tests.networking.scripted.static")
-        (onFullSupported "nixos.tests.networking.scripted.virtual")
-        (onFullSupported "nixos.tests.networking.scripted.vlan")
-        (onFullSupported "nixos.tests.networking.networkd.bond")
-        (onFullSupported "nixos.tests.networking.networkd.bridge")
-        (onFullSupported "nixos.tests.networking.networkd.dhcpOneIf")
-        (onFullSupported "nixos.tests.networking.networkd.dhcpSimple")
-        (onFullSupported "nixos.tests.networking.networkd.link")
-        (onFullSupported "nixos.tests.networking.networkd.loopback")
+        (onFullSupported "nixos.tests.networking.implementation-scripted.testcase-bond")
+        (onFullSupported "nixos.tests.networking.implementation-scripted.testcase-bridge")
+        (onFullSupported "nixos.tests.networking.implementation-scripted.testcase-dhcpOneIf")
+        (onFullSupported "nixos.tests.networking.implementation-scripted.testcase-dhcpSimple")
+        (onFullSupported "nixos.tests.networking.implementation-scripted.testcase-link")
+        (onFullSupported "nixos.tests.networking.implementation-scripted.testcase-loopback")
+        (onFullSupported "nixos.tests.networking.implementation-scripted.testcase-macvlan")
+        (onFullSupported "nixos.tests.networking.implementation-scripted.testcase-privacy")
+        (onFullSupported "nixos.tests.networking.implementation-scripted.testcase-routes")
+        (onFullSupported "nixos.tests.networking.implementation-scripted.testcase-sit")
+        (onFullSupported "nixos.tests.networking.implementation-scripted.testcase-static")
+        (onFullSupported "nixos.tests.networking.implementation-scripted.testcase-virtual")
+        (onFullSupported "nixos.tests.networking.implementation-scripted.testcase-vlan")
+        (onFullSupported "nixos.tests.networking.implementation-networkd.testcase-bond")
+        (onFullSupported "nixos.tests.networking.implementation-networkd.testcase-bridge")
+        (onFullSupported "nixos.tests.networking.implementation-networkd.testcase-dhcpOneIf")
+        (onFullSupported "nixos.tests.networking.implementation-networkd.testcase-dhcpSimple")
+        (onFullSupported "nixos.tests.networking.implementation-networkd.testcase-link")
+        (onFullSupported "nixos.tests.networking.implementation-networkd.testcase-loopback")
         # Fails nondeterministically (https://github.com/NixOS/nixpkgs/issues/96709)
-        #(onFullSupported "nixos.tests.networking.networkd.macvlan")
-        (onFullSupported "nixos.tests.networking.networkd.privacy")
-        (onFullSupported "nixos.tests.networking.networkd.routes")
-        (onFullSupported "nixos.tests.networking.networkd.sit")
-        (onFullSupported "nixos.tests.networking.networkd.static")
-        (onFullSupported "nixos.tests.networking.networkd.virtual")
-        (onFullSupported "nixos.tests.networking.networkd.vlan")
+        #(onFullSupported "nixos.tests.networking.implementation-networkd.testcase-macvlan")
+        (onFullSupported "nixos.tests.networking.implementation-networkd.testcase-privacy")
+        (onFullSupported "nixos.tests.networking.implementation-networkd.testcase-routes")
+        (onFullSupported "nixos.tests.networking.implementation-networkd.testcase-sit")
+        (onFullSupported "nixos.tests.networking.implementation-networkd.testcase-static")
+        (onFullSupported "nixos.tests.networking.implementation-networkd.testcase-virtual")
+        (onFullSupported "nixos.tests.networking.implementation-networkd.testcase-vlan")
         (onFullSupported "nixos.tests.systemd-networkd-ipv6-prefix-delegation")
         # fails with kernel >= 5.15 https://github.com/NixOS/nixpkgs/pull/152505#issuecomment-1005049314
         #(onFullSupported "nixos.tests.nfs3.simple")
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 1bf9642ceb4c..04bc5bd59745 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -442,8 +442,7 @@ in {
   netbird = handleTest ./netbird.nix {};
   neo4j = handleTest ./neo4j.nix {};
   netdata = handleTest ./netdata.nix {};
-  networking.networkd = handleTest ./networking.nix { networkd = true; };
-  networking.scripted = handleTest ./networking.nix { networkd = false; };
+  networking = runTest ./networking.nix;
   netbox = handleTest ./web-apps/netbox.nix {};
   # TODO: put in networking.nix after the test becomes more complete
   networkingProxy = handleTest ./networking-proxy.nix {};
diff --git a/nixos/tests/networking.nix b/nixos/tests/networking.nix
index 441d258afc08..ae7e727f3910 100644
--- a/nixos/tests/networking.nix
+++ b/nixos/tests/networking.nix
@@ -1,17 +1,11 @@
-{ system ? builtins.currentSystem
-, config ? {}
-, pkgs ? import ../.. { inherit system config; }
-# bool: whether to use networkd in the tests
-, networkd }:
+{ config, lib, params, pkgs, networkd, testcase, implementation, ... }:
 
-with import ../lib/testing-python.nix { inherit system pkgs; };
-with pkgs.lib;
+with lib;
 
 let
   qemu-common = import ../lib/qemu-common.nix { inherit (pkgs) lib pkgs; };
 
   router = { config, pkgs, lib, ... }:
-    with pkgs.lib;
     let
       vlanIfs = range 1 (length config.virtualisation.vlans);
     in {
@@ -20,7 +14,6 @@ let
       boot.kernel.sysctl."net.ipv6.conf.all.forwarding" = true;
       networking = {
         useDHCP = false;
-        useNetworkd = networkd;
         firewall.checkReversePath = true;
         firewall.allowedUDPPorts = [ 547 ];
         interfaces = mkOverride 0 (listToAttrs (forEach vlanIfs (n:
@@ -74,12 +67,20 @@ let
       };
     };
 
-  testCases = {
+in {
+  defaults.networking.useNetworkd = lib.mkForce networkd;
+  name = "networking-${testcase}-${implementation}";
+
+  matrix.implementation.value.networkd = { ... }: {
+    _module.args.networkd = true;
+  };
+  matrix.implementation.value.scripted = { ... }: {
+    _module.args.networkd = false;
+  };
+  matrix.testcase.value = {
     loopback = {
-      name = "Loopback";
-      nodes.client = { pkgs, ... }: with pkgs.lib; {
+      nodes.client = { pkgs, ... }: {
         networking.useDHCP = false;
-        networking.useNetworkd = networkd;
       };
       testScript = ''
         start_all()
@@ -90,12 +91,10 @@ let
       '';
     };
     static = {
-      name = "Static";
       nodes.router = router;
-      nodes.client = { pkgs, ... }: with pkgs.lib; {
+      nodes.client = { pkgs, ... }: {
         virtualisation.vlans = [ 1 2 ];
         networking = {
-          useNetworkd = networkd;
           useDHCP = false;
           defaultGateway = "192.168.1.1";
           defaultGateway6 = "fd00:1234:5678:1::1";
@@ -145,11 +144,9 @@ let
         '';
     };
     routeType = {
-      name = "RouteType";
-      nodes.client = { pkgs, ... }: with pkgs.lib; {
+      nodes.client = { pkgs, ... }: {
         networking = {
           useDHCP = false;
-          useNetworkd = networkd;
           interfaces.eth1.ipv4.routes = [{
             address = "192.168.1.127";
             prefixLength = 32;
@@ -164,12 +161,10 @@ let
       '';
     };
     dhcpDefault = {
-      name = "useDHCP-by-default";
       nodes.router = router;
       nodes.client = { lib, ... }: {
         # Disable test driver default config
         networking.interfaces = lib.mkForce {};
-        networking.useNetworkd = networkd;
         virtualisation.vlans = [ 1 ];
       };
       testScript = ''
@@ -184,12 +179,10 @@ let
       '';
     };
     dhcpSimple = {
-      name = "SimpleDHCP";
       nodes.router = router;
-      nodes.client = { pkgs, ... }: with pkgs.lib; {
+      nodes.client = { pkgs, ... }: {
         virtualisation.vlans = [ 1 2 ];
         networking = {
-          useNetworkd = networkd;
           useDHCP = false;
           interfaces.eth1 = {
             ipv4.addresses = mkOverride 0 [ ];
@@ -240,12 +233,10 @@ let
         '';
     };
     dhcpOneIf = {
-      name = "OneInterfaceDHCP";
       nodes.router = router;
-      nodes.client = { pkgs, ... }: with pkgs.lib; {
+      nodes.client = { pkgs, ... }: {
         virtualisation.vlans = [ 1 2 ];
         networking = {
-          useNetworkd = networkd;
           useDHCP = false;
           interfaces.eth1 = {
             ipv4.addresses = mkOverride 0 [ ];
@@ -285,10 +276,9 @@ let
         '';
     };
     bond = let
-      node = address: { pkgs, ... }: with pkgs.lib; {
+      node = address: { pkgs, ... }: {
         virtualisation.vlans = [ 1 2 ];
         networking = {
-          useNetworkd = networkd;
           useDHCP = false;
           bonds.bond0 = {
             interfaces = [ "eth1" "eth2" ];
@@ -301,7 +291,6 @@ let
         };
       };
     in {
-      name = "Bond";
       nodes.client1 = node "192.168.1.1";
       nodes.client2 = node "192.168.1.2";
       testScript = { ... }:
@@ -325,23 +314,20 @@ let
         '';
     };
     bridge = let
-      node = { address, vlan }: { pkgs, ... }: with pkgs.lib; {
+      node = { address, vlan }: { pkgs, ... }: {
         virtualisation.vlans = [ vlan ];
         networking = {
-          useNetworkd = networkd;
           useDHCP = false;
           interfaces.eth1.ipv4.addresses = mkOverride 0
             [ { inherit address; prefixLength = 24; } ];
         };
       };
     in {
-      name = "Bridge";
       nodes.client1 = node { address = "192.168.1.2"; vlan = 1; };
       nodes.client2 = node { address = "192.168.1.3"; vlan = 2; };
-      nodes.router = { pkgs, ... }: with pkgs.lib; {
+      nodes.router = { pkgs, ... }: {
         virtualisation.vlans = [ 1 2 ];
         networking = {
-          useNetworkd = networkd;
           useDHCP = false;
           bridges.bridge.interfaces = [ "eth1" "eth2" ];
           interfaces.eth1.ipv4.addresses = mkOverride 0 [ ];
@@ -373,13 +359,11 @@ let
         '';
     };
     macvlan = {
-      name = "MACVLAN";
       nodes.router = router;
-      nodes.client = { pkgs, ... }: with pkgs.lib; {
+      nodes.client = { pkgs, ... }: {
         environment.systemPackages = [ pkgs.iptables ]; # to debug firewall rules
         virtualisation.vlans = [ 1 ];
         networking = {
-          useNetworkd = networkd;
           useDHCP = false;
           firewall.logReversePathDrops = true; # to debug firewall rules
           # reverse path filtering rules for the macvlan interface seem
@@ -429,11 +413,9 @@ let
         '';
     };
     fou = {
-      name = "foo-over-udp";
       nodes.machine = { ... }: {
         virtualisation.vlans = [ 1 ];
         networking = {
-          useNetworkd = networkd;
           useDHCP = false;
           interfaces.eth1.ipv4.addresses = mkOverride 0
             [ { address = "192.168.1.1"; prefixLength = 24; } ];
@@ -475,10 +457,9 @@ let
         '';
     };
     sit = let
-      node = { address4, remote, address6 }: { pkgs, ... }: with pkgs.lib; {
+      node = { address4, remote, address6 }: { pkgs, ... }: {
         virtualisation.vlans = [ 1 ];
         networking = {
-          useNetworkd = networkd;
           useDHCP = false;
           sits.sit = {
             inherit remote;
@@ -492,7 +473,6 @@ let
         };
       };
     in {
-      name = "Sit";
       # note on firewalling: the two nodes are explicitly asymmetric.
       # client1 sends SIT packets in UDP, but accepts only proto-41 incoming.
       # client2 does the reverse, sending in proto-41 and accepting only UDP incoming.
@@ -538,15 +518,13 @@ let
         '';
     };
     gre = let
-      node = { pkgs, ... }: with pkgs.lib; {
+      node = { pkgs, ... }: {
         networking = {
-          useNetworkd = networkd;
           useDHCP = false;
           firewall.extraCommands = "ip6tables -A nixos-fw -p gre -j nixos-fw-accept";
         };
       };
     in {
-      name = "GRE";
       nodes.client1 = args@{ pkgs, ... }:
         mkMerge [
           (node args)
@@ -650,10 +628,9 @@ let
         '';
     };
     vlan = let
-      node = address: { pkgs, ... }: with pkgs.lib; {
+      node = address: { pkgs, ... }: {
         #virtualisation.vlans = [ 1 ];
         networking = {
-          useNetworkd = networkd;
           useDHCP = false;
           vlans.vlan = {
             id = 1;
@@ -666,7 +643,6 @@ let
         };
       };
     in {
-      name = "vlan";
       nodes.client1 = node "192.168.1.1";
       nodes.client2 = node "192.168.1.2";
       testScript = { ... }:
@@ -723,9 +699,7 @@ let
         '';
     };
     virtual = {
-      name = "Virtual";
       nodes.machine = {
-        networking.useNetworkd = networkd;
         networking.useDHCP = false;
         networking.interfaces.tap0 = {
           ipv4.addresses = [ { address = "192.168.1.1"; prefixLength = 24; } ];
@@ -783,12 +757,10 @@ let
       '';
     };
     privacy = {
-      name = "Privacy";
       nodes.router = { ... }: {
         virtualisation.vlans = [ 1 ];
         boot.kernel.sysctl."net.ipv6.conf.all.forwarding" = true;
         networking = {
-          useNetworkd = networkd;
           useDHCP = false;
           interfaces.eth1.ipv6.addresses = singleton {
             address = "fd00:1234:5678:1::1";
@@ -811,10 +783,9 @@ let
           '';
         };
       };
-      nodes.client_with_privacy = { pkgs, ... }: with pkgs.lib; {
+      nodes.client_with_privacy = { pkgs, ... }: {
         virtualisation.vlans = [ 1 ];
         networking = {
-          useNetworkd = networkd;
           useDHCP = false;
           interfaces.eth1 = {
             tempAddress = "default";
@@ -824,10 +795,9 @@ let
           };
         };
       };
-      nodes.client = { pkgs, ... }: with pkgs.lib; {
+      nodes.client = { pkgs, ... }: {
         virtualisation.vlans = [ 1 ];
         networking = {
-          useNetworkd = networkd;
           useDHCP = false;
           interfaces.eth1 = {
             tempAddress = "enabled";
@@ -867,9 +837,7 @@ let
         '';
     };
     routes = {
-      name = "routes";
       nodes.machine = {
-        networking.useNetworkd = networkd;
         networking.useDHCP = false;
         networking.interfaces.eth0 = {
           ipv4.addresses = [ { address = "192.168.1.2"; prefixLength = 24; } ];
@@ -948,11 +916,9 @@ let
       '';
     };
     rename = {
-      name = "RenameInterface";
       nodes.machine = { pkgs, ... }: {
         virtualisation.vlans = [ 1 ];
         networking = {
-          useNetworkd = networkd;
           useDHCP = false;
         };
       } //
@@ -975,11 +941,9 @@ let
     # even with disabled networkd, systemd.network.links should work
     # (as it's handled by udev, not networkd)
     link = {
-      name = "Link";
       nodes.client = { pkgs, ... }: {
         virtualisation.vlans = [ 1 ];
         networking = {
-          useNetworkd = networkd;
           useDHCP = false;
         };
         systemd.network.links."50-foo" = {
@@ -1000,7 +964,6 @@ let
     wlanInterface = let
       testMac = "06:00:00:00:02:00";
     in {
-      name = "WlanInterface";
       nodes.machine = { pkgs, ... }: {
         boot.kernelModules = [ "mac80211_hwsim" ];
         networking.wlanInterfaces = {
@@ -1016,7 +979,4 @@ let
       '';
     };
   };
-
-in mapAttrs (const (attrs: makeTest (attrs // {
-  name = "${attrs.name}-Networking-${if networkd then "Networkd" else "Scripted"}";
-}))) testCases
+}
