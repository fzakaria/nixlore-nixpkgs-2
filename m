From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 56/79] nixos/tests: move all rfc108 related tests into a common subdir
Date: Tue, 05 Oct 2021 19:47:21 +0000
Message-ID: <140669.patch.c26204133f47@nixpkgs.nixlore.dev>
In-Reply-To: <140669@nixpkgs.nixlore.dev>
References: <140669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140669/commits/c26204133f474eeed0f5ac69e4d8dbd8b36a32e9
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 jobset.nix                                    |   4 +-
 nixos/tests/all-tests.nix                     |  10 +-
 nixos/tests/containers-config-activation.nix  | 186 -----------
 nixos/tests/containers-migration.nix          | 238 -------------
 nixos/tests/containers-next-imperative.nix    | 246 --------------
 nixos/tests/containers-next-macvlan.nix       | 134 --------
 nixos/tests/containers-next.nix               | 315 ------------------
 nixos/tests/containers-next/basic.nix         | 315 ++++++++++++++++++
 .../containers-next/config-activation.nix     | 186 +++++++++++
 nixos/tests/containers-next/imperative.nix    | 246 ++++++++++++++
 nixos/tests/containers-next/macvlan.nix       | 134 ++++++++
 nixos/tests/containers-next/migration.nix     | 238 +++++++++++++
 12 files changed, 1126 insertions(+), 1126 deletions(-)
 delete mode 100644 nixos/tests/containers-config-activation.nix
 delete mode 100644 nixos/tests/containers-migration.nix
 delete mode 100644 nixos/tests/containers-next-imperative.nix
 delete mode 100644 nixos/tests/containers-next-macvlan.nix
 delete mode 100644 nixos/tests/containers-next.nix
 create mode 100644 nixos/tests/containers-next/basic.nix
 create mode 100644 nixos/tests/containers-next/config-activation.nix
 create mode 100644 nixos/tests/containers-next/imperative.nix
 create mode 100644 nixos/tests/containers-next/macvlan.nix
 create mode 100644 nixos/tests/containers-next/migration.nix

diff --git a/jobset.nix b/jobset.nix
index 276a98029210..27fec73c36ca 100644
--- a/jobset.nix
+++ b/jobset.nix
@@ -11,8 +11,8 @@ in
 {
   container-tests = {
     general = release.tests.containers-next;
-    migration = release.tests.containers-migration;
-    activation = release.tests.containers-config-activation;
+    migration = release.tests.containers-next-migration;
+    activation = release.tests.containers-next-config-activation;
     imperative = release.tests.containers-next-imperative;
   };
 }
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index d4b5c40ee6a7..f8da8f236573 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -140,11 +140,11 @@ in {
   collectd = handleTest ./collectd.nix {};
   connman = handleTest ./connman.nix {};
   consul = handleTest ./consul.nix {};
-  containers-next = handleTest ./containers-next.nix {};
-  containers-next-imperative = handleTest ./containers-next-imperative.nix {};
-  containers-next-macvlan = handleTest ./containers-next-macvlan.nix {};
-  containers-migration = handleTest ./containers-migration.nix {};
-  containers-config-activation = handleTest ./containers-config-activation.nix {};
+  containers-next = handleTest ./containers-next/basic.nix {};
+  containers-next-imperative = handleTest ./containers-next/imperative.nix {};
+  containers-next-macvlan = handleTest ./containers-next/macvlan.nix {};
+  containers-next-migration = handleTest ./containers-next/migration.nix {};
+  containers-next-config-activation = handleTest ./containers-next/config-activation.nix {};
   containers-bridge = handleTest ./containers-bridge.nix {};
   containers-custom-pkgs.nix = handleTest ./containers-custom-pkgs.nix {};
   containers-ephemeral = handleTest ./containers-ephemeral.nix {};
diff --git a/nixos/tests/containers-config-activation.nix b/nixos/tests/containers-config-activation.nix
deleted file mode 100644
index 4c54250c43f8..000000000000
--- a/nixos/tests/containers-config-activation.nix
+++ /dev/null
@@ -1,186 +0,0 @@
-import ./make-test-python.nix ({ pkgs, lib, ... }: let
-  instances.dynamic = {
-    activation.strategy = "dynamic";
-    network.v4.static.containerPool = [ "10.231.136.2/24" ];
-    network.v4.static.hostAddresses = [ "10.231.136.1/24" ];
-  };
-
-  instances.teststop = {
-    network.v4.static.containerPool = [ "10.231.137.2/24" ];
-    network.v4.static.hostAddresses = [ "10.231.137.1/24" ];
-  };
-
-  instances.restart = {
-    activation.strategy = "restart";
-    network.v4.static.containerPool = [ "10.231.138.2/24" ];
-    network.v4.static.hostAddresses = [ "10.231.138.1/24" ];
-  };
-
-  instances.reload = {
-    activation.strategy = "reload";
-    network.v4.static.containerPool = [ "10.231.139.2/24" ];
-    network.v4.static.hostAddresses = [ "10.231.139.1/24" ];
-  };
-
-  instances.none = {
-    activation.strategy = "none";
-    network.v4.static.containerPool = [ "10.231.140.2/24" ];
-    network.v4.static.hostAddresses = [ "10.231.140.1/24" ];
-  };
-
-  instances.dynamic2 = {
-    activation.strategy = "dynamic";
-    network.v4.static.containerPool = [ "10.231.141.2/24" ];
-    network.v4.static.hostAddresses = [ "10.231.141.1/24" ];
-  };
-
-  testvm = { ... }: {
-    networking = {
-      useDHCP = false;
-      useNetworkd = true;
-      interfaces.eth0.useDHCP = true;
-    };
-  };
-in {
-  name = "container-tests";
-  meta = with pkgs.lib.maintainers; {
-    maintainers = [ ma27 ];
-  };
-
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
-              };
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
-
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
-        };
-        restart = {
-          network.v4.static.containerPool = [ "10.231.151.2/24" ];
-          network.v4.static.hostAddresses = [ "10.231.151.1/24" ];
-        };
-      };
-    };
-  };
-  skipLint = true;
-
-  testScript = { nodes, ... }: let
-    change = nodes.configchange.config.system.build.toplevel;
-    change2 = nodes.configchange2.config.system.build.toplevel;
-  in ''
-    from typing import Dict, List
-    base.start()
-    base.wait_for_unit("network.target")
-    base.wait_for_unit("machines.target")
-
-    with subtest("Initial state"):
-        available = base.succeed("machinectl")
-        for i in ['dynamic', 'teststop', 'restart', 'reload']:
-            assert i in available, f"Expected machine {i} in `machinectl output!"
-
-        for j in range(136, 142):
-            base.wait_until_succeeds(f"ping -c3 10.231.{str(j)}.2 >&2")
-
-        base.fail("curl 10.231.136.2 -sSf --connect-timeout 10")
-
-        for m in ['reload', 'restart']:
-            base.fail(
-                f"systemd-run -M {m} --pty --quiet -- /bin/sh --login -c 'test -e /foo/systemd'"
-            )
-
-    with subtest("Activate changes"):
-        base.succeed("machinectl stop dynamic2")
-        act_output = base.succeed(
-            "${change}/bin/switch-to-configuration test 2>&1 | tee /dev/stderr"
-        ).split('\n')
-        base.succeed("sleep 10")
-
-        units: Dict[str, List[str]] = {}
-        for state in ['stopping', 'starting', 'restarting', 'reloading']:
-            units[state] = []
-            outline = f"{state} the following units: "
-            for line in act_output:
-                if line.startswith(outline):
-                    units[state] = line.replace(outline, "").split(', ')
-                    break
-
-        print(units)
-        assert "systemd-nspawn@reload.service" in units['reloading']
-        assert "systemd-nspawn@reload.service" not in units['restarting']
-
-        assert "systemd-nspawn@dynamic2.service" not in units['reloading']
-        assert "systemd-nspawn@dynamic2.service" not in units['restarting']
-
-        assert "systemd-nspawn@restart.service" in units['restarting']
-        assert "systemd-nspawn@restart.service" not in units['reloading']
-
-        assert "systemd-nspawn@dynamic.service" in units['reloading']
-        assert "systemd-nspawn@dynamic.service" not in units['restarting']
-
-        assert "systemd-nspawn@reload.service" not in units['starting']
-        assert "systemd-nspawn@restart.service" not in units['starting']
-        assert "systemd-nspawn@teststop.service" in units['stopping']
-        assert "systemd-nspawn@none.service" not in act_output
-
-    with subtest("Check for successful activation"):
-        base.wait_until_succeeds("curl 10.231.136.2 -sSf --connect-timeout 10")
-        base.fail("ping -c3 10.231.137.2 -c3")
-
-        base.wait_until_succeeds("ping -c3 10.231.138.2 >&2")
-        base.succeed(
-            f"systemd-run -M restart --pty --quiet -- /bin/sh --login -c 'test -e /foo/systemd'"
-        )
-
-        # A reload is forced for this machine, but a reload doesn't refresh bind mounts.
-        base.fail(
-            f"systemd-run -M reload --pty --quiet -- /bin/sh --login -c 'test -e /foo/systemd'"
-        )
-
-    with subtest("More changes"):
-        base.succeed(
-            "${change2}/bin/switch-to-configuration test 2>&1 | tee /dev/stderr"
-        )
-
-        base.wait_until_succeeds(f"ping -c3 10.231.136.2 >&2")
-
-        base.succeed(
-            f"systemd-run -M dynamic --pty --quiet -- /bin/sh --login -c 'test -e /foo/systemd'"
-        )
-
-        base.wait_until_succeeds("ping -c3 10.231.150.2 >&2")
-
-    base.shutdown()
-  '';
-})
diff --git a/nixos/tests/containers-migration.nix b/nixos/tests/containers-migration.nix
deleted file mode 100644
index 28361eebfe5a..000000000000
--- a/nixos/tests/containers-migration.nix
+++ /dev/null
@@ -1,238 +0,0 @@
-import ./make-test-python.nix ({ pkgs, lib, ... }: let
-  hostIP = "192.168.1.1";
-  containerIP = "192.168.1.5";
-  clientIP = "192.168.1.23";
-
-  base = { lib, ... }: {
-    networking.primaryIPAddress = lib.mkForce hostIP;
-
-    # Switching network stacks entirely isn't really possible. So just reboot
-    # (to simulate the update, a bootloader which boots into the new config is needed).
-    virtualisation.useBootLoader = true;
-    virtualisation.persistentBootDisk = true;
-    boot.loader = {
-      efi.canTouchEfiVariables = false;
-      grub = {
-        enable = true;
-        version = 2;
-        efiInstallAsRemovable = true;
-        efiSupport = true;
-        device = "nodev";
-      };
-    };
-  };
-in {
-  name = "containers-migration";
-  meta = with pkgs.lib.maintainers; {
-    maintainers = [ ma27 ];
-  };
-
-  nodes = {
-    legacy = { pkgs, ... }: {
-      imports = [ base ];
-
-      networking.macvlans.mv-eth1-host = {
-        interface = "eth1";
-        mode = "bridge";
-      };
-
-      networking.interfaces.eth1.ipv4.addresses = lib.mkForce [];
-      networking.interfaces.mv-eth1-host = {
-        ipv4.addresses = [ { address = "${hostIP}"; prefixLength = 24; } ];
-      };
-
-      containers.test1 = {
-        macvlans = [ "eth1" ];
-
-        config = {
-          networking.interfaces.mv-eth1 = {
-            ipv4.addresses = [ { address = containerIP; prefixLength = 24; } ];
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
-      };
-
-      containers.test2 = {
-        privateNetwork = true;
-        hostAddress = "10.231.136.1";
-        localAddress = "10.231.136.2";
-        config = {};
-      };
-    };
-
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
-        };
-        extraConfig = ''
-          [MACVLAN]
-          Mode=bridge
-        '';
-      };
-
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
-      };
-    };
-
-    client = { pkgs, lib, ... }: {
-      networking.primaryIPAddress = lib.mkForce clientIP;
-      virtualisation.vlans = [ 1 ];
-      networking = {
-        useDHCP = false;
-        interfaces.eth0.useDHCP = true;
-        interfaces.eth1.useDHCP = true;
-      };
-    };
-  };
-
-  skipLint = true;
-
-  testScript = { nodes, ... }: let
-     new = nodes.new.config.system.build.toplevel;
-  in ''
-    client.start()
-    legacy.start()
-
-    client.wait_for_unit("network-online.target")
-    legacy.wait_for_unit("network-online.target")
-
-    # For some reason /nix/var/nix/db is missing when using Grub as VM bootloader. Running
-    # this ensures it's created.
-    legacy.succeed("nix-env -q")
-    legacy.succeed("nixos-container start test1")
-    legacy.succeed("nixos-container start test2")
-
-    with subtest("Test state before migration"):
-        legacy.wait_until_succeeds("ping -c3 ${hostIP} >&2")
-        legacy.wait_until_succeeds("ping -c3 ${containerIP} >&2")
-        legacy.succeed("curl -sSf ${containerIP} | grep -q 'Welcome to nginx'")
-        legacy.wait_until_succeeds("ping -c3 10.231.136.2 >&2")
-
-        client.wait_until_succeeds("ping -c3 ${hostIP} >&2")
-        client.wait_until_succeeds("ping -c3 ${containerIP} >&2")
-        client.succeed("curl -sSf ${containerIP} | grep -q 'Welcome to nginx'")
-
-        legacy.succeed(
-            "systemd-run -M test2 --pty --quiet -- /bin/sh --login -c 'echo foobar >/root/tmpfile; sleep 1'"
-        )
-        legacy.succeed(
-            "systemd-run -M test2 --pty --quiet -- /bin/sh --login -c 'cat /root/tmpfile | grep foobar'"
-        )
-
-    with subtest("Prepare migration"):
-        legacy.succeed("machinectl poweroff test1")
-        legacy.succeed("machinectl poweroff test2")
-        legacy.wait_until_unit_stops("container@test1")
-        legacy.wait_until_unit_stops("container@test2")
-
-        legacy.succeed("mkdir -p /var/lib/machines")
-        legacy.succeed("mv /var/lib/nixos-containers/{test1,test2} /var/lib/machines")
-        legacy.succeed("test -e /var/lib/machines/test1")
-        legacy.succeed("test -e /var/lib/machines/test2")
-
-    with subtest("Activate new configuration"):
-        legacy.succeed(
-            "${new}/bin/switch-to-configuration boot --install-bootloader"
-        )
-
-        legacy.shutdown()
-        legacy.start()
-        legacy.wait_for_unit("network-online.target")
-
-        legacy.wait_until_succeeds("ping -c3 ${hostIP} >&2")
-        legacy.wait_until_succeeds("ping -c3 ${containerIP} >&2")
-        legacy.wait_until_succeeds("ping -c3 10.231.136.2 >&2")
-        client.wait_until_succeeds("ping -c3 ${hostIP} >&2")
-        client.wait_until_succeeds("ping -c3 ${containerIP} >&2")
-        client.succeed("curl -sSf ${containerIP} | grep -q 'Welcome to nginx'")
-
-        legacy.succeed(
-            "systemd-run -M test2 --pty --quiet -- /bin/sh --login -c 'cat /root/tmpfile | grep foobar'"
-        )
-
-        legacy.succeed("nixos-container start test3")
-        legacy.succeed("ping 10.232.13.1 -c3 >&2")
-        legacy.succeed("ping 10.232.13.2 -c3 >&2")
-
-    legacy.succeed("machinectl poweroff test1")
-    legacy.succeed("machinectl poweroff test2")
-
-    client.shutdown()
-    legacy.shutdown()
-  '';
-})
diff --git a/nixos/tests/containers-next-imperative.nix b/nixos/tests/containers-next-imperative.nix
deleted file mode 100644
index 5eb8f5709727..000000000000
--- a/nixos/tests/containers-next-imperative.nix
+++ /dev/null
@@ -1,246 +0,0 @@
-import ./make-test-python.nix ({ pkgs, lib, ... }: {
-  name = "nspawn-imperative";
-  meta = with pkgs.lib.maintainers; {
-    maintainers = [ ma27 ];
-  };
-
-  nodes =
-    let
-      base = { config, pkgs, ... }: {
-        # Needed to make sure that the DHCPServer of `systemd-networkd' properly works and
-        # can assign IPv4 addresses to containers.
-        time.timeZone = "Europe/Berlin";
-        networking.firewall.allowedUDPPorts = [ 53 67 68 546 547 ];
-        environment.systemPackages = [ pkgs.nixos-nspawn pkgs.jq ];
-        nix.nixPath = [ "nixpkgs=${../..}" ];
-        nix.useSandbox = false;
-        nix.binaryCaches = []; # don't try to access cache.nixos.org
-        virtualisation.memorySize = 4096;
-        virtualisation.writableStore = true;
-        system.extraDependencies = [ pkgs.hello ];
-
-        networking = {
-          useNetworkd = true;
-          useDHCP = false;
-          interfaces.eth0.useDHCP = true;
-          interfaces.eth1.useDHCP = true;
-        };
-
-        # from containers-imperative.nix
-        virtualisation.pathsInNixDB = let
-          emptyContainer = import ../lib/eval-config.nix {
-            inherit (config.nixpkgs.localSystem) system;
-            modules = lib.singleton {
-              containers.foo.config = { environment.systemPackages = [ pkgs.hello ]; };
-            };
-          };
-        in with pkgs; [
-          stdenv stdenvNoCC emptyContainer.config.containers.foo.path
-          libxslt desktop-file-utils texinfo docbook5 libxml2
-          docbook_xsl_ns xorg.lndir documentation-highlighter sudo-nspawn
-          nginxStable coreutils gixy mailcap
-        ];
-      };
-    in {
-      imperativeanddeclarative = { pkgs, ... }: {
-        imports = [ base ];
-        nixos.containers.instances.bar = {
-          system-config.environment.systemPackages = [ pkgs.hello ];
-          zone = "foo";
-        };
-
-        nixos.containers.zones = {
-          foo.hostAddresses = [ "10.100.200.1/24" ];
-        };
-      };
-      onlyimperative = { pkgs, ... }: {
-        imports = [ base ];
-      };
-    };
-
-  testScript = let empty = pkgs.writeText "foo.nix" "{ nixpkgs = \"${../..}\"; }"; in ''
-    start_all()
-
-    def create_container(vm):
-        print(vm.succeed(
-          "nixos-nspawn create foo ${pkgs.writeText "foo.nix" ''
-            {
-              nixpkgs = "${../..}";
-              system-config = { pkgs, ... }:
-                { environment.systemPackages = [ pkgs.hello ]; };
-            }
-          ''}"
-        ))
-
-    onlyimperative.wait_for_unit("multi-user.target")
-    imperativeanddeclarative.wait_for_unit("multi-user.target")
-    imperativeanddeclarative.wait_for_unit("machines.target")
-
-    with subtest("Interactions with nixos-nspawn"):
-        onlyimperative.succeed("test -z \"$(nixos-nspawn list)\"")
-        create_container(onlyimperative)
-
-        onlyimperative.succeed("test 1 = \"$(nixos-nspawn list --json | jq 'length')\"")
-
-        onlyimperative.succeed("test 1 = \"$(nixos-nspawn list-generations foo | wc -l)\"")
-        # `nixos-nspawn` must not throw an error if nothing is specified.
-        onlyimperative.succeed("nixos-nspawn")
-
-        imperativeanddeclarative.succeed("test -z \"$(nixos-nspawn list --imperative)\"")
-        imperativeanddeclarative.fail("nixos-nspawn list-generations bar")
-        create_container(imperativeanddeclarative)
-        imperativeanddeclarative.succeed("test 2 = \"$(nixos-nspawn list --json | jq 'length')\"")
-        imperativeanddeclarative.succeed("test 1 = \"$(nixos-nspawn list --imperative --json | jq 'length')\"")
-
-    with subtest("Backtraces / error handling"):
-        out = onlyimperative.fail(
-            "nixos-nspawn --show-trace create bar ${pkgs.writeText "bar.nix" ''
-              {
-                sharedNix = false;
-                nixpkgs = "${../..}";
-                system-config = { pkgs, ... }: {};
-              }
-            ''} 2>&1"
-        )
-
-        # expect python backtrace
-        assert 'File "/run/current-system/sw/bin/nixos-nspawn"' in out
-        # expect nix backtrace
-        assert 'Output from nix-env:        … while calling anonymous lambda' in out
-        # expect actual error
-        assert "Experimental `sharedNix'-feature isn't supported for imperative containers!" in out
-
-        # Broken state will be left around for debugging purposes,
-        # but must be cleaned up properly, when removing.
-        onlyimperative.fail(
-            "nixos-nspawn --show-trace create bar ${empty}"
-        )
-        onlyimperative.succeed("nixos-nspawn remove bar")
-        onlyimperative.succeed(
-            "nixos-nspawn create bar ${empty}"
-        )
-
-    with subtest("Update / Rollback"):
-        out = onlyimperative.fail(
-            "nixos-nspawn 2>&1 create bar23 ${pkgs.writeText "bar23.nix" ''
-              {
-                activation.strategy = "dynamic";
-                nixpkgs = "${../..}";
-              }
-            ''}"
-        )
-
-        assert "`dynamic` is currently not supported!" in out
-        onlyimperative.succeed("systemd-run -M foo --pty --quiet /bin/sh --login -c 'hello'")
-        out = onlyimperative.succeed(
-            "nixos-nspawn update 2>&1 foo --reload --config ${pkgs.writeText "foo2.nix" ''
-              {
-                nixpkgs = "${../..}";
-                system-config = { pkgs, ... }: {};
-              }
-            ''}"
-        )
-
-        assert "Reloading container foo" in out
-
-        onlyimperative.fail(
-            "systemd-run -M foo --pty --quiet /bin/sh --login -c 'hello'"
-        )
-
-        onlyimperative.succeed("test 2 = \"$(nixos-nspawn list-generations foo | wc -l)\"")
-        onlyimperative.succeed("nixos-nspawn rollback foo --reload")
-
-        onlyimperative.succeed("systemd-run -M foo --pty /bin/sh --login -c 'hello'")
-
-        # Existing container cannot be re-created
-        onlyimperative.fail(
-            "nixos-nspawn create foo ${empty}"
-        )
-
-    with subtest("Networking"):
-        # Container is in the host network-namespace by default, so no own IP.
-        # FIXME find out if this has changed and what we should do here.
-        #onlyimperative.fail("ping -c4 foo >&2")
-        out = onlyimperative.succeed(
-            "nixos-nspawn create foonet ${pkgs.writeText "foo2.nix" ''
-              {
-                nixpkgs = "${../..}";
-                system-config = { pkgs, ... }: { services.nginx.enable = true; networking.firewall.allowedTCPPorts = [ 80 ]; };
-                network = {};
-              }
-            ''}"
-        )
-
-        assert "Warning: IPv6 SLAAC currently not supported for imperative containers!" in out
-
-        # RFC1918 private IP assigned via DHCP
-        onlyimperative.wait_until_succeeds("ping -c4 foonet")
-
-        onlyimperative.succeed("curl --fail -i >&2 foonet:80")
-
-        onlyimperative.succeed("test -e /etc/systemd/network/20-ve-foonet.network")
-
-        # Proper cleanup
-        onlyimperative.succeed("nixos-nspawn remove foonet")
-        onlyimperative.wait_until_fails("ping -c4 foonet")
-        onlyimperative.fail("test -e /etc/systemd/network/20-ve-foonet.network")
-
-        imperativeanddeclarative.succeed(
-            "nixos-nspawn create foozone ${pkgs.writeText "foo2.nix" ''
-              {
-                nixpkgs = "${../..}";
-                system-config = { pkgs, ... }: { services.nginx.enable = true; networking.firewall.allowedTCPPorts = [ 80 ]; };
-                network = {};
-                zone = "foo";
-              }
-            ''}"
-        )
-
-        imperativeanddeclarative.wait_until_succeeds("ip a s vb-foozone")
-        imperativeanddeclarative.fail("ip a s ve-foozone")
-
-        # Don't start a container if zone does not exist
-        imperativeanddeclarative.fail(
-            "nixos-nspawn create foozone2 ${pkgs.writeText "foo2.nix" ''
-              {
-                nixpkgs = "${../..}";
-                system-config = { pkgs, ... }: { services.nginx.enable = true; networking.firewall.allowedTCPPorts = [ 80 ]; };
-                network = {};
-                zone = "foo2";
-              }
-            ''}"
-        )
-
-    with subtest("Removal"):
-        onlyimperative.succeed("nixos-nspawn remove foo")
-        onlyimperative.fail("systemd-run -M foo --pty --quiet /bin/sh --login -c 'hello'")
-        onlyimperative.fail("test -e /etc/systemd/nspawn/foo.nspawn")
-
-    with subtest("Static networking"):
-        onlyimperative.succeed(
-            "nixos-nspawn create foonet2 ${pkgs.writeText "foonet2.nix" ''
-              {
-                nixpkgs = "${../..}";
-                network.v4.static = {
-                  containerPool = [ "10.42.42.2/24" ];
-                  hostAddresses = [
-                    "10.42.42.1/24"
-                  ];
-                };
-              }
-            ''}"
-        )
-
-        onlyimperative.wait_until_succeeds("ping >&2 -c4 10.42.42.2")
-        onlyimperative.succeed("machinectl status foonet2 | grep 10.42.42.2")
-
-    with subtest("Reboot via machinectl(1)"):
-        onlyimperative.succeed("machinectl poweroff foonet2")
-        onlyimperative.wait_until_fails("ping >&2 -c4 10.42.42.2")
-        onlyimperative.succeed("machinectl start foonet2")
-        onlyimperative.wait_until_succeeds("ping >&2 -c4 10.42.42.2")
-
-    onlyimperative.shutdown()
-    imperativeanddeclarative.shutdown()
-  '';
-})
diff --git a/nixos/tests/containers-next-macvlan.nix b/nixos/tests/containers-next-macvlan.nix
deleted file mode 100644
index 6d9d9f06dc8f..000000000000
--- a/nixos/tests/containers-next-macvlan.nix
+++ /dev/null
@@ -1,134 +0,0 @@
-# Test environment for MACVLAN functionality.
-#
-# Just as it was the case for the existing `nixos-container` implementation, I originally
-# planned an abstraction here as well, but decided against it for the following
-# reasons:
-# * systemd-networkd already provides well-designed abstractions for network configurations
-#   and a certain degree of declarativity.
-#
-# * in case of networkd we'd have to (1) create a host-interface for a MACVLAN (of course)
-#   and declare it as macvlan interface in the config of the *physical interface itself*.
-#   This means that we'd need a way to declare this in NixOS which turns out to be non-trivial
-#   since networkd only uses the first `.network` file (in lexical order) it can find
-#   so there's a risk that we'd invalidate other configurations with this.
-#
-# So to summarize, the abstractions I tried were leaky and thus useless. But now that we can
-# use systemd-nspawn itself for containers (and consider NixOS just a thin abstraction layer),
-# this isn't a big deal IMHO.
-
-import ./make-test-python.nix ({ pkgs, lib, ... }: {
-  name = "containers-next-macvlan";
-  meta = with pkgs.lib.maintainers; {
-    maintainers = [ ma27 ];
-  };
-
-  nodes.client = { pkgs, ... }: {
-    virtualisation.vlans = [ 2 ];
-    systemd.network.networks."10-eth1" = {
-      matchConfig.Name = "eth1";
-      networkConfig = {
-        DHCP = "yes";
-      };
-      address = [ "192.168.2.1/24" ];
-      linkConfig.RequiredForOnline = "no";
-    };
-  };
-
-  nodes.macvlan = { pkgs, lib, ... }: {
-    virtualisation.vlans = [ 2 ];
-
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
-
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
-
-    systemd.nspawn.vlandemo.networkConfig.MACVLAN = "eth1";
-    systemd.nspawn.ephvlan.networkConfig.MACVLAN = "eth1";
-
-    networking = {
-      useNetworkd = true;
-      useDHCP = false;
-      interfaces.eth0.useDHCP = true;
-    };
-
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
-  };
-
-  testScript = ''
-    start_all()
-
-    macvlan.wait_for_unit("multi-user.target")
-    client.wait_for_unit("network-online.target")
-
-    with subtest("MACVLANs"):
-        macvlan.wait_until_succeeds("ping 192.168.2.2 -c3 >&2")
-        macvlan.wait_until_succeeds("ping 192.168.2.5 -c3 >&2")
-        client.wait_until_succeeds("ping 192.168.2.2 -c3 >&2")
-        client.wait_until_succeeds("ping 192.168.2.5 -c3 >&2")
-
-    with subtest("ephemeral w/ macvlan"):
-        macvlan.succeed("ping -c3 192.168.2.9 -c3 >&2")
-        macvlan.succeed("machinectl poweroff ephvlan")
-        macvlan.wait_until_unit_stops("systemd-nspawn@ephvlan")
-        macvlan.succeed("machinectl start ephvlan")
-        macvlan.wait_until_succeeds("ping -c3 192.168.2.9 -c3 >&2")
-
-    macvlan.succeed("machinectl poweroff vlandemo")
-    macvlan.succeed("machinectl poweroff ephvlan")
-  '';
-})
diff --git a/nixos/tests/containers-next.nix b/nixos/tests/containers-next.nix
deleted file mode 100644
index e709d85b57df..000000000000
--- a/nixos/tests/containers-next.nix
+++ /dev/null
@@ -1,315 +0,0 @@
-import ./make-test-python.nix ({ pkgs, lib, ... }: let
-  inherit (import ./ssh-keys.nix pkgs)
-    snakeOilPrivateKey snakeOilPublicKey;
-in {
-  name = "container-tests";
-  meta = with pkgs.lib.maintainers; {
-    maintainers = [ ma27 ];
-  };
-
-  # Just an arbitrary `client'-machine to test the public endpoints
-  # of containers hosted on a different server.
-  nodes.client = { pkgs, ... }: {
-    virtualisation.vlans = [ 1 ];
-    boot.consoleLogLevel = 7;
-    environment.systemPackages = [ pkgs.tcpdump pkgs.tmux ];
-    networking.firewall.extraCommands = ''
-      ip46tables -A INPUT -i eth1 -j ACCEPT
-    '';
-    systemd.network.networks."10-eth1" = {
-      matchConfig.Name = "eth1";
-      networkConfig = {
-        IPForward = "yes";
-        IPv6AcceptRA = "yes";
-      };
-      address = [ "fd23::1/64" ];
-      routes = [
-        { routeConfig.Destination = "fd24::1/64"; }
-      ];
-    };
-    networking = {
-      useNetworkd = true;
-      useDHCP = false;
-      interfaces.eth0.useDHCP = true;
-    };
-  };
-
-  # Demo server which hosts nspawn machines.
-  nodes.server = { pkgs, lib, ... }: {
-    virtualisation.vlans = [ 1 ];
-    systemd.services.systemd-networkd.environment.SYSTEMD_LOG_LEVEL = "debug";
-    boot.consoleLogLevel = 7;
-
-    # Local authoritative DNS server. Used to confirm how DNS is handled by nspawn by default.
-    services.bind = {
-      enable = true;
-      extraOptions = "empty-zones-enable no;";
-      listenOnIpv6 = [ "fd24::1" ];
-      cacheNetworks = [ "fd24::/64" ];
-      zones = [
-        { name = ".";
-          master = true;
-          file = pkgs.writeText "root.zone" ''
-            $TTL 3600
-            . IN SOA ns.example.org. admin.example.org. ( 1 3h 1h 1w 1d )
-            . IN NS ns.example.org.
-
-            ns.example.org. IN AAAA fd24::1
-            client.lan. IN AAAA fd23::1
-
-            1.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.4.2.d.f.ip6.arpa. 1h IN PTR ns.example.org.
-          '';
-        }
-      ];
-    };
-
-    networking.firewall.allowedTCPPorts = [ 80 ];
-
-    services.nginx = {
-      enable = true;
-      virtualHosts."localhost" = {
-        locations."/".proxyPass = "http://container0:80";
-      };
-    };
-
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
-          environment.systemPackages = [ pkgs.tcpdump pkgs.tmux pkgs.dnsutils ];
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
-        nixpkgs = ../..;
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
-    systemd.nspawn.container2.execConfig.ResolvConf = "bind-host";
-
-    systemd.nspawn.publicnet.networkConfig.VirtualEthernet = "no";
-
-    nixos.containers.zones = {
-      foo.hostAddresses = [ "10.100.200.1/24" ];
-    };
-
-    systemd.network.networks."20-ve-container1".networkConfig.DNS = "fd24::1";
-    systemd.network.networks."10-eth1" = {
-      matchConfig.Name = "eth1";
-      address = [ "fd24::1/64" ];
-      networkConfig.IPv6ProxyNDP = "yes";
-      networkConfig = {
-        IPForward = "yes";
-        IPv6AcceptRA = "yes";
-        DNS = "fd24::1";
-      };
-      routes = [
-        { routeConfig.Destination = "fd23::1/64"; }
-      ];
-    };
-
-    # FIXME probably provide a nicer API here
-    systemd.network.networks."20-ve-container0".routes = [
-      { routeConfig.Destination = "fd24::2"; }
-    ];
-
-    networking = {
-      useNetworkd = true;
-      useDHCP = false;
-      interfaces.eth0.useDHCP = true;
-    };
-
-    # `server' is supposed to use `fd24::1/64`. However the test network in QEMU
-    # doesn't take care of neighbour resolution via NDP. To work around this, `server'
-    # proxies NDP traffic of container IPs.
-    services.ndppd = {
-      enable = true;
-      proxies.eth1.rules."fd24::2/64" = {};
-    };
-
-    programs.mtr.enable = true;
-    environment.systemPackages = [ pkgs.tcpdump pkgs.tmux pkgs.dnsutils ];
-
-    # Needed to make sure that the DHCPServer of `systemd-networkd' properly works and
-    # can assign IPv4 addresses to containers.
-    time.timeZone = "Europe/Berlin";
-    networking.firewall.allowedUDPPorts = [ 53 67 68 546 547 ];
-  };
-
-  testScript = ''
-    start_all()
-
-    server.wait_for_unit("machines.target")
-    server.wait_for_unit("multi-user.target")
-    server.wait_for_unit("network-online.target")
-
-    client.wait_for_unit("network-online.target")
-    client.wait_for_unit("multi-user.target")
-
-    client.wait_for_unit("systemd-networkd-wait-online.service")
-
-    server.wait_for_unit("systemd-nspawn@container0")
-    server.wait_for_unit("systemd-nspawn@ephemeral")
-    server.wait_for_unit("systemd-networkd-wait-online.service")
-
-    with subtest("Static networking"):
-        server.execute("ping fd24::1 -c3 >&2")
-        server.execute("ping fd24::2 -c3 >&2 || true")
-        client.execute("ping fd24::1 -c3 >&2 || true")
-        server.wait_until_succeeds("ping -4 container0 -c3 >&2")
-        server.wait_until_succeeds("ping -6 container0 -c3 >&2")
-
-        server.wait_until_succeeds(
-            "curl -sSf 'http://[fd24::2]' | grep -q 'Welcome to nginx'"
-        )
-        server.succeed("curl -sSf 'http://localhost' | grep -q 'Welcome to nginx'")
-
-        server.succeed(
-            "systemd-run -M container0 --pty --quiet -- /bin/sh --login -c 'test -w /var/empty'"
-        )
-
-        client.wait_until_succeeds("ping fd24::2 -c3 >&2")
-        client.succeed("curl -sSf 'http://[fd24::2]' | grep -q 'Welcome to nginx'")
-
-        client.succeed(
-            "cat ${snakeOilPrivateKey} > privkey.snakeoil"
-        )
-        client.succeed("chmod 600 privkey.snakeoil")
-        client.wait_until_succeeds(
-            "ssh -o UserKnownHostsFile=/dev/null -o StrictHostKeyChecking=no -i privkey.snakeoil root@fd24::2 true"
-        )
-
-    with subtest("machinectl reboot"):
-        server.succeed("machinectl reboot container0")
-        server.wait_until_succeeds("ping -4 container0 -c3 >&2")
-
-    with subtest("Dynamic networking"):
-        # Test IPv4LL, DHCP & SLAAC addrs reachability.
-        server.wait_until_succeeds("ping -6 -c3 container1 >&2")
-        server.wait_until_succeeds("ping -c3 10.100.200.1 >&2")
-        server.wait_until_succeeds("ping -c3 10.100.200.10 >&2")
-
-        server.wait_until_succeeds("ping -4 -c3 container1 >&2")
-
-        server.succeed("machinectl status container1 | grep '   fd' | xargs -I % ping % -c3")
-        server.succeed(
-            "machinectl status ephemeral | grep '192.168' | cut -d: -f2 | xargs ping -c3"
-        )
-
-    with subtest("DNS"):
-        server.succeed("resolvectl query client.lan | grep fd23::1")
-        server.succeed("ping -c3 client.lan >&2")
-        server.succeed(
-            "systemd-run -M container1 --pty --quiet -- /bin/sh --login -c 'resolvectl query client.lan | grep fd23::1' >&2"
-        )
-
-        server.succeed(
-            "systemd-run -M container2 --pty --quiet /bin/sh --login -c 'resolvectl query container2 | grep 127.0.0.2' >&2"
-        )
-
-    with subtest("Ephemeral"):
-        server.wait_until_succeeds("ping ephemeral -4 -c3 >&2")
-        server.wait_until_succeeds("ping ephemeral -6 -c3 >&2")
-        server.fail(
-            "systemd-run -M ephemeral --pty --quiet -- /bin/sh --login -c 'test -e /foo'"
-        )
-
-        server.succeed("machinectl poweroff ephemeral")
-        server.wait_until_unit_stops("systemd-nspawn@ephemeral")
-        server.succeed("machinectl start ephemeral")
-
-        server.wait_until_succeeds("ping ephemeral -6 -c3 >&2")
-
-    with subtest("Public networking"):
-        server.fail("ip a | grep publicnet")
-
-        # In case of no private ethernet the container inherits the networking
-        # from the host.
-        ipdata = server.succeed(
-            "systemd-run -M publicnet --pty --quiet -- /bin/sh --login -c 'ip --json a show eth1 >&2'"
-        )
-
-        import json
-
-        data = json.loads(ipdata)[0]
-        assert any(
-            x["local"] == "fd24::1" for x in data["addr_info"] if x["family"] == "inet6"
-        )
-
-        server.succeed(
-            "systemd-run -M publicnet --pty --quiet -- /bin/sh --login -c 'ping fd23::1 -c3 >&2'"
-        )
-
-    with subtest("Credentials"):
-        server.succeed(
-            "systemd-run -M container0 --pty --quiet /bin/sh --login -c 'test -e /run/host/credentials/snens'"
-        )
-
-    with subtest("Proper sudo"):
-        server.succeed(
-            "systemd-run -M container0 --pty --quiet /bin/sh --login -c 'sudo -u root /run/current-system/sw/bin/ls'"
-        )
-
-    server.succeed("machinectl poweroff container0")
-    server.succeed("machinectl poweroff container1")
-    server.succeed("machinectl poweroff publicnet")
-    server.succeed("machinectl poweroff ephemeral")
-
-    server.wait_until_unit_stops("systemd-nspawn@container0")
-    server.wait_until_unit_stops("systemd-nspawn@container1")
-
-    client.shutdown()
-    server.shutdown()
-  '';
-})
diff --git a/nixos/tests/containers-next/basic.nix b/nixos/tests/containers-next/basic.nix
new file mode 100644
index 000000000000..2250648a5f00
--- /dev/null
+++ b/nixos/tests/containers-next/basic.nix
@@ -0,0 +1,315 @@
+import ../make-test-python.nix ({ pkgs, lib, ... }: let
+  inherit (import ../ssh-keys.nix pkgs)
+    snakeOilPrivateKey snakeOilPublicKey;
+in {
+  name = "container-tests";
+  meta = with pkgs.lib.maintainers; {
+    maintainers = [ ma27 ];
+  };
+
+  # Just an arbitrary `client'-machine to test the public endpoints
+  # of containers hosted on a different server.
+  nodes.client = { pkgs, ... }: {
+    virtualisation.vlans = [ 1 ];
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
+    networking = {
+      useNetworkd = true;
+      useDHCP = false;
+      interfaces.eth0.useDHCP = true;
+    };
+  };
+
+  # Demo server which hosts nspawn machines.
+  nodes.server = { pkgs, lib, ... }: {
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
+    networking.firewall.allowedTCPPorts = [ 80 ];
+
+    services.nginx = {
+      enable = true;
+      virtualHosts."localhost" = {
+        locations."/".proxyPass = "http://container0:80";
+      };
+    };
+
+    # Several nspawn machines to test different things:
+    # * `container0': assign ULA IPv6 address (to demonstrate public addrs) and
+    #   let nginx listen on it.
+    # * `container1': mount needed paths into the VM rather than sharing a full store.
+    nixos.containers.instances = {
+      container0 = {
+        network.v6.static = {
+          containerPool = [ "fd24::2/64" ];
+          hostAddresses = [
+            "fd24::3/64"
+          ];
+        };
+        network.v6.addrPool = lib.mkForce [];
+        credentials = [
+          {
+            id = "snens";
+            path = "${pkgs.writeText "totallysecret" "abc"}";
+          }
+        ];
+        system-config = { pkgs, ... }: {
+          environment.systemPackages = [ pkgs.tcpdump pkgs.tmux pkgs.dnsutils ];
+          networking.firewall.allowedTCPPorts = [ 80 ];
+          systemd.services.systemd-networkd.environment.SYSTEMD_LOG_LEVEL = "debug";
+          services.openssh.enable = true;
+          users.users.root.openssh.authorizedKeys.keys = [
+            snakeOilPublicKey
+          ];
+          services.nginx = {
+            enable = true;
+            virtualHosts."localhost" = {
+              listen = [
+                { addr = "[fd24::2]"; port = 80; ssl = false; }
+              ];
+            };
+          };
+        };
+      };
+      container1 = {
+        sharedNix = false;
+        nixpkgs = ../../..;
+        zone = "foo";
+        network.v6.addrPool = lib.mkForce [];
+        network.v4.addrPool = lib.mkForce [];
+        network.v4.static.containerPool = [ "10.100.200.10/24" ];
+        system-config = { pkgs, ... }: {
+          environment.systemPackages = [ pkgs.hello pkgs.nmap pkgs.dnsutils ];
+          systemd.services.systemd-networkd.environment.SYSTEMD_LOG_LEVEL = "debug";
+          systemd.network.networks."20-host0".networkConfig.DNS = "fd24::1";
+        };
+      };
+      container2 = {
+        zone = "foo";
+        network.v6.addrPool = lib.mkForce [];
+        network.v4.addrPool = lib.mkForce [];
+        network.v4.static.containerPool = [ "10.100.200.11/24" ];
+      };
+      publicnet = {};
+
+      ephemeral = {
+        ephemeral = true;
+        network = {};
+      };
+    };
+
+    systemd.nspawn.container2.execConfig.ResolvConf = "bind-host";
+
+    systemd.nspawn.publicnet.networkConfig.VirtualEthernet = "no";
+
+    nixos.containers.zones = {
+      foo.hostAddresses = [ "10.100.200.1/24" ];
+    };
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
+    networking = {
+      useNetworkd = true;
+      useDHCP = false;
+      interfaces.eth0.useDHCP = true;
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
+    programs.mtr.enable = true;
+    environment.systemPackages = [ pkgs.tcpdump pkgs.tmux pkgs.dnsutils ];
+
+    # Needed to make sure that the DHCPServer of `systemd-networkd' properly works and
+    # can assign IPv4 addresses to containers.
+    time.timeZone = "Europe/Berlin";
+    networking.firewall.allowedUDPPorts = [ 53 67 68 546 547 ];
+  };
+
+  testScript = ''
+    start_all()
+
+    server.wait_for_unit("machines.target")
+    server.wait_for_unit("multi-user.target")
+    server.wait_for_unit("network-online.target")
+
+    client.wait_for_unit("network-online.target")
+    client.wait_for_unit("multi-user.target")
+
+    client.wait_for_unit("systemd-networkd-wait-online.service")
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
+        server.succeed("curl -sSf 'http://localhost' | grep -q 'Welcome to nginx'")
+
+        server.succeed(
+            "systemd-run -M container0 --pty --quiet -- /bin/sh --login -c 'test -w /var/empty'"
+        )
+
+        client.wait_until_succeeds("ping fd24::2 -c3 >&2")
+        client.succeed("curl -sSf 'http://[fd24::2]' | grep -q 'Welcome to nginx'")
+
+        client.succeed(
+            "cat ${snakeOilPrivateKey} > privkey.snakeoil"
+        )
+        client.succeed("chmod 600 privkey.snakeoil")
+        client.wait_until_succeeds(
+            "ssh -o UserKnownHostsFile=/dev/null -o StrictHostKeyChecking=no -i privkey.snakeoil root@fd24::2 true"
+        )
+
+    with subtest("machinectl reboot"):
+        server.succeed("machinectl reboot container0")
+        server.wait_until_succeeds("ping -4 container0 -c3 >&2")
+
+    with subtest("Dynamic networking"):
+        # Test IPv4LL, DHCP & SLAAC addrs reachability.
+        server.wait_until_succeeds("ping -6 -c3 container1 >&2")
+        server.wait_until_succeeds("ping -c3 10.100.200.1 >&2")
+        server.wait_until_succeeds("ping -c3 10.100.200.10 >&2")
+
+        server.wait_until_succeeds("ping -4 -c3 container1 >&2")
+
+        server.succeed("machinectl status container1 | grep '   fd' | xargs -I % ping % -c3")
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
+        server.succeed(
+            "systemd-run -M container2 --pty --quiet /bin/sh --login -c 'resolvectl query container2 | grep 127.0.0.2' >&2"
+        )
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
+    with subtest("Credentials"):
+        server.succeed(
+            "systemd-run -M container0 --pty --quiet /bin/sh --login -c 'test -e /run/host/credentials/snens'"
+        )
+
+    with subtest("Proper sudo"):
+        server.succeed(
+            "systemd-run -M container0 --pty --quiet /bin/sh --login -c 'sudo -u root /run/current-system/sw/bin/ls'"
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
+    client.shutdown()
+    server.shutdown()
+  '';
+})
diff --git a/nixos/tests/containers-next/config-activation.nix b/nixos/tests/containers-next/config-activation.nix
new file mode 100644
index 000000000000..9fa6f0a2f497
--- /dev/null
+++ b/nixos/tests/containers-next/config-activation.nix
@@ -0,0 +1,186 @@
+import ../make-test-python.nix ({ pkgs, lib, ... }: let
+  instances.dynamic = {
+    activation.strategy = "dynamic";
+    network.v4.static.containerPool = [ "10.231.136.2/24" ];
+    network.v4.static.hostAddresses = [ "10.231.136.1/24" ];
+  };
+
+  instances.teststop = {
+    network.v4.static.containerPool = [ "10.231.137.2/24" ];
+    network.v4.static.hostAddresses = [ "10.231.137.1/24" ];
+  };
+
+  instances.restart = {
+    activation.strategy = "restart";
+    network.v4.static.containerPool = [ "10.231.138.2/24" ];
+    network.v4.static.hostAddresses = [ "10.231.138.1/24" ];
+  };
+
+  instances.reload = {
+    activation.strategy = "reload";
+    network.v4.static.containerPool = [ "10.231.139.2/24" ];
+    network.v4.static.hostAddresses = [ "10.231.139.1/24" ];
+  };
+
+  instances.none = {
+    activation.strategy = "none";
+    network.v4.static.containerPool = [ "10.231.140.2/24" ];
+    network.v4.static.hostAddresses = [ "10.231.140.1/24" ];
+  };
+
+  instances.dynamic2 = {
+    activation.strategy = "dynamic";
+    network.v4.static.containerPool = [ "10.231.141.2/24" ];
+    network.v4.static.hostAddresses = [ "10.231.141.1/24" ];
+  };
+
+  testvm = { ... }: {
+    networking = {
+      useDHCP = false;
+      useNetworkd = true;
+      interfaces.eth0.useDHCP = true;
+    };
+  };
+in {
+  name = "container-tests";
+  meta = with pkgs.lib.maintainers; {
+    maintainers = [ ma27 ];
+  };
+
+  nodes = rec {
+    base = { ... }: {
+      imports = [ testvm ];
+      nixos.containers = { inherit instances; };
+    };
+    configchange = { lib, pkgs, ... }: {
+      imports = [ testvm ];
+      nixos.containers.instances = lib.mkMerge [
+        (lib.filterAttrs (name: lib.const (name != "teststop")) instances)
+        {
+          dynamic.system-config = {
+            services.nginx = {
+              enable = true;
+              virtualHosts."localhost" = {
+                listen = [
+                  { addr = "10.231.136.2"; port = 80; ssl = false; }
+                ];
+              };
+            };
+            networking.firewall.allowedTCPPorts = [ 80 ];
+          };
+        }
+        {
+          dynamic2.system-config = {
+            services.nginx.enable = true;
+          };
+        }
+      ];
+
+      systemd.nspawn.restart.filesConfig.BindReadOnly = [ "/etc:/foo" ];
+      systemd.nspawn.reload.filesConfig.BindReadOnly = [ "/etc:/foo" ];
+    };
+    configchange2 = {
+      imports = [ configchange ];
+      systemd.nspawn.dynamic.filesConfig.BindReadOnly = [ "/etc:/foo" ];
+      nixos.containers.instances = {
+        new = {
+          network.v4.static.containerPool = [ "10.231.150.2/24" ];
+          network.v4.static.hostAddresses = [ "10.231.150.1/24" ];
+        };
+        restart = {
+          network.v4.static.containerPool = [ "10.231.151.2/24" ];
+          network.v4.static.hostAddresses = [ "10.231.151.1/24" ];
+        };
+      };
+    };
+  };
+  skipLint = true;
+
+  testScript = { nodes, ... }: let
+    change = nodes.configchange.config.system.build.toplevel;
+    change2 = nodes.configchange2.config.system.build.toplevel;
+  in ''
+    from typing import Dict, List
+    base.start()
+    base.wait_for_unit("network.target")
+    base.wait_for_unit("machines.target")
+
+    with subtest("Initial state"):
+        available = base.succeed("machinectl")
+        for i in ['dynamic', 'teststop', 'restart', 'reload']:
+            assert i in available, f"Expected machine {i} in `machinectl output!"
+
+        for j in range(136, 142):
+            base.wait_until_succeeds(f"ping -c3 10.231.{str(j)}.2 >&2")
+
+        base.fail("curl 10.231.136.2 -sSf --connect-timeout 10")
+
+        for m in ['reload', 'restart']:
+            base.fail(
+                f"systemd-run -M {m} --pty --quiet -- /bin/sh --login -c 'test -e /foo/systemd'"
+            )
+
+    with subtest("Activate changes"):
+        base.succeed("machinectl stop dynamic2")
+        act_output = base.succeed(
+            "${change}/bin/switch-to-configuration test 2>&1 | tee /dev/stderr"
+        ).split('\n')
+        base.succeed("sleep 10")
+
+        units: Dict[str, List[str]] = {}
+        for state in ['stopping', 'starting', 'restarting', 'reloading']:
+            units[state] = []
+            outline = f"{state} the following units: "
+            for line in act_output:
+                if line.startswith(outline):
+                    units[state] = line.replace(outline, "").split(', ')
+                    break
+
+        print(units)
+        assert "systemd-nspawn@reload.service" in units['reloading']
+        assert "systemd-nspawn@reload.service" not in units['restarting']
+
+        assert "systemd-nspawn@dynamic2.service" not in units['reloading']
+        assert "systemd-nspawn@dynamic2.service" not in units['restarting']
+
+        assert "systemd-nspawn@restart.service" in units['restarting']
+        assert "systemd-nspawn@restart.service" not in units['reloading']
+
+        assert "systemd-nspawn@dynamic.service" in units['reloading']
+        assert "systemd-nspawn@dynamic.service" not in units['restarting']
+
+        assert "systemd-nspawn@reload.service" not in units['starting']
+        assert "systemd-nspawn@restart.service" not in units['starting']
+        assert "systemd-nspawn@teststop.service" in units['stopping']
+        assert "systemd-nspawn@none.service" not in act_output
+
+    with subtest("Check for successful activation"):
+        base.wait_until_succeeds("curl 10.231.136.2 -sSf --connect-timeout 10")
+        base.fail("ping -c3 10.231.137.2 -c3")
+
+        base.wait_until_succeeds("ping -c3 10.231.138.2 >&2")
+        base.succeed(
+            f"systemd-run -M restart --pty --quiet -- /bin/sh --login -c 'test -e /foo/systemd'"
+        )
+
+        # A reload is forced for this machine, but a reload doesn't refresh bind mounts.
+        base.fail(
+            f"systemd-run -M reload --pty --quiet -- /bin/sh --login -c 'test -e /foo/systemd'"
+        )
+
+    with subtest("More changes"):
+        base.succeed(
+            "${change2}/bin/switch-to-configuration test 2>&1 | tee /dev/stderr"
+        )
+
+        base.wait_until_succeeds(f"ping -c3 10.231.136.2 >&2")
+
+        base.succeed(
+            f"systemd-run -M dynamic --pty --quiet -- /bin/sh --login -c 'test -e /foo/systemd'"
+        )
+
+        base.wait_until_succeeds("ping -c3 10.231.150.2 >&2")
+
+    base.shutdown()
+  '';
+})
diff --git a/nixos/tests/containers-next/imperative.nix b/nixos/tests/containers-next/imperative.nix
new file mode 100644
index 000000000000..101ccaf657c4
--- /dev/null
+++ b/nixos/tests/containers-next/imperative.nix
@@ -0,0 +1,246 @@
+import ../make-test-python.nix ({ pkgs, lib, ... }: {
+  name = "nspawn-imperative";
+  meta = with pkgs.lib.maintainers; {
+    maintainers = [ ma27 ];
+  };
+
+  nodes =
+    let
+      base = { config, pkgs, ... }: {
+        # Needed to make sure that the DHCPServer of `systemd-networkd' properly works and
+        # can assign IPv4 addresses to containers.
+        time.timeZone = "Europe/Berlin";
+        networking.firewall.allowedUDPPorts = [ 53 67 68 546 547 ];
+        environment.systemPackages = [ pkgs.nixos-nspawn pkgs.jq ];
+        nix.nixPath = [ "nixpkgs=${../../..}" ];
+        nix.useSandbox = false;
+        nix.binaryCaches = []; # don't try to access cache.nixos.org
+        virtualisation.memorySize = 4096;
+        virtualisation.writableStore = true;
+        system.extraDependencies = [ pkgs.hello ];
+
+        networking = {
+          useNetworkd = true;
+          useDHCP = false;
+          interfaces.eth0.useDHCP = true;
+          interfaces.eth1.useDHCP = true;
+        };
+
+        # from containers-imperative.nix
+        virtualisation.pathsInNixDB = let
+          emptyContainer = import ../../lib/eval-config.nix {
+            inherit (config.nixpkgs.localSystem) system;
+            modules = lib.singleton {
+              containers.foo.config = { environment.systemPackages = [ pkgs.hello ]; };
+            };
+          };
+        in with pkgs; [
+          stdenv stdenvNoCC emptyContainer.config.containers.foo.path
+          libxslt desktop-file-utils texinfo docbook5 libxml2
+          docbook_xsl_ns xorg.lndir documentation-highlighter sudo-nspawn
+          nginxStable coreutils gixy mailcap
+        ];
+      };
+    in {
+      imperativeanddeclarative = { pkgs, ... }: {
+        imports = [ base ];
+        nixos.containers.instances.bar = {
+          system-config.environment.systemPackages = [ pkgs.hello ];
+          zone = "foo";
+        };
+
+        nixos.containers.zones = {
+          foo.hostAddresses = [ "10.100.200.1/24" ];
+        };
+      };
+      onlyimperative = { pkgs, ... }: {
+        imports = [ base ];
+      };
+    };
+
+  testScript = let empty = pkgs.writeText "foo.nix" "{ nixpkgs = \"${../../..}\"; }"; in ''
+    start_all()
+
+    def create_container(vm):
+        print(vm.succeed(
+          "nixos-nspawn create foo ${pkgs.writeText "foo.nix" ''
+            {
+              nixpkgs = "${../../..}";
+              system-config = { pkgs, ... }:
+                { environment.systemPackages = [ pkgs.hello ]; };
+            }
+          ''}"
+        ))
+
+    onlyimperative.wait_for_unit("multi-user.target")
+    imperativeanddeclarative.wait_for_unit("multi-user.target")
+    imperativeanddeclarative.wait_for_unit("machines.target")
+
+    with subtest("Interactions with nixos-nspawn"):
+        onlyimperative.succeed("test -z \"$(nixos-nspawn list)\"")
+        create_container(onlyimperative)
+
+        onlyimperative.succeed("test 1 = \"$(nixos-nspawn list --json | jq 'length')\"")
+
+        onlyimperative.succeed("test 1 = \"$(nixos-nspawn list-generations foo | wc -l)\"")
+        # `nixos-nspawn` must not throw an error if nothing is specified.
+        onlyimperative.succeed("nixos-nspawn")
+
+        imperativeanddeclarative.succeed("test -z \"$(nixos-nspawn list --imperative)\"")
+        imperativeanddeclarative.fail("nixos-nspawn list-generations bar")
+        create_container(imperativeanddeclarative)
+        imperativeanddeclarative.succeed("test 2 = \"$(nixos-nspawn list --json | jq 'length')\"")
+        imperativeanddeclarative.succeed("test 1 = \"$(nixos-nspawn list --imperative --json | jq 'length')\"")
+
+    with subtest("Backtraces / error handling"):
+        out = onlyimperative.fail(
+            "nixos-nspawn --show-trace create bar ${pkgs.writeText "bar.nix" ''
+              {
+                sharedNix = false;
+                nixpkgs = "${../../..}";
+                system-config = { pkgs, ... }: {};
+              }
+            ''} 2>&1"
+        )
+
+        # expect python backtrace
+        assert 'File "/run/current-system/sw/bin/nixos-nspawn"' in out
+        # expect nix backtrace
+        assert 'Output from nix-env:        … while calling anonymous lambda' in out
+        # expect actual error
+        assert "Experimental `sharedNix'-feature isn't supported for imperative containers!" in out
+
+        # Broken state will be left around for debugging purposes,
+        # but must be cleaned up properly, when removing.
+        onlyimperative.fail(
+            "nixos-nspawn --show-trace create bar ${empty}"
+        )
+        onlyimperative.succeed("nixos-nspawn remove bar")
+        onlyimperative.succeed(
+            "nixos-nspawn create bar ${empty}"
+        )
+
+    with subtest("Update / Rollback"):
+        out = onlyimperative.fail(
+            "nixos-nspawn 2>&1 create bar23 ${pkgs.writeText "bar23.nix" ''
+              {
+                activation.strategy = "dynamic";
+                nixpkgs = "${../../..}";
+              }
+            ''}"
+        )
+
+        assert "`dynamic` is currently not supported!" in out
+        onlyimperative.succeed("systemd-run -M foo --pty --quiet /bin/sh --login -c 'hello'")
+        out = onlyimperative.succeed(
+            "nixos-nspawn update 2>&1 foo --reload --config ${pkgs.writeText "foo2.nix" ''
+              {
+                nixpkgs = "${../../..}";
+                system-config = { pkgs, ... }: {};
+              }
+            ''}"
+        )
+
+        assert "Reloading container foo" in out
+
+        onlyimperative.fail(
+            "systemd-run -M foo --pty --quiet /bin/sh --login -c 'hello'"
+        )
+
+        onlyimperative.succeed("test 2 = \"$(nixos-nspawn list-generations foo | wc -l)\"")
+        onlyimperative.succeed("nixos-nspawn rollback foo --reload")
+
+        onlyimperative.succeed("systemd-run -M foo --pty /bin/sh --login -c 'hello'")
+
+        # Existing container cannot be re-created
+        onlyimperative.fail(
+            "nixos-nspawn create foo ${empty}"
+        )
+
+    with subtest("Networking"):
+        # Container is in the host network-namespace by default, so no own IP.
+        # FIXME find out if this has changed and what we should do here.
+        #onlyimperative.fail("ping -c4 foo >&2")
+        out = onlyimperative.succeed(
+            "nixos-nspawn create foonet ${pkgs.writeText "foo2.nix" ''
+              {
+                nixpkgs = "${../../..}";
+                system-config = { pkgs, ... }: { services.nginx.enable = true; networking.firewall.allowedTCPPorts = [ 80 ]; };
+                network = {};
+              }
+            ''}"
+        )
+
+        assert "Warning: IPv6 SLAAC currently not supported for imperative containers!" in out
+
+        # RFC1918 private IP assigned via DHCP
+        onlyimperative.wait_until_succeeds("ping -c4 foonet")
+
+        onlyimperative.succeed("curl --fail -i >&2 foonet:80")
+
+        onlyimperative.succeed("test -e /etc/systemd/network/20-ve-foonet.network")
+
+        # Proper cleanup
+        onlyimperative.succeed("nixos-nspawn remove foonet")
+        onlyimperative.wait_until_fails("ping -c4 foonet")
+        onlyimperative.fail("test -e /etc/systemd/network/20-ve-foonet.network")
+
+        imperativeanddeclarative.succeed(
+            "nixos-nspawn create foozone ${pkgs.writeText "foo2.nix" ''
+              {
+                nixpkgs = "${../../..}";
+                system-config = { pkgs, ... }: { services.nginx.enable = true; networking.firewall.allowedTCPPorts = [ 80 ]; };
+                network = {};
+                zone = "foo";
+              }
+            ''}"
+        )
+
+        imperativeanddeclarative.wait_until_succeeds("ip a s vb-foozone")
+        imperativeanddeclarative.fail("ip a s ve-foozone")
+
+        # Don't start a container if zone does not exist
+        imperativeanddeclarative.fail(
+            "nixos-nspawn create foozone2 ${pkgs.writeText "foo2.nix" ''
+              {
+                nixpkgs = "${../../..}";
+                system-config = { pkgs, ... }: { services.nginx.enable = true; networking.firewall.allowedTCPPorts = [ 80 ]; };
+                network = {};
+                zone = "foo2";
+              }
+            ''}"
+        )
+
+    with subtest("Removal"):
+        onlyimperative.succeed("nixos-nspawn remove foo")
+        onlyimperative.fail("systemd-run -M foo --pty --quiet /bin/sh --login -c 'hello'")
+        onlyimperative.fail("test -e /etc/systemd/nspawn/foo.nspawn")
+
+    with subtest("Static networking"):
+        onlyimperative.succeed(
+            "nixos-nspawn create foonet2 ${pkgs.writeText "foonet2.nix" ''
+              {
+                nixpkgs = "${../../..}";
+                network.v4.static = {
+                  containerPool = [ "10.42.42.2/24" ];
+                  hostAddresses = [
+                    "10.42.42.1/24"
+                  ];
+                };
+              }
+            ''}"
+        )
+
+        onlyimperative.wait_until_succeeds("ping >&2 -c4 10.42.42.2")
+        onlyimperative.succeed("machinectl status foonet2 | grep 10.42.42.2")
+
+    with subtest("Reboot via machinectl(1)"):
+        onlyimperative.succeed("machinectl poweroff foonet2")
+        onlyimperative.wait_until_fails("ping >&2 -c4 10.42.42.2")
+        onlyimperative.succeed("machinectl start foonet2")
+        onlyimperative.wait_until_succeeds("ping >&2 -c4 10.42.42.2")
+
+    onlyimperative.shutdown()
+    imperativeanddeclarative.shutdown()
+  '';
+})
diff --git a/nixos/tests/containers-next/macvlan.nix b/nixos/tests/containers-next/macvlan.nix
new file mode 100644
index 000000000000..bdf4d1450af9
--- /dev/null
+++ b/nixos/tests/containers-next/macvlan.nix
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
+import ../make-test-python.nix ({ pkgs, lib, ... }: {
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
diff --git a/nixos/tests/containers-next/migration.nix b/nixos/tests/containers-next/migration.nix
new file mode 100644
index 000000000000..e80cf28e8976
--- /dev/null
+++ b/nixos/tests/containers-next/migration.nix
@@ -0,0 +1,238 @@
+import ../make-test-python.nix ({ pkgs, lib, ... }: let
+  hostIP = "192.168.1.1";
+  containerIP = "192.168.1.5";
+  clientIP = "192.168.1.23";
+
+  base = { lib, ... }: {
+    networking.primaryIPAddress = lib.mkForce hostIP;
+
+    # Switching network stacks entirely isn't really possible. So just reboot
+    # (to simulate the update, a bootloader which boots into the new config is needed).
+    virtualisation.useBootLoader = true;
+    virtualisation.persistentBootDisk = true;
+    boot.loader = {
+      efi.canTouchEfiVariables = false;
+      grub = {
+        enable = true;
+        version = 2;
+        efiInstallAsRemovable = true;
+        efiSupport = true;
+        device = "nodev";
+      };
+    };
+  };
+in {
+  name = "containers-migration";
+  meta = with pkgs.lib.maintainers; {
+    maintainers = [ ma27 ];
+  };
+
+  nodes = {
+    legacy = { pkgs, ... }: {
+      imports = [ base ];
+
+      networking.macvlans.mv-eth1-host = {
+        interface = "eth1";
+        mode = "bridge";
+      };
+
+      networking.interfaces.eth1.ipv4.addresses = lib.mkForce [];
+      networking.interfaces.mv-eth1-host = {
+        ipv4.addresses = [ { address = "${hostIP}"; prefixLength = 24; } ];
+      };
+
+      containers.test1 = {
+        macvlans = [ "eth1" ];
+
+        config = {
+          networking.interfaces.mv-eth1 = {
+            ipv4.addresses = [ { address = containerIP; prefixLength = 24; } ];
+          };
+          services.nginx = {
+            enable = true;
+            virtualHosts."localhost" = {
+              listen = [
+                { addr = "${containerIP}"; port = 80; ssl = false; }
+              ];
+            };
+          };
+          networking.firewall.allowedTCPPorts = [ 80 ];
+        };
+      };
+
+      containers.test2 = {
+        privateNetwork = true;
+        hostAddress = "10.231.136.1";
+        localAddress = "10.231.136.2";
+        config = {};
+      };
+    };
+
+    new = { pkgs, lib, ... }: {
+      imports = [ base ];
+
+      networking = {
+        useNetworkd = true;
+        useDHCP = false;
+        interfaces.eth0.useDHCP = true;
+      };
+
+      # Also check if old containers can co-exist
+      containers.test3 = {
+        privateNetwork = true;
+        hostAddress = "10.232.13.1";
+        localAddress = "10.232.13.2";
+        config = {};
+      };
+
+      systemd.nspawn.test1.networkConfig.MACVLAN = "eth1";
+
+      systemd.network.networks."40-eth0".linkConfig.RequiredForOnline = "no";
+
+      systemd.network.networks."40-eth1" = {
+        matchConfig.Name = "eth1";
+        networkConfig.DHCP = lib.mkForce "yes";
+        dhcpConfig.UseDNS = "no";
+        networkConfig.MACVLAN = "mv-eth1-host";
+        linkConfig.RequiredForOnline = "no";
+        address = lib.mkForce [];
+        addresses = lib.mkForce [];
+      };
+
+      systemd.network.networks."20-mv-eth1-host" = {
+        matchConfig.Name = "mv-eth1-host";
+        networkConfig.IPForward = "yes";
+        dhcpV4Config.ClientIdentifier = "mac";
+        linkConfig.RequiredForOnline = "no";
+        address = lib.mkForce [
+          "${hostIP}/24"
+        ];
+      };
+
+      systemd.network.netdevs."20-mv-eth1-host" = {
+        netdevConfig = {
+          Name = "mv-eth1-host";
+          Kind = "macvlan";
+        };
+        extraConfig = ''
+          [MACVLAN]
+          Mode=bridge
+        '';
+      };
+
+      nixos.containers.instances = {
+        test1.system-config = {
+          systemd.network = {
+            networks."10-mv-eth1" = {
+              matchConfig.Name = "mv-eth1";
+              address = [ "${containerIP}/24" ];
+            };
+            netdevs."10-mv-eth1" = {
+              netdevConfig.Name = "mv-eth1";
+              netdevConfig.Kind = "veth";
+            };
+          };
+          services.nginx = {
+            enable = true;
+            virtualHosts."localhost" = {
+              listen = [
+                { addr = "${containerIP}"; port = 80; ssl = false; }
+              ];
+            };
+          };
+          networking.firewall.allowedTCPPorts = [ 80 ];
+        };
+        test2 = {
+          network.v4.static.containerPool = [ "10.231.136.2/24" ];
+          network.v4.static.hostAddresses = [ "10.231.136.1/24" ];
+        };
+      };
+    };
+
+    client = { pkgs, lib, ... }: {
+      networking.primaryIPAddress = lib.mkForce clientIP;
+      virtualisation.vlans = [ 1 ];
+      networking = {
+        useDHCP = false;
+        interfaces.eth0.useDHCP = true;
+        interfaces.eth1.useDHCP = true;
+      };
+    };
+  };
+
+  skipLint = true;
+
+  testScript = { nodes, ... }: let
+     new = nodes.new.config.system.build.toplevel;
+  in ''
+    client.start()
+    legacy.start()
+
+    client.wait_for_unit("network-online.target")
+    legacy.wait_for_unit("network-online.target")
+
+    # For some reason /nix/var/nix/db is missing when using Grub as VM bootloader. Running
+    # this ensures it's created.
+    legacy.succeed("nix-env -q")
+    legacy.succeed("nixos-container start test1")
+    legacy.succeed("nixos-container start test2")
+
+    with subtest("Test state before migration"):
+        legacy.wait_until_succeeds("ping -c3 ${hostIP} >&2")
+        legacy.wait_until_succeeds("ping -c3 ${containerIP} >&2")
+        legacy.succeed("curl -sSf ${containerIP} | grep -q 'Welcome to nginx'")
+        legacy.wait_until_succeeds("ping -c3 10.231.136.2 >&2")
+
+        client.wait_until_succeeds("ping -c3 ${hostIP} >&2")
+        client.wait_until_succeeds("ping -c3 ${containerIP} >&2")
+        client.succeed("curl -sSf ${containerIP} | grep -q 'Welcome to nginx'")
+
+        legacy.succeed(
+            "systemd-run -M test2 --pty --quiet -- /bin/sh --login -c 'echo foobar >/root/tmpfile; sleep 1'"
+        )
+        legacy.succeed(
+            "systemd-run -M test2 --pty --quiet -- /bin/sh --login -c 'cat /root/tmpfile | grep foobar'"
+        )
+
+    with subtest("Prepare migration"):
+        legacy.succeed("machinectl poweroff test1")
+        legacy.succeed("machinectl poweroff test2")
+        legacy.wait_until_unit_stops("container@test1")
+        legacy.wait_until_unit_stops("container@test2")
+
+        legacy.succeed("mkdir -p /var/lib/machines")
+        legacy.succeed("mv /var/lib/nixos-containers/{test1,test2} /var/lib/machines")
+        legacy.succeed("test -e /var/lib/machines/test1")
+        legacy.succeed("test -e /var/lib/machines/test2")
+
+    with subtest("Activate new configuration"):
+        legacy.succeed(
+            "${new}/bin/switch-to-configuration boot --install-bootloader"
+        )
+
+        legacy.shutdown()
+        legacy.start()
+        legacy.wait_for_unit("network-online.target")
+
+        legacy.wait_until_succeeds("ping -c3 ${hostIP} >&2")
+        legacy.wait_until_succeeds("ping -c3 ${containerIP} >&2")
+        legacy.wait_until_succeeds("ping -c3 10.231.136.2 >&2")
+        client.wait_until_succeeds("ping -c3 ${hostIP} >&2")
+        client.wait_until_succeeds("ping -c3 ${containerIP} >&2")
+        client.succeed("curl -sSf ${containerIP} | grep -q 'Welcome to nginx'")
+
+        legacy.succeed(
+            "systemd-run -M test2 --pty --quiet -- /bin/sh --login -c 'cat /root/tmpfile | grep foobar'"
+        )
+
+        legacy.succeed("nixos-container start test3")
+        legacy.succeed("ping 10.232.13.1 -c3 >&2")
+        legacy.succeed("ping 10.232.13.2 -c3 >&2")
+
+    legacy.succeed("machinectl poweroff test1")
+    legacy.succeed("machinectl poweroff test2")
+
+    client.shutdown()
+    legacy.shutdown()
+  '';
+})
