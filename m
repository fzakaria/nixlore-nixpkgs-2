From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 73/79] nixos/containers-next: add support for v6 nat
Date: Tue, 05 Oct 2021 19:47:38 +0000
Message-ID: <140669.patch.bac30216bb13@nixpkgs.nixlore.dev>
In-Reply-To: <140669@nixpkgs.nixlore.dev>
References: <140669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140669/commits/bac30216bb13ad92fad6ed59f6e0b1182ac9121b
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be introduced in a more recent version of
systemd-networkd, so the original hackery for v4 nat only is obsolete.

Also, implement a simple test to confirm the behavior of NAT. And don't
make NAT the default.
---
 .../containers-next/default.nix               | 23 +++--
 nixos/tests/containers-next/default.nix       |  1 +
 nixos/tests/containers-next/nat.nix           | 83 +++++++++++++++++++
 3 files changed, 100 insertions(+), 7 deletions(-)
 create mode 100644 nixos/tests/containers-next/nat.nix

diff --git a/nixos/modules/virtualisation/containers-next/default.nix b/nixos/modules/virtualisation/containers-next/default.nix
index 74ffe0e2fbec..8729315123a9 100644
--- a/nixos/modules/virtualisation/containers-next/default.nix
+++ b/nixos/modules/virtualisation/containers-next/default.nix
@@ -47,10 +47,14 @@ let
       Driver = if type == "veth" then "veth" else "bridge";
     };
 
-  mkNetworkCfg = dhcp: nat: {
+  mkNetworkCfg = dhcp: { v4Nat, v6Nat }: {
     LinkLocalAddressing = mkDefault "ipv6";
     DHCPServer = yesNo dhcp;
-    IPMasquerade = yesNo nat;
+    IPMasquerade =
+      if v4Nat && v6Nat then "both"
+      else if v4Nat then "ipv4"
+      else if v6Nat then "ipv6"
+      else "no";
     IPForward = "yes";
     LLDP = "yes";
     EmitLLDP = "customer-bridge";
@@ -111,15 +115,14 @@ let
             ```
           '';
         };
-      } // (optionalAttrs (v == 4) {
         nat = mkOption {
-          default = true;
+          default = false;
           type = types.bool;
           description = lib.mdDoc ''
             Whether to set-up a basic NAT to enable internet access for the nspawn containers.
           '';
         };
-      });
+      };
     in
       assert elem type [ "veth" "zone" ]; {
         v4 = mkIPOptions 4;
@@ -412,7 +415,10 @@ in {
                 config.network.v4.static.hostAddresses
               ++ optionals (config.network.v6.static.hostAddresses != null)
                 config.network.v6.static.hostAddresses;
-            networkConfig = mkNetworkCfg (config.network.v4.addrPool != []) config.network.v4.nat;
+              networkConfig = mkNetworkCfg (config.network.v4.addrPool != []) {
+                v4Nat = config.network.v4.nat;
+                v6Nat = config.network.v6.nat;
+              };
           };
         }) { } cfg
         // foldlAttrs (acc: name: zone: acc // {
@@ -421,7 +427,10 @@ in {
             address = zone.v4.addrPool
               ++ zone.v6.addrPool
               ++ zone.hostAddresses;
-            networkConfig = mkNetworkCfg true zone.v4.nat;
+            networkConfig = mkNetworkCfg true {
+              v4Nat = zone.v4.nat;
+              v6Nat = zone.v6.nat;
+            };
           };
         }) { } config.nixos.containers.zones;
 
diff --git a/nixos/tests/containers-next/default.nix b/nixos/tests/containers-next/default.nix
index 985f6de5b4db..36982d420531 100644
--- a/nixos/tests/containers-next/default.nix
+++ b/nixos/tests/containers-next/default.nix
@@ -9,5 +9,6 @@
   imperative = import ./imperative.nix { inherit system pkgs; };
   macvlan = import ./macvlan.nix { inherit system pkgs; };
   migration = import ./migration.nix { inherit system pkgs; };
+  nat = import ./nat.nix { inherit system pkgs; };
   wireguard = import ./wireguard.nix { inherit system pkgs; };
 }
diff --git a/nixos/tests/containers-next/nat.nix b/nixos/tests/containers-next/nat.nix
new file mode 100644
index 000000000000..d2de86f54632
--- /dev/null
+++ b/nixos/tests/containers-next/nat.nix
@@ -0,0 +1,83 @@
+import ../make-test-python.nix ({ pkgs, lib, ... }: {
+  name = "containers-next-nat";
+  meta.maintainers = with lib.maintainers; [ ma27 ];
+
+  nodes = {
+    client = { pkgs, ... }: {
+      environment.systemPackages = [ pkgs.tcpdump ];
+      # Check for NAT by making sure that only the host's addresses can ping
+      # this machine.
+      networking.firewall.extraCommands = ''
+        iptables -A INPUT -p icmp -s 192.168.1.2 -j ACCEPT
+        ip6tables -A INPUT -p icmp -s fd24::1 -j ACCEPT
+        ip46tables -A INPUT -p icmp -j REJECT
+      '';
+      networking.useNetworkd = true;
+      systemd.network.networks."10-eth1" = {
+        matchConfig.Name = "eth1";
+        networkConfig = {
+          IPForward = "yes";
+          IPv6AcceptRA = "yes";
+        };
+        address = [ "fd23::1/64" "192.168.1.1/24" ];
+        routes = [
+          { routeConfig.Destination = "fd24::1/64"; }
+        ];
+      };
+    };
+    host = {
+      systemd.network.networks."10-eth1" = {
+        matchConfig.Name = "eth1";
+        address = [ "fd24::1/64" "192.168.1.2/24" ];
+        networkConfig.IPv6ProxyNDP = "yes";
+        networkConfig = {
+          IPForward = "yes";
+          IPv6AcceptRA = "yes";
+          DNS = "fd24::1";
+        };
+        routes = [
+          { routeConfig.Destination = "fd23::1/64"; }
+        ];
+      };
+      networking.firewall.allowedUDPPorts = [ 53 67 68 546 547 ];
+      networking.useNetworkd = true;
+      nixos.containers.instances = {
+        withnat = {
+          network = {
+            v4.nat = true;
+            v6.nat = true;
+          };
+        };
+        nonat = {
+          network = {
+            v4.nat = false;
+            v6.nat = false;
+          };
+        };
+      };
+    };
+  };
+
+  testScript = ''
+    start_all()
+
+    host.wait_for_unit("network-online.target")
+    host.wait_for_unit("machines.target")
+    client.wait_for_unit("network-online.target")
+
+    with subtest("Confirm connectivity between host & client (precondition)"):
+        host.succeed("ping -c4 >&2 192.168.1.1")
+        client.succeed("ping -c4 >&2 192.168.1.2")
+        host.succeed("ping -c4 >&2 fd23::1")
+        client.succeed("ping -c4 >&2 fd24::1")
+
+    with subtest("Confirm IPv4 NAT"):
+        host.succeed("systemd-run -M withnat --pty --quiet -- /bin/sh --login -c 'ping -c4 >&2 192.168.1.1'")
+        host.fail("systemd-run -M nonat --pty --quiet -- /bin/sh --login -c 'ping -c4 >&2 192.168.1.1'")
+        host.succeed("systemd-run -M withnat --pty --quiet -- /bin/sh --login -c 'ping -c4 >&2 fd23::1'")
+        host.fail("systemd-run -M nonat --pty --quiet -- /bin/sh --login -c 'ping -c4 >&2 fd23::1'")
+
+    host.shutdown()
+    client.shutdown()
+  '';
+})
