From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/79] nixos/containers-next: implement more advanced networking tests
Date: Tue, 05 Oct 2021 19:46:29 +0000
Message-ID: <140669.patch.fe18e2543a79@nixpkgs.nixlore.dev>
In-Reply-To: <140669@nixpkgs.nixlore.dev>
References: <140669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140669/commits/fe18e2543a79c4b2f2b513f0b031c57275556a61
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change tests various combinations of static & dynamic addressing
and also fixes a bug where `radvd(8)` was errorneously configured for
veth-pairs where it's actually not needed.

This test is also supposed to show how to use `systemd`-configuration to
implement most of the features (for instance there's no custom set of
options to implement MACVLANs) and serves as regression-test for future
`systemd`-updates in NixOS.

Please note that the `ndppd`-hack is only here because QEMU doesn't do
proper IPv6 neighbour resolution. In fact, I left comments whenever some
workarounds were needed for the testing-facility.
---
 nixos/lib/test-driver/test_driver/machine.py  |   9 +
 .../virtualisation/containers-next.nix        |  33 +-
 nixos/tests/containers-next.nix               | 334 +++++++++++++++++-
 3 files changed, 355 insertions(+), 21 deletions(-)

diff --git a/nixos/lib/test-driver/test_driver/machine.py b/nixos/lib/test-driver/test_driver/machine.py
index b3dbe5126fcc..4b0eeb68c165 100644
--- a/nixos/lib/test-driver/test_driver/machine.py
+++ b/nixos/lib/test-driver/test_driver/machine.py
@@ -478,6 +478,15 @@ class Machine:
             )
         return self.execute("systemctl {}".format(q))
 
+    def wait_until_unit_stops(self, unit: str) -> None:
+        def wait_inactive(_: Any) -> bool:
+            info = self.get_unit_info(unit)
+            state = info["ActiveState"]
+            return state == "inactive"
+
+        with self.nested(f"waiting for unit '{unit}' to stop"):
+            retry(wait_inactive)
+
     def require_unit_state(self, unit: str, require_state: str = "active") -> None:
         with self.nested(
             "checking if unit ‘{}’ has reached state '{}'".format(unit, require_state)
diff --git a/nixos/modules/virtualisation/containers-next.nix b/nixos/modules/virtualisation/containers-next.nix
index 6152b3300618..af0f6a625207 100644
--- a/nixos/modules/virtualisation/containers-next.nix
+++ b/nixos/modules/virtualisation/containers-next.nix
@@ -25,6 +25,21 @@ let
       };
     '';
 
+  radvd.enable = "" != stringAsChars (x: if x == " " || x == "\n" then "" else x) radvd.config;
+
+  radvd.config = ''
+    ${concatMapStrings
+      (x: mkRadvdSection "veth" x cfg.${x}.network.v6.addrPool)
+      (filter
+        (n: cfg.${n}.network != null && cfg.${n}.zone == null)
+        (attrNames cfg))
+    }
+    ${concatMapStrings
+      (x: mkRadvdSection "zone" x config.nixos.containers.zones.${x}.v6.addrPool)
+      (attrNames config.nixos.containers.zones)
+    }
+  '';
+
   mkMatchCfg = type: name:
     assert elem type [ "veth" "zone" ]; {
       Name = "${ifacePrefix type}-${name}";
@@ -32,7 +47,7 @@ let
     };
 
   mkNetworkCfg = dhcp: nat: {
-    LinkLocalAddressing = "yes";
+    LinkLocalAddressing = mkDefault "ipv6";
     DHCPServer = yesNo dhcp;
     IPMasquerade = yesNo nat;
     IPForward = "yes";
@@ -137,7 +152,7 @@ let
                 DHCP = "yes";
                 LLDP = "yes";
                 EmitLLDP = "customer-bridge";
-                LinkLocalAddressing = "yes";
+                LinkLocalAddressing = mkDefault "ipv6";
               };
               address = mkIf (cfg.${name}.network != null) (
                 cfg.${name}.network.v4.static.containerPool
@@ -381,19 +396,7 @@ in {
     ]));
 
     services.radvd = {
-      enable = true;
-      config = ''
-        ${concatMapStrings
-          (x: mkRadvdSection "veth" x cfg.${x}.network.v6.addrPool)
-          (filter
-            (n: cfg.${n}.network != null && cfg.${n}.zone == null)
-            (attrNames cfg))
-        }
-        ${concatMapStrings
-          (x: mkRadvdSection "zone" x config.nixos.containers.zones.${x}.v6.addrPool)
-          (attrNames config.nixos.containers.zones)
-        }
-      '';
+      inherit (radvd) config enable;
     };
 
     systemd = {
diff --git a/nixos/tests/containers-next.nix b/nixos/tests/containers-next.nix
index 32d6b50832b9..ebb5f7b4a433 100644
--- a/nixos/tests/containers-next.nix
+++ b/nixos/tests/containers-next.nix
@@ -4,40 +4,362 @@ import ./make-test-python.nix ({ pkgs, lib, ... }: {
     maintainers = [ ma27 ];
   };
 
+  # Just an arbitrary `client'-machine to test the public endpoints
+  # of containers hosted on a different server.
+  nodes.client = { pkgs, ... }: {
+    virtualisation.vlans = [ 1 2 ];
+    boot.consoleLogLevel = 7;
+    environment.systemPackages = [ pkgs.tcpdump pkgs.tmux ];
+    networking.firewall.extraCommands = ''
+      ip46tables -A INPUT -i eth1 -j ACCEPT
+    '';
+    systemd.network.networks."10-eth1" = {
+      matchConfig.Name = "eth1";
+      networkConfig = {
+        IPForward = "yes";
+        IPv6AcceptRA = "yes";
+      };
+      address = [ "fd23::1/64" ];
+      routes = [
+        { routeConfig.Destination = "fd24::1/64"; }
+      ];
+    };
+    systemd.network.networks."10-eth2" = {
+      matchConfig.Name = "eth2";
+      networkConfig = {
+        DHCP = "yes";
+      };
+      address = [ "192.168.2.1/24" ];
+      linkConfig.RequiredForOnline = "no";
+    };
+    networking = {
+      useNetworkd = true;
+      useDHCP = false;
+      interfaces.eth0.useDHCP = true;
+    };
+  };
+
+  # Test environment for MACVLAN functionality.
+  #
+  # Just as it was the case for the existing `nixos-container` implementation, I originally
+  # planned an abstraction here as well, but decided against it for the following
+  # reasons:
+  # * systemd-networkd already provides well-designed abstractions for network configurations
+  #   and a certain degree of declarativity.
+  #
+  # * in case of networkd we'd have to (1) create a host-interface for a MACVLAN (of course)
+  #   and declare it as macvlan interface in the config of the *physical interface itself*.
+  #   This means that we'd need a way to declare this in NixOS which turns out to be non-trivial
+  #   since networkd only uses the first `.network` file (in lexical order) it can find
+  #   so there's a risk that we'd invalidate other configurations with this.
+  #
+  # So to summarize, the abstractions I tried were leaky and IMHO useless. But now that we can
+  # use systemd-nspawn itself for containers (and consider NixOS just a thin abstraction layer),
+  # this isn't a big deal IMHO.
+  nodes.macvlan = { pkgs, lib, ... }: {
+    virtualisation.vlans = [ 2 ];
+    boot.consoleLogLevel = 7;
+    environment.systemPackages = [ pkgs.tcpdump pkgs.tmux ];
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
+    systemd.nspawn.vlandemo.networkConfig.MACVLAN = "eth1";
+    systemd.nspawn.ephvlan.networkConfig.MACVLAN = "eth1";
+    networking = {
+      useNetworkd = true;
+      useDHCP = false;
+      interfaces.eth0.useDHCP = true;
+    };
+    nixos.containers = {
+      instances.vlandemo.config = {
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
+        config.systemd.network = {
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
+  # Demo server which hosts nspawn machines.
   nodes.server = { pkgs, lib, ... }: {
+    virtualisation.vlans = [ 1 ];
+    systemd.services.systemd-networkd.environment.SYSTEMD_LOG_LEVEL = "debug";
+    boot.consoleLogLevel = 7;
+
+    # Local authoritative DNS server. Used to confirm how DNS is handled by nspawn by default.
+    services.bind = {
+      enable = true;
+      extraOptions = "empty-zones-enable no;";
+      listenOnIpv6 = [ "fd24::1" ];
+      cacheNetworks = [ "fd24::/64" ];
+      zones = [
+        { name = ".";
+          master = true;
+          file = pkgs.writeText "root.zone" ''
+            $TTL 3600
+            . IN SOA ns.example.org. admin.example.org. ( 1 3h 1h 1w 1d )
+            . IN NS ns.example.org.
+
+            ns.example.org. IN AAAA fd24::1
+            client.lan. IN AAAA fd23::1
+
+            1.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.4.2.d.f.ip6.arpa. 1h IN PTR ns.example.org.
+          '';
+        }
+      ];
+    };
+
+    # Several nspawn machines to test different things:
+    # * `container0': assign ULA IPv6 address (to demonstrate public addrs) and
+    #   let nginx listen on it.
+    # * `container1': mount needed paths into the VM rather than sharing a full store.
     nixos.containers.instances = {
       container0 = {
-        nixpkgs = builtins.fetchTarball "https://github.com/Ma27/nixpkgs/archive/88661bfb6443d0269fbab35b773ca9b9d469d8ba.tar.gz";
-        network = {
+        network.v6.static = {
+          containerPool = [ "fd24::2/64" ];
+        };
+        network.v6.addrPool = lib.mkForce [];
+        config = { pkgs, ... }: {
+          networking.firewall.allowedTCPPorts = [ 80 ];
+          systemd.services.systemd-networkd.environment.SYSTEMD_LOG_LEVEL = "debug";
+          services.nginx = {
+            enable = true;
+            virtualHosts."localhost" = {
+              listen = [
+                { addr = "[fd24::2]"; port = 80; ssl = false; }
+              ];
+            };
+          };
         };
       };
       container1 = {
         sharedNix = false;
         nixpkgs = ../..;
         zone = "foo";
+        network.v6.addrPool = lib.mkForce [];
+        network.v4.addrPool = lib.mkForce [];
+        network.v4.static.containerPool = [ "10.100.200.10/24" ];
+        network.v4.static.hostAddresses = [ "10.100.200.1/24" ];
         config = { pkgs, ... }: {
-          environment.systemPackages = [ pkgs.hello ];
+          environment.systemPackages = [ pkgs.hello pkgs.nmap pkgs.dnsutils ];
+          systemd.services.systemd-networkd.environment.SYSTEMD_LOG_LEVEL = "debug";
+          systemd.network.networks."20-host0".networkConfig.DNS = "fd24::1";
         };
       };
+      publicnet = {};
+
+      ephemeral = {
+        ephemeral = true;
+        network = {};
+      };
     };
+
+    systemd.nspawn.publicnet.networkConfig.VirtualEthernet = "no";
+
     nixos.containers.zones = {
       foo = {};
     };
+
+    systemd.network.networks."20-ve-container1".networkConfig.DNS = "fd24::1";
+    systemd.network.networks."10-eth1" = {
+      matchConfig.Name = "eth1";
+      address = [ "fd24::1/64" ];
+      networkConfig.IPv6ProxyNDP = "yes";
+      networkConfig = {
+        IPForward = "yes";
+        IPv6AcceptRA = "yes";
+        DNS = "fd24::1";
+      };
+      routes = [
+        { routeConfig.Destination = "fd23::1/64"; }
+      ];
+    };
+
+    # FIXME probably provide a nicer API here
+    systemd.network.networks."20-ve-container0".routes = [
+      { routeConfig.Destination = "fd24::2"; }
+    ];
+
     networking = {
       useNetworkd = true;
       useDHCP = false;
       interfaces.eth0.useDHCP = true;
-      interfaces.eth1.useDHCP = true;
     };
+
+    # `server' is supposed to use `fd24::1/64`. However the test network in QEMU
+    # doesn't take care of neighbour resolution via NDP. To work around this, `server'
+    # proxies NDP traffic of container IPs.
+    services.ndppd = {
+      enable = true;
+      proxies.eth1.rules."fd24::2/128" = {};
+    };
+
     programs.mtr.enable = true;
-    environment.systemPackages = [ pkgs.tcpdump pkgs.tmux ];
+    environment.systemPackages = [ pkgs.tcpdump pkgs.tmux pkgs.dnsutils ];
+
+    # Needed to make sure that the DHCPServer of `systemd-networkd' properly works and
+    # can assign IPv4 addresses to containers.
     time.timeZone = "Europe/Berlin";
-    networking.firewall.allowedUDPPorts = [ 67 68 546 547 ];
+    networking.firewall.allowedUDPPorts = [ 53 67 68 546 547 ];
   };
 
   testScript = ''
     start_all()
 
+    server.wait_for_unit("machines.target")
+    server.wait_for_unit("multi-user.target")
+    server.wait_for_unit("network-online.target")
+
+    client.wait_for_unit("network-online.target")
+    client.wait_for_unit("multi-user.target")
+
+    client.wait_for_unit("systemd-networkd-wait-online.service")
+    macvlan.wait_for_unit("multi-user.target")
+
+    server.wait_for_unit("systemd-nspawn@container0")
+    server.wait_for_unit("systemd-nspawn@ephemeral")
+    server.wait_for_unit("systemd-networkd-wait-online.service")
+
+    with subtest("Static networking"):
+        server.execute("ping fd24::1 -c3 >&2")
+        server.execute("ping fd24::2 -c3 >&2 || true")
+        client.execute("ping fd24::1 -c3 >&2 || true")
+        server.wait_until_succeeds("ping -4 container0 -c3 >&2")
+        server.wait_until_succeeds("ping -6 container0 -c3 >&2")
+
+        server.wait_until_succeeds(
+            "curl -sSf 'http://[fd24::2]' | grep -q 'Welcome to nginx'"
+        )
+
+        client.wait_until_succeeds("ping fd24::2 -c3 >&2")
+        client.succeed("curl -sSf 'http://[fd24::2]' | grep -q 'Welcome to nginx'")
+
+    with subtest("Dynamic networking"):
+        # Test IPv4LL, DHCP & SLAAC addrs reachability.
+        server.wait_until_succeeds("ping -6 -c3 container1 >&2")
+        server.wait_until_succeeds("ping -c3 10.100.200.1 >&2")
+        server.wait_until_succeeds("ping -c3 10.100.200.10 >&2")
+
+        server.wait_until_succeeds("ping -4 -c3 container1 >&2")
+
+        server.succeed("machinectl status container1 | grep '   fd' | xargs ping -c3")
+        server.succeed(
+            "machinectl status ephemeral | grep '192.168' | cut -d: -f2 | xargs ping -c3"
+        )
+
+    with subtest("DNS"):
+        server.succeed("resolvectl query client.lan | grep fd23::1")
+        server.succeed("ping -c3 client.lan >&2")
+        server.succeed(
+            "systemd-run -M container1 --pty --quiet -- /bin/sh --login -c 'resolvectl query client.lan | grep fd23::1' >&2"
+        )
+
+    with subtest("MACVLANs"):
+        macvlan.wait_until_succeeds("ping 192.168.2.2 -c3 >&2")
+        macvlan.wait_until_succeeds("ping 192.168.2.5 -c3 >&2")
+        client.wait_until_succeeds("ping 192.168.2.2 -c3 >&2")
+        client.wait_until_succeeds("ping 192.168.2.5 -c3 >&2")
+
+    with subtest("Ephemeral"):
+        server.wait_until_succeeds("ping ephemeral -4 -c3 >&2")
+        server.wait_until_succeeds("ping ephemeral -6 -c3 >&2")
+        server.fail(
+            "systemd-run -M ephemeral --pty --quiet -- /bin/sh --login -c 'test -e /foo'"
+        )
+
+        server.succeed("machinectl poweroff ephemeral")
+        server.wait_until_unit_stops("systemd-nspawn@ephemeral")
+        server.succeed("machinectl start ephemeral")
+
+        server.wait_until_succeeds("ping ephemeral -6 -c3 >&2")
+
+        macvlan.succeed("ping -c3 192.168.2.9 -c3 >&2")
+        macvlan.succeed("machinectl poweroff ephvlan")
+        macvlan.wait_until_unit_stops("systemd-nspawn@ephvlan")
+        macvlan.succeed("machinectl start ephvlan")
+        macvlan.wait_until_succeeds("ping -c3 192.168.2.9 -c3 >&2")
+
+    with subtest("Public networking"):
+        server.fail("ip a | grep publicnet")
+
+        # In case of no private ethernet the container inherits the networking
+        # from the host.
+        ipdata = server.succeed(
+            "systemd-run -M publicnet --pty --quiet -- /bin/sh --login -c 'ip --json a show eth1 >&2'"
+        )
+
+        import json
+
+        data = json.loads(ipdata)[0]
+        assert any(
+            x["local"] == "fd24::1" for x in data["addr_info"] if x["family"] == "inet6"
+        )
+
+        server.succeed(
+            "systemd-run -M publicnet --pty --quiet -- /bin/sh --login -c 'ping fd23::1 -c3 >&2'"
+        )
+
+    server.succeed("machinectl poweroff container0")
+    server.succeed("machinectl poweroff container1")
+    server.succeed("machinectl poweroff publicnet")
+    server.succeed("machinectl poweroff ephemeral")
+
+    server.wait_until_unit_stops("systemd-nspawn@container0")
+    server.wait_until_unit_stops("systemd-nspawn@container1")
+
+    macvlan.succeed("machinectl poweroff vlandemo")
+    macvlan.succeed("machinectl poweroff ephvlan")
+
+    client.shutdown()
     server.shutdown()
+    macvlan.shutdown()
   '';
 })
