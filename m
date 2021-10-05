From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 55/79] nixos/containers-next-macvlan: init
Date: Tue, 05 Oct 2021 19:47:20 +0000
Message-ID: <140669.patch.d9fdcefacc99@nixpkgs.nixlore.dev>
In-Reply-To: <140669@nixpkgs.nixlore.dev>
References: <140669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140669/commits/d9fdcefacc9976810db25852100cb267ddf7ecb8
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is actually a special test-case on its own, so let's move it out of
containers-next.nix.
---
 nixos/tests/all-tests.nix               |   1 +
 nixos/tests/containers-next-macvlan.nix | 134 ++++++++++++++++++++++++
 nixos/tests/containers-next.nix         | 116 +-------------------
 3 files changed, 136 insertions(+), 115 deletions(-)
 create mode 100644 nixos/tests/containers-next-macvlan.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 673d6daa9354..d4b5c40ee6a7 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -142,6 +142,7 @@ in {
   consul = handleTest ./consul.nix {};
   containers-next = handleTest ./containers-next.nix {};
   containers-next-imperative = handleTest ./containers-next-imperative.nix {};
+  containers-next-macvlan = handleTest ./containers-next-macvlan.nix {};
   containers-migration = handleTest ./containers-migration.nix {};
   containers-config-activation = handleTest ./containers-config-activation.nix {};
   containers-bridge = handleTest ./containers-bridge.nix {};
diff --git a/nixos/tests/containers-next-macvlan.nix b/nixos/tests/containers-next-macvlan.nix
new file mode 100644
index 000000000000..6d9d9f06dc8f
--- /dev/null
+++ b/nixos/tests/containers-next-macvlan.nix
@@ -0,0 +1,134 @@
+# Test environment for MACVLAN functionality.
+#
+# Just as it was the case for the existing `nixos-container` implementation, I originally
+# planned an abstraction here as well, but decided against it for the following
+# reasons:
+# * systemd-networkd already provides well-designed abstractions for network configurations
+#   and a certain degree of declarativity.
+#
+# * in case of networkd we'd have to (1) create a host-interface for a MACVLAN (of course)
+#   and declare it as macvlan interface in the config of the *physical interface itself*.
+#   This means that we'd need a way to declare this in NixOS which turns out to be non-trivial
+#   since networkd only uses the first `.network` file (in lexical order) it can find
+#   so there's a risk that we'd invalidate other configurations with this.
+#
+# So to summarize, the abstractions I tried were leaky and thus useless. But now that we can
+# use systemd-nspawn itself for containers (and consider NixOS just a thin abstraction layer),
+# this isn't a big deal IMHO.
+
+import ./make-test-python.nix ({ pkgs, lib, ... }: {
+  name = "containers-next-macvlan";
+  meta = with pkgs.lib.maintainers; {
+    maintainers = [ ma27 ];
+  };
+
+  nodes.client = { pkgs, ... }: {
+    virtualisation.vlans = [ 2 ];
+    systemd.network.networks."10-eth1" = {
+      matchConfig.Name = "eth1";
+      networkConfig = {
+        DHCP = "yes";
+      };
+      address = [ "192.168.2.1/24" ];
+      linkConfig.RequiredForOnline = "no";
+    };
+  };
+
+  nodes.macvlan = { pkgs, lib, ... }: {
+    virtualisation.vlans = [ 2 ];
+
+    systemd.network.networks."40-eth1" = {
+      matchConfig.Name = "eth1";
+      networkConfig.DHCP = lib.mkForce "yes";
+      dhcpConfig.UseDNS = "no";
+      networkConfig.MACVLAN = "mv-eth1-host";
+      linkConfig.RequiredForOnline = "no";
+      address = lib.mkForce [];
+      addresses = lib.mkForce [];
+    };
+    systemd.network.networks."20-mv-eth1-host" = {
+      matchConfig.Name = "mv-eth1-host";
+      networkConfig.IPForward = "yes";
+      dhcpV4Config.ClientIdentifier = "mac";
+      address = lib.mkForce [
+        "192.168.2.2/24"
+      ];
+    };
+
+    # Even though it's tempting to name this `mv-eth1`, this will actually break
+    # the ability to restart containers and may lead to very bad race conditions: nspawn
+    # creates macvlan interfaces on the host and moves those into the container. Since
+    # those are named `mv-<physif>` (`mv-eth1` in our case), an EEXIST will be returned
+    # in `nspawn-network.c` (see `setup_macvlans`).
+    systemd.network.netdevs."20-mv-eth1-host" = {
+      netdevConfig = {
+        Name = "mv-eth1-host";
+        Kind = "macvlan";
+      };
+      extraConfig = ''
+        [MACVLAN]
+        Mode=bridge
+      '';
+    };
+
+    systemd.nspawn.vlandemo.networkConfig.MACVLAN = "eth1";
+    systemd.nspawn.ephvlan.networkConfig.MACVLAN = "eth1";
+
+    networking = {
+      useNetworkd = true;
+      useDHCP = false;
+      interfaces.eth0.useDHCP = true;
+    };
+
+    nixos.containers = {
+      instances.vlandemo.system-config = {
+        systemd.network = {
+          networks."10-mv-eth1" = {
+            matchConfig.Name = "mv-eth1";
+            address = [ "192.168.2.5/24" ];
+          };
+          netdevs."10-mv-eth1" = {
+            netdevConfig.Name = "mv-eth1";
+            netdevConfig.Kind = "veth";
+          };
+        };
+      };
+      instances.ephvlan = {
+        ephemeral = true;
+        system-config.systemd.network = {
+          networks."10-mv-eth1" = {
+            matchConfig.Name = "mv-eth1";
+            address = [ "192.168.2.9/24" ];
+          };
+          netdevs."10-mv-eth1" = {
+            netdevConfig.Name = "mv-eth1";
+            netdevConfig.Kind = "veth";
+          };
+        };
+      };
+    };
+  };
+
+  testScript = ''
+    start_all()
+
+    macvlan.wait_for_unit("multi-user.target")
+    client.wait_for_unit("network-online.target")
+
+    with subtest("MACVLANs"):
+        macvlan.wait_until_succeeds("ping 192.168.2.2 -c3 >&2")
+        macvlan.wait_until_succeeds("ping 192.168.2.5 -c3 >&2")
+        client.wait_until_succeeds("ping 192.168.2.2 -c3 >&2")
+        client.wait_until_succeeds("ping 192.168.2.5 -c3 >&2")
+
+    with subtest("ephemeral w/ macvlan"):
+        macvlan.succeed("ping -c3 192.168.2.9 -c3 >&2")
+        macvlan.succeed("machinectl poweroff ephvlan")
+        macvlan.wait_until_unit_stops("systemd-nspawn@ephvlan")
+        macvlan.succeed("machinectl start ephvlan")
+        macvlan.wait_until_succeeds("ping -c3 192.168.2.9 -c3 >&2")
+
+    macvlan.succeed("machinectl poweroff vlandemo")
+    macvlan.succeed("machinectl poweroff ephvlan")
+  '';
+})
diff --git a/nixos/tests/containers-next.nix b/nixos/tests/containers-next.nix
index 9885bcf54699..e709d85b57df 100644
--- a/nixos/tests/containers-next.nix
+++ b/nixos/tests/containers-next.nix
@@ -10,7 +10,7 @@ in {
   # Just an arbitrary `client'-machine to test the public endpoints
   # of containers hosted on a different server.
   nodes.client = { pkgs, ... }: {
-    virtualisation.vlans = [ 1 2 ];
+    virtualisation.vlans = [ 1 ];
     boot.consoleLogLevel = 7;
     environment.systemPackages = [ pkgs.tcpdump pkgs.tmux ];
     networking.firewall.extraCommands = ''
@@ -27,108 +27,11 @@ in {
         { routeConfig.Destination = "fd24::1/64"; }
       ];
     };
-    systemd.network.networks."10-eth2" = {
-      matchConfig.Name = "eth2";
-      networkConfig = {
-        DHCP = "yes";
-      };
-      address = [ "192.168.2.1/24" ];
-      linkConfig.RequiredForOnline = "no";
-    };
-    networking = {
-      useNetworkd = true;
-      useDHCP = false;
-      interfaces.eth0.useDHCP = true;
-    };
-  };
-
-  # Test environment for MACVLAN functionality.
-  #
-  # Just as it was the case for the existing `nixos-container` implementation, I originally
-  # planned an abstraction here as well, but decided against it for the following
-  # reasons:
-  # * systemd-networkd already provides well-designed abstractions for network configurations
-  #   and a certain degree of declarativity.
-  #
-  # * in case of networkd we'd have to (1) create a host-interface for a MACVLAN (of course)
-  #   and declare it as macvlan interface in the config of the *physical interface itself*.
-  #   This means that we'd need a way to declare this in NixOS which turns out to be non-trivial
-  #   since networkd only uses the first `.network` file (in lexical order) it can find
-  #   so there's a risk that we'd invalidate other configurations with this.
-  #
-  # So to summarize, the abstractions I tried were leaky and IMHO useless. But now that we can
-  # use systemd-nspawn itself for containers (and consider NixOS just a thin abstraction layer),
-  # this isn't a big deal IMHO.
-  nodes.macvlan = { pkgs, lib, ... }: {
-    virtualisation.vlans = [ 2 ];
-    boot.consoleLogLevel = 7;
-    environment.systemPackages = [ pkgs.tcpdump pkgs.tmux ];
-    systemd.network.networks."40-eth1" = {
-      matchConfig.Name = "eth1";
-      networkConfig.DHCP = lib.mkForce "yes";
-      dhcpConfig.UseDNS = "no";
-      networkConfig.MACVLAN = "mv-eth1-host";
-      linkConfig.RequiredForOnline = "no";
-      address = lib.mkForce [];
-      addresses = lib.mkForce [];
-    };
-    systemd.network.networks."20-mv-eth1-host" = {
-      matchConfig.Name = "mv-eth1-host";
-      networkConfig.IPForward = "yes";
-      dhcpV4Config.ClientIdentifier = "mac";
-      address = lib.mkForce [
-        "192.168.2.2/24"
-      ];
-    };
-    # Even though it's tempting to name this `mv-eth1`, this will actually break
-    # the ability to restart containers and may lead to very bad race conditions: nspawn
-    # creates macvlan interfaces on the host and moves those into the container. Since
-    # those are named `mv-<physif>` (`mv-eth1` in our case), an EEXIST will be returned
-    # in `nspawn-network.c` (see `setup_macvlans`).
-    systemd.network.netdevs."20-mv-eth1-host" = {
-      netdevConfig = {
-        Name = "mv-eth1-host";
-        Kind = "macvlan";
-      };
-      extraConfig = ''
-        [MACVLAN]
-        Mode=bridge
-      '';
-    };
-    systemd.nspawn.vlandemo.networkConfig.MACVLAN = "eth1";
-    systemd.nspawn.ephvlan.networkConfig.MACVLAN = "eth1";
     networking = {
       useNetworkd = true;
       useDHCP = false;
       interfaces.eth0.useDHCP = true;
     };
-    nixos.containers = {
-      instances.vlandemo.system-config = {
-        systemd.network = {
-          networks."10-mv-eth1" = {
-            matchConfig.Name = "mv-eth1";
-            address = [ "192.168.2.5/24" ];
-          };
-          netdevs."10-mv-eth1" = {
-            netdevConfig.Name = "mv-eth1";
-            netdevConfig.Kind = "veth";
-          };
-        };
-      };
-      instances.ephvlan = {
-        ephemeral = true;
-        system-config.systemd.network = {
-          networks."10-mv-eth1" = {
-            matchConfig.Name = "mv-eth1";
-            address = [ "192.168.2.9/24" ];
-          };
-          netdevs."10-mv-eth1" = {
-            netdevConfig.Name = "mv-eth1";
-            netdevConfig.Kind = "veth";
-          };
-        };
-      };
-    };
   };
 
   # Demo server which hosts nspawn machines.
@@ -295,7 +198,6 @@ in {
     client.wait_for_unit("multi-user.target")
 
     client.wait_for_unit("systemd-networkd-wait-online.service")
-    macvlan.wait_for_unit("multi-user.target")
 
     server.wait_for_unit("systemd-nspawn@container0")
     server.wait_for_unit("systemd-nspawn@ephemeral")
@@ -356,12 +258,6 @@ in {
             "systemd-run -M container2 --pty --quiet /bin/sh --login -c 'resolvectl query container2 | grep 127.0.0.2' >&2"
         )
 
-    with subtest("MACVLANs"):
-        macvlan.wait_until_succeeds("ping 192.168.2.2 -c3 >&2")
-        macvlan.wait_until_succeeds("ping 192.168.2.5 -c3 >&2")
-        client.wait_until_succeeds("ping 192.168.2.2 -c3 >&2")
-        client.wait_until_succeeds("ping 192.168.2.5 -c3 >&2")
-
     with subtest("Ephemeral"):
         server.wait_until_succeeds("ping ephemeral -4 -c3 >&2")
         server.wait_until_succeeds("ping ephemeral -6 -c3 >&2")
@@ -375,12 +271,6 @@ in {
 
         server.wait_until_succeeds("ping ephemeral -6 -c3 >&2")
 
-        macvlan.succeed("ping -c3 192.168.2.9 -c3 >&2")
-        macvlan.succeed("machinectl poweroff ephvlan")
-        macvlan.wait_until_unit_stops("systemd-nspawn@ephvlan")
-        macvlan.succeed("machinectl start ephvlan")
-        macvlan.wait_until_succeeds("ping -c3 192.168.2.9 -c3 >&2")
-
     with subtest("Public networking"):
         server.fail("ip a | grep publicnet")
 
@@ -419,11 +309,7 @@ in {
     server.wait_until_unit_stops("systemd-nspawn@container0")
     server.wait_until_unit_stops("systemd-nspawn@container1")
 
-    macvlan.succeed("machinectl poweroff vlandemo")
-    macvlan.succeed("machinectl poweroff ephvlan")
-
     client.shutdown()
     server.shutdown()
-    macvlan.shutdown()
   '';
 })
