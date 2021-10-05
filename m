From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 74/79] nixos/containers-next: simplify / refactor tests
Date: Tue, 05 Oct 2021 19:47:39 +0000
Message-ID: <140669.patch.71d3cd8e233a@nixpkgs.nixlore.dev>
In-Reply-To: <140669@nixpkgs.nixlore.dev>
References: <140669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140669/commits/71d3cd8e233a7fad4b6ac1a032387325953e163d
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Regroup configs by context for better readability.
* Remove a few unneeded things.
* Simplify expressions where appropriate.
* Use specialisations rather than multiple VM declarations for switch
  tests.
---
 nixos/tests/containers-next/basic.nix         | 196 +++++------
 .../containers-next/config-activation.nix     | 176 +++++-----
 nixos/tests/containers-next/macvlan.nix       |  49 +--
 nixos/tests/containers-next/migration.nix     | 319 +++++++++---------
 nixos/tests/containers-next/nat.nix           |  52 ++-
 5 files changed, 375 insertions(+), 417 deletions(-)

diff --git a/nixos/tests/containers-next/basic.nix b/nixos/tests/containers-next/basic.nix
index 47c0d5440d59..0f635e74cc00 100644
--- a/nixos/tests/containers-next/basic.nix
+++ b/nixos/tests/containers-next/basic.nix
@@ -11,30 +11,41 @@ in {
   # of containers hosted on a different server.
   nodes.client = { pkgs, ... }: {
     virtualisation.vlans = [ 1 ];
+    networking.useNetworkd = true;
     networking.firewall.extraCommands = ''
       ip46tables -A INPUT -i eth1 -j ACCEPT
     '';
     systemd.network.networks."10-eth1" = {
       matchConfig.Name = "eth1";
-      networkConfig = {
-        IPForward = "yes";
-        IPv6AcceptRA = "yes";
-      };
       address = [ "fd23::1/64" ];
       routes = [
         { routeConfig.Destination = "fd24::1/64"; }
       ];
     };
-    networking = {
-      useNetworkd = true;
-      useDHCP = false;
-      interfaces.eth0.useDHCP = true;
-    };
   };
 
   # Demo server which hosts nspawn machines.
   nodes.server = { pkgs, lib, config, ... }: {
+    ### Basic networking parts to get the setup up and running
+
     virtualisation.vlans = [ 1 ];
+    networking = {
+      firewall.allowedTCPPorts = [ 80 ];
+      useNetworkd = true;
+    };
+
+    # `server' is supposed to use `fd24::1/64`. However the test network in QEMU
+    # doesn't take care of neighbour resolution via NDP. To work around this, `server'
+    # proxies NDP traffic of container IPs.
+    services.ndppd = {
+      enable = true;
+      proxies.eth1.rules."fd24::2/64" = {};
+    };
+
+    # Needed to make sure that the DHCPServer of `systemd-networkd' properly works and
+    # can assign IPv4 addresses to containers.
+    time.timeZone = "Europe/Berlin";
+    networking.firewall.allowedUDPPorts = [ 53 67 68 546 547 ];
 
     # Local authoritative DNS server. Used to confirm how DNS is handled by nspawn by default.
     services.bind = {
@@ -60,8 +71,7 @@ in {
       ];
     };
 
-    networking.firewall.allowedTCPPorts = [ 80 ];
-
+    # Reverse-proxy to expose the contents of container0:80
     services.nginx = {
       enable = true;
       virtualHosts."localhost" = {
@@ -69,89 +79,12 @@ in {
       };
     };
 
-    # Several nspawn machines to test different things:
-    # * `container0': assign ULA IPv6 address (to demonstrate public addrs) and
-    #   let nginx listen on it.
-    # * `container1': mount needed paths into the VM rather than sharing a full store.
-    nixos.containers.instances = {
-      container0 = {
-        network.v6.static = {
-          containerPool = [ "fd24::2/64" ];
-          hostAddresses = [
-            "fd24::3/64"
-          ];
-        };
-        network.v6.addrPool = lib.mkForce [];
-        credentials = [
-          {
-            id = "snens";
-            path = "${pkgs.writeText "totallysecret" "abc"}";
-          }
-        ];
-        system-config = { pkgs, ... }: {
-          networking.firewall.allowedTCPPorts = [ 80 ];
-          systemd.services.systemd-networkd.environment.SYSTEMD_LOG_LEVEL = "debug";
-          services.openssh.enable = true;
-          users.users.root.openssh.authorizedKeys.keys = [
-            snakeOilPublicKey
-          ];
-          services.nginx = {
-            enable = true;
-            virtualHosts."localhost" = {
-              listen = [
-                { addr = "[fd24::2]"; port = 80; ssl = false; }
-              ];
-            };
-          };
-        };
-      };
-      container1 = {
-        sharedNix = false;
-        activation.strategy = "restart";
-        nixpkgs = ../../..;
-        zone = "foo";
-        network.v6.addrPool = lib.mkForce [];
-        network.v4.addrPool = lib.mkForce [];
-        network.v4.static.containerPool = [ "10.100.200.10/24" ];
-        system-config = { pkgs, ... }: {
-          environment.systemPackages = [ pkgs.hello pkgs.nmap pkgs.dnsutils ];
-          systemd.services.systemd-networkd.environment.SYSTEMD_LOG_LEVEL = "debug";
-          systemd.network.networks."20-host0".networkConfig.DNS = "fd24::1";
-        };
-      };
-      container2 = {
-        zone = "foo";
-        network.v6.addrPool = lib.mkForce [];
-        network.v4.addrPool = lib.mkForce [];
-        network.v4.static.containerPool = [ "10.100.200.11/24" ];
-      };
-      publicnet = {};
-
-      ephemeral = {
-        ephemeral = true;
-        network = {};
-      };
-    };
-
-    environment.etc."container-exposed-nginx-hosts".text = with lib;
-      concatStringsSep " " (attrNames config.nixos.containers.instances.container0.system-config.config.services.nginx.virtualHosts);
-
-    systemd.nspawn.container2.execConfig.ResolvConf = "bind-host";
-
-    systemd.nspawn.publicnet.networkConfig.VirtualEthernet = "no";
-
-    nixos.containers.zones = {
-      foo.hostAddresses = [ "10.100.200.1/24" ];
-    };
-
-    systemd.network.networks."20-ve-container1".networkConfig.DNS = "fd24::1";
+    # IPv4/IPv6 connectivity in the test network
     systemd.network.networks."10-eth1" = {
       matchConfig.Name = "eth1";
       address = [ "fd24::1/64" ];
-      networkConfig.IPv6ProxyNDP = "yes";
       networkConfig = {
         IPForward = "yes";
-        IPv6AcceptRA = "yes";
         DNS = "fd24::1";
       };
       routes = [
@@ -159,30 +92,85 @@ in {
       ];
     };
 
+    ### Eval test to make sure that we can query options of containers during evaluation
+
+    environment.etc."container-exposed-nginx-hosts".text = with lib;
+      concatStringsSep " "
+        (attrNames config.nixos.containers.instances.container0.system-config.config.services.nginx.virtualHosts);
+
+    ### Test containers + corresponding zones
+
+    # container0: use ULA IPv6 addr and let nginx listen to it. Used
+    #  to demonstrate that containers can serve to the outer network.
     systemd.network.networks."20-ve-container0".routes = [
       { routeConfig.Destination = "fd24::2"; }
     ];
+    nixos.containers.instances.container0 = {
+      network.v6.static = {
+        containerPool = [ "fd24::2/64" ];
+        hostAddresses = [ "fd24::3/64" ];
+      };
+      network.v6.addrPool = lib.mkForce [];
+      credentials = [
+        { id = "snens";
+          path = "${pkgs.writeText "totallysecret" "abc"}";
+        }
+      ];
+      system-config = { pkgs, ... }: {
+        networking.firewall.allowedTCPPorts = [ 80 ];
+        systemd.services.systemd-networkd.environment.SYSTEMD_LOG_LEVEL = "debug";
+        services.openssh.enable = true;
+        users.users.root.openssh.authorizedKeys.keys = [
+          snakeOilPublicKey
+        ];
+        services.nginx = {
+          enable = true;
+          virtualHosts."localhost" = {
+            listen = [
+              { addr = "[fd24::2]"; port = 80; ssl = false; }
+            ];
+          };
+        };
+      };
+    };
 
-    networking = {
-      useNetworkd = true;
-      useDHCP = false;
-      interfaces.eth0.useDHCP = true;
+    # container1: mount only needed store-paths into the container rather than sharing the full store
+    #  and to test DNS from the host network.
+    systemd.network.networks."20-ve-container1".networkConfig.DNS = "fd24::1";
+    nixos.containers.instances.container1 = {
+      sharedNix = false;
+      activation.strategy = "restart";
+      nixpkgs = ../../..;
+      zone = "foo";
+      network.v6.addrPool = lib.mkForce [];
+      network.v4.addrPool = lib.mkForce [];
+      network.v4.static.containerPool = [ "10.100.200.10/24" ];
+      system-config = { pkgs, ... }: {
+        environment.systemPackages = [ pkgs.hello pkgs.nmap pkgs.dnsutils ];
+        systemd.services.systemd-networkd.environment.SYSTEMD_LOG_LEVEL = "debug";
+        systemd.network.networks."20-host0".networkConfig.DNS = "fd24::1";
+      };
     };
 
-    # `server' is supposed to use `fd24::1/64`. However the test network in QEMU
-    # doesn't take care of neighbour resolution via NDP. To work around this, `server'
-    # proxies NDP traffic of container IPs.
-    services.ndppd = {
-      enable = true;
-      proxies.eth1.rules."fd24::2/64" = {};
+    # container2: to test virtual zones and special resolv.conf behavior.
+    nixos.containers.zones.foo.hostAddresses = [ "10.100.200.1/24" ];
+    systemd.nspawn.container2.execConfig.ResolvConf = "bind-host";
+    nixos.containers.instances.container2 = {
+      zone = "foo";
+      network.v6.addrPool = lib.mkForce [];
+      network.v4.addrPool = lib.mkForce [];
+      network.v4.static.containerPool = [ "10.100.200.11/24" ];
     };
 
-    programs.mtr.enable = true;
+    # publicnet: share the network with the host entirely, i.e. no new namespace.
+    nixos.containers.instances.publicnet = {};
+    systemd.nspawn.publicnet.networkConfig.VirtualEthernet = "no";
 
-    # Needed to make sure that the DHCPServer of `systemd-networkd' properly works and
-    # can assign IPv4 addresses to containers.
-    time.timeZone = "Europe/Berlin";
-    networking.firewall.allowedUDPPorts = [ 53 67 68 546 547 ];
+    # ephemeral: containers with state cleared after a reboot.
+    nixos.containers.instances.ephemeral = {
+      ephemeral = true;
+      network = {};
+    };
   };
 
   testScript = ''
diff --git a/nixos/tests/containers-next/config-activation.nix b/nixos/tests/containers-next/config-activation.nix
index d640aba6aa92..780d734deadb 100644
--- a/nixos/tests/containers-next/config-activation.nix
+++ b/nixos/tests/containers-next/config-activation.nix
@@ -1,44 +1,48 @@
 import ../make-test-python.nix ({ pkgs, lib, ... }: let
   instances.dynamic = {
     activation.strategy = "dynamic";
-    network.v4.static.containerPool = [ "10.231.136.2/24" ];
-    network.v4.static.hostAddresses = [ "10.231.136.1/24" ];
+    network.v4.static = {
+      containerPool = [ "10.231.136.2/24" ];
+      hostAddresses = [ "10.231.136.1/24" ];
+    };
   };
 
   instances.teststop = {
-    network.v4.static.containerPool = [ "10.231.137.2/24" ];
-    network.v4.static.hostAddresses = [ "10.231.137.1/24" ];
+    network.v4.static = {
+      containerPool = [ "10.231.137.2/24" ];
+      hostAddresses = [ "10.231.137.1/24" ];
+    };
   };
 
   instances.restart = {
     activation.strategy = "restart";
-    network.v4.static.containerPool = [ "10.231.138.2/24" ];
-    network.v4.static.hostAddresses = [ "10.231.138.1/24" ];
+    network.v4.static = {
+      containerPool = [ "10.231.138.2/24" ];
+      hostAddresses = [ "10.231.138.1/24" ];
+    };
   };
 
   instances.reload = {
     activation.strategy = "reload";
-    network.v4.static.containerPool = [ "10.231.139.2/24" ];
-    network.v4.static.hostAddresses = [ "10.231.139.1/24" ];
+    network.v4.static = {
+      containerPool = [ "10.231.139.2/24" ];
+      hostAddresses = [ "10.231.139.1/24" ];
+    };
   };
 
   instances.none = {
     activation.strategy = "none";
-    network.v4.static.containerPool = [ "10.231.140.2/24" ];
-    network.v4.static.hostAddresses = [ "10.231.140.1/24" ];
+    network.v4.static = {
+      containerPool = [ "10.231.140.2/24" ];
+      hostAddresses = [ "10.231.140.1/24" ];
+    };
   };
 
   instances.dynamic2 = {
     activation.strategy = "dynamic";
-    network.v4.static.containerPool = [ "10.231.141.2/24" ];
-    network.v4.static.hostAddresses = [ "10.231.141.1/24" ];
-  };
-
-  testvm = { ... }: {
-    networking = {
-      useDHCP = false;
-      useNetworkd = true;
-      interfaces.eth0.useDHCP = true;
+    network.v4.static = {
+      containerPool = [ "10.231.141.2/24" ];
+      hostAddresses = [ "10.231.141.1/24" ];
     };
   };
 in {
@@ -47,84 +51,90 @@ in {
     maintainers = [ ma27 ];
   };
 
-  nodes = rec {
-    base = { ... }: {
-      imports = [ testvm ];
-      nixos.containers = { inherit instances; };
-    };
-    configchange = { lib, pkgs, ... }: {
-      imports = [ testvm ];
-      nixos.containers.instances = lib.mkMerge [
-        (lib.filterAttrs (name: lib.const (name != "teststop")) instances)
-        {
-          dynamic.system-config = {
-            services.nginx = {
-              enable = true;
-              virtualHosts."localhost" = {
-                listen = [
-                  { addr = "10.231.136.2"; port = 80; ssl = false; }
-                ];
+  nodes = {
+    machine = { ... }: {
+      networking = {
+        useDHCP = false;
+        useNetworkd = true;
+        interfaces.eth0.useDHCP = true;
+      };
+
+      nixos.containers = lib.mkDefault { inherit instances; };
+
+      specialisation = rec {
+        configchange.configuration = { lib, pkgs, ... }: {
+          nixos.containers.instances = lib.mkMerge [
+            (lib.filterAttrs (name: lib.const (name != "teststop")) instances)
+            {
+              dynamic.system-config = {
+                services.nginx = {
+                  enable = true;
+                  virtualHosts."localhost" = {
+                    listen = [
+                      { addr = "10.231.136.2"; port = 80; ssl = false; }
+                    ];
+                  };
+                };
+                networking.firewall.allowedTCPPorts = [ 80 ];
               };
-            };
-            networking.firewall.allowedTCPPorts = [ 80 ];
-          };
-        }
-        {
-          dynamic2.system-config = {
-            services.nginx.enable = true;
-          };
-        }
-      ];
+            }
+            {
+              dynamic2.system-config = {
+                services.nginx.enable = true;
+              };
+            }
+          ];
 
-      systemd.nspawn.restart.filesConfig.BindReadOnly = [ "/etc:/foo" ];
-      systemd.nspawn.reload.filesConfig.BindReadOnly = [ "/etc:/foo" ];
-    };
-    configchange2 = {
-      imports = [ configchange ];
-      systemd.nspawn.dynamic.filesConfig.BindReadOnly = [ "/etc:/foo" ];
-      nixos.containers.instances = {
-        new = {
-          network.v4.static.containerPool = [ "10.231.150.2/24" ];
-          network.v4.static.hostAddresses = [ "10.231.150.1/24" ];
+          systemd.nspawn.restart.filesConfig.BindReadOnly = [ "/etc:/foo" ];
+          systemd.nspawn.reload.filesConfig.BindReadOnly = [ "/etc:/foo" ];
         };
-        restart = {
-          network.v4.static.containerPool = [ "10.231.151.2/24" ];
-          network.v4.static.hostAddresses = [ "10.231.151.1/24" ];
+        configchange2.configuration = { lib, pkgs, ... }: {
+          imports = [ configchange.configuration ];
+          systemd.nspawn.dynamic.filesConfig.BindReadOnly = [ "/etc:/foo" ];
+          nixos.containers.instances = {
+            new = {
+              network.v4.static.containerPool = [ "10.231.150.2/24" ];
+              network.v4.static.hostAddresses = [ "10.231.150.1/24" ];
+            };
+            restart = {
+              network.v4.static.containerPool = [ "10.231.151.2/24" ];
+              network.v4.static.hostAddresses = [ "10.231.151.1/24" ];
+            };
+          };
         };
       };
     };
   };
 
   testScript = { nodes, ... }: let
-    change = nodes.configchange.config.system.build.toplevel;
-    change2 = nodes.configchange2.config.system.build.toplevel;
+    switchTo = sp: "${nodes.machine.config.system.build.toplevel}/specialisation/${sp}/bin/switch-to-configuration test";
   in ''
     from typing import Dict, List
-    base.start()
-    base.wait_for_unit("network.target")
-    base.wait_for_unit("machines.target")
+    machine.start()
+    machine.wait_for_unit("network.target")
+    machine.wait_for_unit("machines.target")
 
     with subtest("Initial state"):
-        available = base.succeed("machinectl")
+        available = machine.succeed("machinectl")
         for i in ['dynamic', 'teststop', 'restart', 'reload']:
             assert i in available, f"Expected machine {i} in `machinectl output!"
 
         for j in range(136, 142):
-            base.wait_until_succeeds(f"ping -c3 10.231.{str(j)}.2 >&2")
+            machine.wait_until_succeeds(f"ping -c3 10.231.{str(j)}.2 >&2")
 
-        base.fail("curl 10.231.136.2 -sSf --connect-timeout 10")
+        machine.fail("curl 10.231.136.2 -sSf --connect-timeout 10")
 
         for m in ['reload', 'restart']:
-            base.fail(
+            machine.fail(
                 f"systemd-run -M {m} --pty --quiet -- /bin/sh --login -c 'test -e /foo/systemd'"
             )
 
     with subtest("Activate changes"):
-        base.succeed("machinectl stop dynamic2")
-        act_output = base.succeed(
-            "${change}/bin/switch-to-configuration test 2>&1 | tee /dev/stderr"
+        machine.succeed("machinectl stop dynamic2")
+        act_output = machine.succeed(
+            "${switchTo "configchange"} 2>&1 | tee /dev/stderr"
         ).split('\n')
-        base.succeed("sleep 10")
+        machine.succeed("sleep 10")
 
         units: Dict[str, List[str]] = {}
         for state in ['stopping', 'starting', 'restarting', 'reloading']:
@@ -154,32 +164,32 @@ in {
         assert "systemd-nspawn@none.service" not in act_output
 
     with subtest("Check for successful activation"):
-        base.wait_until_succeeds("curl 10.231.136.2 -sSf --connect-timeout 10")
-        base.fail("ping -c3 10.231.137.2 -c3")
+        machine.wait_until_succeeds("curl 10.231.136.2 -sSf --connect-timeout 10")
+        machine.fail("ping -c3 10.231.137.2 -c3")
 
-        base.wait_until_succeeds("ping -c3 10.231.138.2 >&2")
-        base.succeed(
+        machine.wait_until_succeeds("ping -c3 10.231.138.2 >&2")
+        machine.succeed(
             "systemd-run -M restart --pty --quiet -- /bin/sh --login -c 'test -e /foo/systemd'"
         )
 
         # A reload is forced for this machine, but a reload doesn't refresh bind mounts.
-        base.fail(
+        machine.fail(
             "systemd-run -M reload --pty --quiet -- /bin/sh --login -c 'test -e /foo/systemd'"
         )
 
     with subtest("More changes"):
-        base.succeed(
-            "${change2}/bin/switch-to-configuration test 2>&1 | tee /dev/stderr"
+        machine.succeed(
+            "${switchTo "configchange2"} 2>&1 | tee /dev/stderr"
         )
 
-        base.wait_until_succeeds("ping -c3 10.231.136.2 >&2")
+        machine.wait_until_succeeds("ping -c3 10.231.136.2 >&2")
 
-        base.succeed(
+        machine.succeed(
             "systemd-run -M dynamic --pty --quiet -- /bin/sh --login -c 'test -e /foo/systemd'"
         )
 
-        base.wait_until_succeeds("ping -c3 10.231.150.2 >&2")
+        machine.wait_until_succeeds("ping -c3 10.231.150.2 >&2")
 
-    base.shutdown()
+    machine.shutdown()
   '';
 })
diff --git a/nixos/tests/containers-next/macvlan.nix b/nixos/tests/containers-next/macvlan.nix
index bdf4d1450af9..fb5b5c3886c9 100644
--- a/nixos/tests/containers-next/macvlan.nix
+++ b/nixos/tests/containers-next/macvlan.nix
@@ -18,34 +18,32 @@
 
 import ../make-test-python.nix ({ pkgs, lib, ... }: {
   name = "containers-next-macvlan";
-  meta = with pkgs.lib.maintainers; {
+  meta = with lib.maintainers; {
     maintainers = [ ma27 ];
   };
 
   nodes.client = { pkgs, ... }: {
     virtualisation.vlans = [ 2 ];
-    systemd.network.networks."10-eth1" = {
-      matchConfig.Name = "eth1";
-      networkConfig = {
-        DHCP = "yes";
-      };
-      address = [ "192.168.2.1/24" ];
-      linkConfig.RequiredForOnline = "no";
-    };
   };
 
   nodes.macvlan = { pkgs, lib, ... }: {
+    networking.useNetworkd = true;
     virtualisation.vlans = [ 2 ];
 
     systemd.network.networks."40-eth1" = {
       matchConfig.Name = "eth1";
       networkConfig.DHCP = lib.mkForce "yes";
-      dhcpConfig.UseDNS = "no";
       networkConfig.MACVLAN = "mv-eth1-host";
       linkConfig.RequiredForOnline = "no";
       address = lib.mkForce [];
       addresses = lib.mkForce [];
     };
+
+    # Even though it's tempting to name this `mv-eth1`, this will actually break
+    # the ability to restart containers and may lead to very bad race conditions: nspawn
+    # creates macvlan interfaces on the host and moves those into the container. Since
+    # those are named `mv-<physif>` (`mv-eth1` in our case), an EEXIST will be returned
+    # in `nspawn-network.c` (see `setup_macvlans`).
     systemd.network.networks."20-mv-eth1-host" = {
       matchConfig.Name = "mv-eth1-host";
       networkConfig.IPForward = "yes";
@@ -54,12 +52,6 @@ import ../make-test-python.nix ({ pkgs, lib, ... }: {
         "192.168.2.2/24"
       ];
     };
-
-    # Even though it's tempting to name this `mv-eth1`, this will actually break
-    # the ability to restart containers and may lead to very bad race conditions: nspawn
-    # creates macvlan interfaces on the host and moves those into the container. Since
-    # those are named `mv-<physif>` (`mv-eth1` in our case), an EEXIST will be returned
-    # in `nspawn-network.c` (see `setup_macvlans`).
     systemd.network.netdevs."20-mv-eth1-host" = {
       netdevConfig = {
         Name = "mv-eth1-host";
@@ -74,18 +66,12 @@ import ../make-test-python.nix ({ pkgs, lib, ... }: {
     systemd.nspawn.vlandemo.networkConfig.MACVLAN = "eth1";
     systemd.nspawn.ephvlan.networkConfig.MACVLAN = "eth1";
 
-    networking = {
-      useNetworkd = true;
-      useDHCP = false;
-      interfaces.eth0.useDHCP = true;
-    };
-
-    nixos.containers = {
-      instances.vlandemo.system-config = {
+    nixos.containers = let
+      mkNetworkCfg = index: {
         systemd.network = {
           networks."10-mv-eth1" = {
             matchConfig.Name = "mv-eth1";
-            address = [ "192.168.2.5/24" ];
+            address = [ "192.168.2.${toString index}/24" ];
           };
           netdevs."10-mv-eth1" = {
             netdevConfig.Name = "mv-eth1";
@@ -93,18 +79,11 @@ import ../make-test-python.nix ({ pkgs, lib, ... }: {
           };
         };
       };
+    in {
+      instances.vlandemo.system-config = mkNetworkCfg 5;
       instances.ephvlan = {
         ephemeral = true;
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
+        system-config = mkNetworkCfg 9;
       };
     };
   };
diff --git a/nixos/tests/containers-next/migration.nix b/nixos/tests/containers-next/migration.nix
index 39510e13bd5c..2b1ef652d9f2 100644
--- a/nixos/tests/containers-next/migration.nix
+++ b/nixos/tests/containers-next/migration.nix
@@ -3,149 +3,146 @@ import ../make-test-python.nix ({ pkgs, lib, ... }: let
   containerIP = "192.168.1.5";
   clientIP = "192.168.1.23";
 
-  base = { lib, ... }: {
-    networking.primaryIPAddress = lib.mkForce hostIP;
-
-    # Switching network stacks entirely isn't really possible. So just reboot
-    # (to simulate the update, a bootloader which boots into the new config is needed).
-    virtualisation.useBootLoader = true;
-    virtualisation.persistBootDevice = true;
-    boot.loader = {
-      efi.canTouchEfiVariables = false;
-      grub = {
-        enable = true;
-        version = 2;
-        efiInstallAsRemovable = true;
-        efiSupport = true;
-        device = "nodev";
+  legacy = { pkgs, ... }: {
+    networking.macvlans.mv-eth1-host = {
+      interface = "eth1";
+      mode = "bridge";
+    };
+    networking.interfaces.eth1.ipv4.addresses = lib.mkForce [];
+    networking.interfaces.mv-eth1-host = {
+      ipv4.addresses = [ { address = "${hostIP}"; prefixLength = 24; } ];
+    };
+    containers.test1 = {
+      macvlans = [ "eth1" ];
+
+      config = {
+        networking.interfaces.mv-eth1 = {
+          ipv4.addresses = [ { address = containerIP; prefixLength = 24; } ];
+        };
+        services.nginx = {
+          enable = true;
+          virtualHosts."localhost" = {
+            listen = [
+              { addr = "${containerIP}"; port = 80; ssl = false; }
+            ];
+          };
+        };
+        networking.firewall.allowedTCPPorts = [ 80 ];
       };
     };
+    containers.test2 = {
+      privateNetwork = true;
+      hostAddress = "10.231.136.1";
+      localAddress = "10.231.136.2";
+      config = {};
+    };
   };
-in {
-  name = "containers-migration";
-  meta = with pkgs.lib.maintainers; {
-    maintainers = [ ma27 ];
-  };
-
-  nodes = {
-    legacy = { pkgs, ... }: {
-      imports = [ base ];
+  networkd = { pkgs, ... }: {
+    networking = {
+      useNetworkd = true;
+      useDHCP = false;
+      interfaces.eth0.useDHCP = true;
+    };
 
-      networking.macvlans.mv-eth1-host = {
-        interface = "eth1";
-        mode = "bridge";
-      };
+    # Also check if old containers can co-exist
+    containers.test3 = {
+      privateNetwork = true;
+      hostAddress = "10.232.13.1";
+      localAddress = "10.232.13.2";
+      config = {};
+    };
 
-      networking.interfaces.eth1.ipv4.addresses = lib.mkForce [];
-      networking.interfaces.mv-eth1-host = {
-        ipv4.addresses = [ { address = "${hostIP}"; prefixLength = 24; } ];
+    # Corresponding networkd config for macvlans
+    systemd.nspawn.test1.networkConfig.MACVLAN = "eth1";
+    systemd.network.networks."40-eth0".linkConfig.RequiredForOnline = "no";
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
+      linkConfig.RequiredForOnline = "no";
+      address = lib.mkForce [
+        "${hostIP}/24"
+      ];
+    };
+    systemd.network.netdevs."20-mv-eth1-host" = {
+      netdevConfig = {
+        Name = "mv-eth1-host";
+        Kind = "macvlan";
       };
+      extraConfig = ''
+        [MACVLAN]
+        Mode=bridge
+      '';
+    };
 
-      containers.test1 = {
-        macvlans = [ "eth1" ];
-
-        config = {
-          networking.interfaces.mv-eth1 = {
-            ipv4.addresses = [ { address = containerIP; prefixLength = 24; } ];
+    nixos.containers.instances = {
+      # Corresponding config for test1 with the new interface
+      test1.system-config = {
+        systemd.network = {
+          networks."10-mv-eth1" = {
+            matchConfig.Name = "mv-eth1";
+            address = [ "${containerIP}/24" ];
+          };
+          netdevs."10-mv-eth1" = {
+            netdevConfig.Name = "mv-eth1";
+            netdevConfig.Kind = "veth";
           };
-          services.nginx = {
-            enable = true;
-            virtualHosts."localhost" = {
-              listen = [
-                { addr = "${containerIP}"; port = 80; ssl = false; }
-              ];
-            };
+        };
+        services.nginx = {
+          enable = true;
+          virtualHosts."localhost" = {
+            listen = [
+              { addr = "${containerIP}"; port = 80; ssl = false; }
+            ];
           };
-          networking.firewall.allowedTCPPorts = [ 80 ];
         };
+        networking.firewall.allowedTCPPorts = [ 80 ];
       };
-
-      containers.test2 = {
-        privateNetwork = true;
-        hostAddress = "10.231.136.1";
-        localAddress = "10.231.136.2";
-        config = {};
+      # Config for test2 with the new interface
+      test2 = {
+        network.v4.static.containerPool = [ "10.231.136.2/24" ];
+        network.v4.static.hostAddresses = [ "10.231.136.1/24" ];
       };
     };
+  };
+in {
+  name = "containers-migration";
+  meta = with pkgs.lib.maintainers; {
+    maintainers = [ ma27 ];
+  };
 
-    new = { pkgs, lib, ... }: {
-      imports = [ base ];
-
-      networking = {
-        useNetworkd = true;
-        useDHCP = false;
-        interfaces.eth0.useDHCP = true;
-      };
-
-      # Also check if old containers can co-exist
-      containers.test3 = {
-        privateNetwork = true;
-        hostAddress = "10.232.13.1";
-        localAddress = "10.232.13.2";
-        config = {};
-      };
-
-      systemd.nspawn.test1.networkConfig.MACVLAN = "eth1";
-
-      systemd.network.networks."40-eth0".linkConfig.RequiredForOnline = "no";
-
-      systemd.network.networks."40-eth1" = {
-        matchConfig.Name = "eth1";
-        networkConfig.DHCP = lib.mkForce "yes";
-        dhcpConfig.UseDNS = "no";
-        networkConfig.MACVLAN = "mv-eth1-host";
-        linkConfig.RequiredForOnline = "no";
-        address = lib.mkForce [];
-        addresses = lib.mkForce [];
-      };
-
-      systemd.network.networks."20-mv-eth1-host" = {
-        matchConfig.Name = "mv-eth1-host";
-        networkConfig.IPForward = "yes";
-        dhcpV4Config.ClientIdentifier = "mac";
-        linkConfig.RequiredForOnline = "no";
-        address = lib.mkForce [
-          "${hostIP}/24"
-        ];
-      };
-
-      systemd.network.netdevs."20-mv-eth1-host" = {
-        netdevConfig = {
-          Name = "mv-eth1-host";
-          Kind = "macvlan";
+  nodes = {
+    machine = { pkgs, ... }: {
+      networking.primaryIPAddress = lib.mkForce hostIP;
+
+      # Switching network stacks entirely isn't really possible. So just reboot
+      # (to simulate the update, a bootloader which boots into the new config is needed).
+      virtualisation.useBootLoader = true;
+      virtualisation.persistBootDevice = true;
+      boot.loader = {
+        efi.canTouchEfiVariables = false;
+        grub = {
+          enable = true;
+          version = 2;
+          efiInstallAsRemovable = true;
+          efiSupport = true;
+          device = "nodev";
         };
-        extraConfig = ''
-          [MACVLAN]
-          Mode=bridge
-        '';
       };
 
-      nixos.containers.instances = {
-        test1.system-config = {
-          systemd.network = {
-            networks."10-mv-eth1" = {
-              matchConfig.Name = "mv-eth1";
-              address = [ "${containerIP}/24" ];
-            };
-            netdevs."10-mv-eth1" = {
-              netdevConfig.Name = "mv-eth1";
-              netdevConfig.Kind = "veth";
-            };
-          };
-          services.nginx = {
-            enable = true;
-            virtualHosts."localhost" = {
-              listen = [
-                { addr = "${containerIP}"; port = 80; ssl = false; }
-              ];
-            };
-          };
-          networking.firewall.allowedTCPPorts = [ 80 ];
-        };
-        test2 = {
-          network.v4.static.containerPool = [ "10.231.136.2/24" ];
-          network.v4.static.hostAddresses = [ "10.231.136.1/24" ];
-        };
+      imports = [ legacy ];
+
+      specialisation.networkd.configuration = { pkgs, ... }: {
+        imports = [ networkd ];
       };
     };
 
@@ -161,76 +158,74 @@ in {
   };
 
   testScript = { nodes, ... }: let
-     new = nodes.new.config.system.build.toplevel;
+    switchTo = sp: "${nodes.machine.config.system.build.toplevel}/specialisation/${sp}/bin/switch-to-configuration boot --install-bootloader";
   in ''
     client.start()
-    legacy.start()
+    machine.start()
 
     client.wait_for_unit("network-online.target")
-    legacy.wait_for_unit("network-online.target")
+    machine.wait_for_unit("network-online.target")
 
     # For some reason /nix/var/nix/db is missing when using Grub as VM bootloader. Running
     # this ensures it's created.
-    legacy.succeed("nix-env -q")
-    legacy.succeed("nixos-container start test1")
-    legacy.succeed("nixos-container start test2")
+    machine.succeed("nix-env -q")
+    machine.succeed("nixos-container start test1")
+    machine.succeed("nixos-container start test2")
 
     with subtest("Test state before migration"):
-        legacy.wait_until_succeeds("ping -c3 ${hostIP} >&2")
-        legacy.wait_until_succeeds("ping -c3 ${containerIP} >&2")
-        legacy.succeed("curl -sSf ${containerIP} | grep -q 'Welcome to nginx'")
-        legacy.wait_until_succeeds("ping -c3 10.231.136.2 >&2")
+        machine.wait_until_succeeds("ping -c3 ${hostIP} >&2")
+        machine.wait_until_succeeds("ping -c3 ${containerIP} >&2")
+        machine.succeed("curl -sSf ${containerIP} | grep -q 'Welcome to nginx'")
+        machine.wait_until_succeeds("ping -c3 10.231.136.2 >&2")
 
         client.wait_until_succeeds("ping -c3 ${hostIP} >&2")
         client.wait_until_succeeds("ping -c3 ${containerIP} >&2")
         client.succeed("curl -sSf ${containerIP} | grep -q 'Welcome to nginx'")
 
-        legacy.succeed(
+        machine.succeed(
             "systemd-run -M test2 --pty --quiet -- /bin/sh --login -c 'echo foobar >/root/tmpfile; sleep 1'"
         )
-        legacy.succeed(
+        machine.succeed(
             "systemd-run -M test2 --pty --quiet -- /bin/sh --login -c 'cat /root/tmpfile | grep foobar'"
         )
 
     with subtest("Prepare migration"):
-        legacy.succeed("machinectl poweroff test1")
-        legacy.succeed("machinectl poweroff test2")
-        legacy.wait_until_unit_stops("container@test1")
-        legacy.wait_until_unit_stops("container@test2")
+        machine.succeed("machinectl poweroff test1")
+        machine.succeed("machinectl poweroff test2")
+        machine.wait_until_unit_stops("container@test1")
+        machine.wait_until_unit_stops("container@test2")
 
-        legacy.succeed("mkdir -p /var/lib/machines")
-        legacy.succeed("mv /var/lib/nixos-containers/{test1,test2} /var/lib/machines")
-        legacy.succeed("test -e /var/lib/machines/test1")
-        legacy.succeed("test -e /var/lib/machines/test2")
+        machine.succeed("mkdir -p /var/lib/machines")
+        machine.succeed("mv /var/lib/nixos-containers/{test1,test2} /var/lib/machines")
+        machine.succeed("test -e /var/lib/machines/test1")
+        machine.succeed("test -e /var/lib/machines/test2")
 
     with subtest("Activate new configuration"):
-        legacy.succeed(
-            "${new}/bin/switch-to-configuration boot --install-bootloader"
-        )
+        machine.succeed("${switchTo "networkd"}")
 
-        legacy.shutdown()
-        legacy.start()
-        legacy.wait_for_unit("network-online.target")
+        machine.shutdown()
+        machine.start()
+        machine.wait_for_unit("network-online.target")
 
-        legacy.wait_until_succeeds("ping -c3 ${hostIP} >&2")
-        legacy.wait_until_succeeds("ping -c3 ${containerIP} >&2")
-        legacy.wait_until_succeeds("ping -c3 10.231.136.2 >&2")
+        machine.wait_until_succeeds("ping -c3 ${hostIP} >&2")
+        machine.wait_until_succeeds("ping -c3 ${containerIP} >&2")
+        machine.wait_until_succeeds("ping -c3 10.231.136.2 >&2")
         client.wait_until_succeeds("ping -c3 ${hostIP} >&2")
         client.wait_until_succeeds("ping -c3 ${containerIP} >&2")
         client.succeed("curl -sSf ${containerIP} | grep -q 'Welcome to nginx'")
 
-        legacy.succeed(
+        machine.succeed(
             "systemd-run -M test2 --pty --quiet -- /bin/sh --login -c 'cat /root/tmpfile | grep foobar'"
         )
 
-        legacy.succeed("nixos-container start test3")
-        legacy.succeed("ping 10.232.13.1 -c3 >&2")
-        legacy.succeed("ping 10.232.13.2 -c3 >&2")
+        machine.succeed("nixos-container start test3")
+        machine.succeed("ping 10.232.13.1 -c3 >&2")
+        machine.succeed("ping 10.232.13.2 -c3 >&2")
 
-    legacy.succeed("machinectl poweroff test1")
-    legacy.succeed("machinectl poweroff test2")
+    machine.succeed("machinectl poweroff test1")
+    machine.succeed("machinectl poweroff test2")
 
     client.shutdown()
-    legacy.shutdown()
+    machine.shutdown()
   '';
 })
diff --git a/nixos/tests/containers-next/nat.nix b/nixos/tests/containers-next/nat.nix
index d2de86f54632..5e05e2041deb 100644
--- a/nixos/tests/containers-next/nat.nix
+++ b/nixos/tests/containers-next/nat.nix
@@ -3,57 +3,43 @@ import ../make-test-python.nix ({ pkgs, lib, ... }: {
   meta.maintainers = with lib.maintainers; [ ma27 ];
 
   nodes = {
-    client = { pkgs, ... }: {
-      environment.systemPackages = [ pkgs.tcpdump ];
-      # Check for NAT by making sure that only the host's addresses can ping
-      # this machine.
-      networking.firewall.extraCommands = ''
-        iptables -A INPUT -p icmp -s 192.168.1.2 -j ACCEPT
-        ip6tables -A INPUT -p icmp -s fd24::1 -j ACCEPT
-        ip46tables -A INPUT -p icmp -j REJECT
-      '';
+    client = {
       networking.useNetworkd = true;
       systemd.network.networks."10-eth1" = {
         matchConfig.Name = "eth1";
-        networkConfig = {
-          IPForward = "yes";
-          IPv6AcceptRA = "yes";
-        };
         address = [ "fd23::1/64" "192.168.1.1/24" ];
         routes = [
           { routeConfig.Destination = "fd24::1/64"; }
         ];
       };
+
+      # Check for NAT by making sure that only the host's addresses can ping
+      # this machine.
+      networking.firewall.extraCommands = ''
+        iptables -A INPUT -p icmp -s 192.168.1.2 -j ACCEPT
+        ip6tables -A INPUT -p icmp -s fd24::1 -j ACCEPT
+        ip46tables -A INPUT -p icmp -j REJECT
+      '';
     };
+
     host = {
+      networking.useNetworkd = true;
       systemd.network.networks."10-eth1" = {
         matchConfig.Name = "eth1";
         address = [ "fd24::1/64" "192.168.1.2/24" ];
-        networkConfig.IPv6ProxyNDP = "yes";
-        networkConfig = {
-          IPForward = "yes";
-          IPv6AcceptRA = "yes";
-          DNS = "fd24::1";
-        };
+        networkConfig.IPForward = "yes";
         routes = [
           { routeConfig.Destination = "fd23::1/64"; }
         ];
       };
+
       networking.firewall.allowedUDPPorts = [ 53 67 68 546 547 ];
-      networking.useNetworkd = true;
-      nixos.containers.instances = {
-        withnat = {
-          network = {
-            v4.nat = true;
-            v6.nat = true;
-          };
-        };
-        nonat = {
-          network = {
-            v4.nat = false;
-            v6.nat = false;
-          };
-        };
+
+      nixos.containers.instances = with lib; mapAttrs (const (nat: {
+        network = lib.genAttrs [ "v4" "v6" ] (const { inherit nat; });
+      })) {
+        withnat = true;
+        nonat = false;
       };
     };
   };
