From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 44/79] nixos/containers-next: review fixes
Date: Tue, 05 Oct 2021 19:47:09 +0000
Message-ID: <140669.patch.b371881c706a@nixpkgs.nixlore.dev>
In-Reply-To: <140669@nixpkgs.nixlore.dev>
References: <140669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140669/commits/b371881c706a7bde3eb9601a04975cee87b09430
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Fix naming of migration test.
* Explain why `persistentBookDisk` is needed.
* Document that `jobset.nix` is only temporary and should be removed
  before merging.
* Remove superfluous `touch $out`.
---
 jobset.nix                                    |   4 +-
 .../containers-next/default.nix               |   1 -
 nixos/modules/virtualisation/qemu-vm.nix      |   4 +
 nixos/tests/all-tests.nix                     |   2 +-
 nixos/tests/container-migration.nix           | 238 ------------------
 nixos/tests/containers-migration.nix          | 238 ++++++++++++++++++
 6 files changed, 246 insertions(+), 241 deletions(-)
 delete mode 100644 nixos/tests/container-migration.nix
 create mode 100644 nixos/tests/containers-migration.nix

diff --git a/jobset.nix b/jobset.nix
index 90e2ae2a8d01..276a98029210 100644
--- a/jobset.nix
+++ b/jobset.nix
@@ -1,3 +1,5 @@
+# FIXME remove before merging!
+
 { nixpkgs }:
 let
   release = import ./nixos/release.nix {
@@ -9,7 +11,7 @@ in
 {
   container-tests = {
     general = release.tests.containers-next;
-    migration = release.tests.container-migration;
+    migration = release.tests.containers-migration;
     activation = release.tests.containers-config-activation;
     imperative = release.tests.containers-next-imperative;
   };
diff --git a/nixos/modules/virtualisation/containers-next/default.nix b/nixos/modules/virtualisation/containers-next/default.nix
index 1eb9e7a38e87..0fd27269df72 100644
--- a/nixos/modules/virtualisation/containers-next/default.nix
+++ b/nixos/modules/virtualisation/containers-next/default.nix
@@ -199,7 +199,6 @@ let
         };
       in pkgs.runCommand "bindmounts.nspawn" { }
         ''
-          touch $out
           echo "[Files]" > $out
 
           cat ${info}/store-paths | while read line
diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
index eea805c7e2e2..d29460962d75 100644
--- a/nixos/modules/virtualisation/qemu-vm.nix
+++ b/nixos/modules/virtualisation/qemu-vm.nix
@@ -671,6 +671,10 @@ in
         description = ''
           If enabled, changes written to <filename>/boot</filename> will be
           synced back to <filename>$TMPDIR/disk.img</filename>.
+
+          This is only needed if e.g. a VM test needs to change <filename>/boot</filename>,
+          e.g. to test <command>nixos-rebuild boot</command> and a subsequent
+          reboot.
         '';
       };
 
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index d035cfd969d2..b3f28db83bcc 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -74,7 +74,7 @@ in
   consul = handleTest ./consul.nix {};
   containers-next = handleTest ./containers-next.nix {};
   containers-next-imperative = handleTest ./containers-next-imperative.nix {};
-  container-migration = handleTest ./container-migration.nix {};
+  containers-migration = handleTest ./containers-migration.nix {};
   containers-config-activation = handleTest ./containers-config-activation.nix {};
   containers-bridge = handleTest ./containers-bridge.nix {};
   containers-custom-pkgs.nix = handleTest ./containers-custom-pkgs.nix {};
diff --git a/nixos/tests/container-migration.nix b/nixos/tests/container-migration.nix
deleted file mode 100644
index 4da4630bdeee..000000000000
--- a/nixos/tests/container-migration.nix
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
-  name = "container-migration";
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
-        legacy.succeed("mv /var/lib/containers/{test1,test2} /var/lib/machines")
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
diff --git a/nixos/tests/containers-migration.nix b/nixos/tests/containers-migration.nix
new file mode 100644
index 000000000000..641cbc320b30
--- /dev/null
+++ b/nixos/tests/containers-migration.nix
@@ -0,0 +1,238 @@
+import ./make-test-python.nix ({ pkgs, lib, ... }: let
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
+        legacy.succeed("mv /var/lib/containers/{test1,test2} /var/lib/machines")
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
