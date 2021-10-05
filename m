From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/79] nixos/tests/container-migration: init
Date: Tue, 05 Oct 2021 19:46:30 +0000
Message-ID: <140669.patch.e7278661d123@nixpkgs.nixlore.dev>
In-Reply-To: <140669@nixpkgs.nixlore.dev>
References: <140669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140669/commits/e7278661d1235ba37ebe11ac9482f5e8c3402ef2
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This test is supposed to demonstrate how to migrate a single container
to the new subsystem. Of course, docs on how to rewrite config isn't
written yet, this is mainly a POC to show that it's generally possible
by

* Deploying a new configuration (using `nixos.containers`) being
  equivalent to the old one.
* Moving the state from `/var/lib/containers` to `/var/lib/machines`.
* Rebooting the host - unfortunately - because otherwise
  `systemd-networkd` will reach an inconsistent state - at least with
  v247.

For the reboot-part I also had to change the QEMU vm-builder a bit to
actually support persistent boot-disks.
---
 nixos/modules/virtualisation/qemu-vm.nix |  11 ++
 nixos/tests/container-migration.nix      | 226 +++++++++++++++++++++++
 2 files changed, 237 insertions(+)
 create mode 100644 nixos/tests/container-migration.nix

diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
index fa3e25afb03e..d63cd5b1ec18 100644
--- a/nixos/modules/virtualisation/qemu-vm.nix
+++ b/nixos/modules/virtualisation/qemu-vm.nix
@@ -133,6 +133,7 @@ let
 
       ${lib.optionalString cfg.useBootLoader
       ''
+        ${if cfg.persistentBootDisk then "if ! test -e $TMPDIR/disk.img; then" else ""}
         # Create a writable copy/snapshot of the boot disk.
         # A writable boot disk can be booted from automatically.
         ${qemu}/bin/qemu-img create -f qcow2 -F qcow2 -b ${bootDisk}/disk.img "$TMPDIR/disk.img"
@@ -147,6 +148,7 @@ let
             chmod 0644 "$NIX_EFI_VARS"
           fi
         ''}
+        ${if cfg.persistentBootDisk then "fi" else ""}
       ''}
 
       cd "$TMPDIR"
@@ -663,6 +665,15 @@ in
           '';
       };
 
+    virtualisation.persistentBootDisk =
+      mkOption {
+        default = false;
+        description = ''
+          If enabled, changes written to <filename>/boot</filename> will be
+          synced back to <filename>$TMPDIR/disk.img</filename>.
+        '';
+      };
+
     virtualisation.useEFIBoot =
       mkOption {
         type = types.bool;
diff --git a/nixos/tests/container-migration.nix b/nixos/tests/container-migration.nix
new file mode 100644
index 000000000000..35d73274de57
--- /dev/null
+++ b/nixos/tests/container-migration.nix
@@ -0,0 +1,226 @@
+import ./make-test-python.nix ({ pkgs, lib, ... }: let
+  hostIP = "192.168.1.1";
+  containerIP = "192.168.1.5";
+  clientIP = "192.168.1.23";
+
+  base = { lib, ... }: {
+    networking.primaryIPAddress = hostIP;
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
+  name = "container-migration";
+  meta = with pkgs.stdenv.lib.maintainers; {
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
+        test1.config = {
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
+        legacy.succeed("cp -r /var/lib/containers/{test1,test2} /var/lib/machines")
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
+    legacy.succeed("machinectl poweroff test1")
+    legacy.succeed("machinectl poweroff test2")
+
+    client.shutdown()
+    legacy.shutdown()
+  '';
+})
