From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/57] nixosTests.networking: Use module based runner
Date: Mon, 04 Jul 2022 02:13:02 +0000
Message-ID: <180071.patch.ecd473277dc4@nixpkgs.nixlore.dev>
In-Reply-To: <180071@nixpkgs.nixlore.dev>
References: <180071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180071/commits/ecd473277dc463c75a5246523c3fb98b4c5b8335
X-GitHub-Login: andrew-hoff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/release-combined.nix | 52 ++++++++++-----------
 nixos/tests/all-tests.nix  |  3 +-
 nixos/tests/networking.nix | 96 +++++++++++---------------------------
 3 files changed, 55 insertions(+), 96 deletions(-)

diff --git a/nixos/release-combined.nix b/nixos/release-combined.nix
index 12d8822b2314..e41cd5eff060 100644
--- a/nixos/release-combined.nix
+++ b/nixos/release-combined.nix
@@ -101,33 +101,33 @@ in rec {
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
index 6a7453a593ff..36944b4bedce 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -364,8 +364,7 @@ in {
   nebula = handleTest ./nebula.nix {};
   neo4j = handleTest ./neo4j.nix {};
   netdata = handleTest ./netdata.nix {};
-  networking.networkd = handleTest ./networking.nix { networkd = true; };
-  networking.scripted = handleTest ./networking.nix { networkd = false; };
+  networking = runTest ./networking.nix;
   specialisation = handleTest ./specialisation.nix {};
   netbox = handleTest ./web-apps/netbox.nix {};
   # TODO: put in networking.nix after the test becomes more complete
diff --git a/nixos/tests/networking.nix b/nixos/tests/networking.nix
index a00ff165d42f..025dc8c66793 100644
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
@@ -683,9 +659,7 @@ let
         '';
     };
     virtual = {
-      name = "Virtual";
       nodes.machine = {
-        networking.useNetworkd = networkd;
         networking.useDHCP = false;
         networking.interfaces.tap0 = {
           ipv4.addresses = [ { address = "192.168.1.1"; prefixLength = 24; } ];
@@ -743,12 +717,10 @@ let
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
@@ -771,10 +743,9 @@ let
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
@@ -784,10 +755,9 @@ let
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
@@ -827,9 +797,7 @@ let
         '';
     };
     routes = {
-      name = "routes";
       nodes.machine = {
-        networking.useNetworkd = networkd;
         networking.useDHCP = false;
         networking.interfaces.eth0 = {
           ipv4.addresses = [ { address = "192.168.1.2"; prefixLength = 24; } ];
@@ -908,11 +876,9 @@ let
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
@@ -934,11 +900,9 @@ let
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
@@ -959,7 +923,6 @@ let
     wlanInterface = let
       testMac = "06:00:00:00:02:00";
     in {
-      name = "WlanInterface";
       nodes.machine = { pkgs, ... }: {
         boot.kernelModules = [ "mac80211_hwsim" ];
         networking.wlanInterfaces = {
@@ -975,7 +938,4 @@ let
       '';
     };
   };
-
-in mapAttrs (const (attrs: makeTest (attrs // {
-  name = "${attrs.name}-Networking-${if networkd then "Networkd" else "Scripted"}";
-}))) testCases
+}
