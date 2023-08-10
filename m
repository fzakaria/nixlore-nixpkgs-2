From: "Adam Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/lxd: move into subdir, use minimal init, remove sleeps
Date: Thu, 10 Aug 2023 18:12:11 +0000
Message-ID: <248395.patch.f1c0589e4c77@nixpkgs.nixlore.dev>
In-Reply-To: <248395@nixpkgs.nixlore.dev>
References: <248395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248395/commits/f1c0589e4c778cc5852a14c6776a7053177983c3
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix          |   4 +-
 nixos/tests/common/lxd/config.yaml |  24 ------
 nixos/tests/lxd-image-server.nix   |   6 +-
 nixos/tests/lxd-nftables.nix       |  51 -------------
 nixos/tests/lxd-ui.nix             |  35 ---------
 nixos/tests/lxd.nix                | 114 ----------------------------
 nixos/tests/lxd/container.nix      | 118 +++++++++++++++++++++++++++++
 nixos/tests/lxd/default.nix        |   9 +++
 nixos/tests/lxd/nftables.nix       |  51 +++++++++++++
 nixos/tests/lxd/ui.nix             |  35 +++++++++
 pkgs/tools/admin/lxd/default.nix   |   2 -
 11 files changed, 217 insertions(+), 232 deletions(-)
 delete mode 100644 nixos/tests/common/lxd/config.yaml
 delete mode 100644 nixos/tests/lxd-nftables.nix
 delete mode 100644 nixos/tests/lxd-ui.nix
 delete mode 100644 nixos/tests/lxd.nix
 create mode 100644 nixos/tests/lxd/container.nix
 create mode 100644 nixos/tests/lxd/default.nix
 create mode 100644 nixos/tests/lxd/nftables.nix
 create mode 100644 nixos/tests/lxd/ui.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 530447b99786..227d3c0e1685 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -440,10 +440,8 @@ in {
   loki = handleTest ./loki.nix {};
   luks = handleTest ./luks.nix {};
   lvm2 = handleTest ./lvm2 {};
-  lxd = handleTest ./lxd.nix {};
-  lxd-nftables = handleTest ./lxd-nftables.nix {};
+  lxd = handleTest ./lxd {};
   lxd-image-server = handleTest ./lxd-image-server.nix {};
-  lxd-ui = handleTest ./lxd-ui.nix {};
   #logstash = handleTest ./logstash.nix {};
   lorri = handleTest ./lorri/default.nix {};
   maddy = discoverTests (import ./maddy { inherit handleTest; });
diff --git a/nixos/tests/common/lxd/config.yaml b/nixos/tests/common/lxd/config.yaml
deleted file mode 100644
index 3bb667ed43f7..000000000000
--- a/nixos/tests/common/lxd/config.yaml
+++ /dev/null
@@ -1,24 +0,0 @@
-storage_pools:
-  - name: default
-    driver: dir
-    config:
-      source: /var/lxd-pool
-
-networks:
-  - name: lxdbr0
-    type: bridge
-    config:
-      ipv4.address: auto
-      ipv6.address: none
-
-profiles:
-  - name: default
-    devices:
-      eth0:
-        name: eth0
-        network: lxdbr0
-        type: nic
-      root:
-        path: /
-        pool: default
-        type: disk
diff --git a/nixos/tests/lxd-image-server.nix b/nixos/tests/lxd-image-server.nix
index e5a292b61bd9..d0afa495a5b1 100644
--- a/nixos/tests/lxd-image-server.nix
+++ b/nixos/tests/lxd-image-server.nix
@@ -61,14 +61,14 @@ in {
     machine.wait_for_unit("lxd.service")
     machine.wait_for_file("/var/lib/lxd/unix.socket")
 
-    # It takes additional second for lxd to settle
-    machine.sleep(1)
+    # Wait for lxd to settle
+    machine.succeed("lxd waitready")
 
     # lxd expects the pool's directory to already exist
     machine.succeed("mkdir /var/lxd-pool")
 
     machine.succeed(
-        "cat ${./common/lxd/config.yaml} | lxd init --preseed"
+        "lxd init --minimal"
     )
 
     machine.succeed(
diff --git a/nixos/tests/lxd-nftables.nix b/nixos/tests/lxd-nftables.nix
deleted file mode 100644
index 293065001567..000000000000
--- a/nixos/tests/lxd-nftables.nix
+++ /dev/null
@@ -1,51 +0,0 @@
-# This test makes sure that lxd stops implicitly depending on iptables when
-# user enabled nftables.
-#
-# It has been extracted from `lxd.nix` for clarity, and because switching from
-# iptables to nftables requires a full reboot, which is a bit hard inside NixOS
-# tests.
-
-import ./make-test-python.nix ({ pkgs, ...} : {
-  name = "lxd-nftables";
-
-  meta = with pkgs.lib.maintainers; {
-    maintainers = [ patryk27 ];
-  };
-
-  nodes.machine = { lib, ... }: {
-    virtualisation = {
-      lxd.enable = true;
-    };
-
-    networking = {
-      firewall.enable = false;
-      nftables.enable = true;
-      nftables.ruleset = ''
-        table inet filter {
-          chain incoming {
-            type filter hook input priority 0;
-            policy accept;
-          }
-
-          chain forward {
-            type filter hook forward priority 0;
-            policy accept;
-          }
-
-          chain output {
-            type filter hook output priority 0;
-            policy accept;
-          }
-        }
-      '';
-    };
-  };
-
-  testScript = ''
-    machine.wait_for_unit("network.target")
-
-    with subtest("When nftables are enabled, lxd doesn't depend on iptables anymore"):
-        machine.succeed("lsmod | grep nf_tables")
-        machine.fail("lsmod | grep ip_tables")
-  '';
-})
diff --git a/nixos/tests/lxd-ui.nix b/nixos/tests/lxd-ui.nix
deleted file mode 100644
index 19eaa226c0bf..000000000000
--- a/nixos/tests/lxd-ui.nix
+++ /dev/null
@@ -1,35 +0,0 @@
-import ./make-test-python.nix ({ pkgs, lib, ... }: {
-  name = "lxd-ui";
-
-  meta = with pkgs.lib.maintainers; {
-    maintainers = [ jnsgruk ];
-  };
-
-  nodes.machine = { lib, ... }: {
-    virtualisation = {
-      lxd.enable = true;
-      lxd.ui.enable = true;
-    };
-
-    environment.systemPackages = [ pkgs.curl ];
-  };
-
-  testScript = ''
-    machine.wait_for_unit("sockets.target")
-    machine.wait_for_unit("lxd.service")
-    machine.wait_for_file("/var/lib/lxd/unix.socket")
-
-    # Wait for lxd to settle
-    machine.succeed("lxd waitready")
-
-    # Configure LXC listen address
-    machine.succeed("lxc config set core.https_address :8443")
-    machine.succeed("systemctl restart lxd")
-
-    # Check that the LXD_UI environment variable is populated in the systemd unit
-    machine.succeed("cat /etc/systemd/system/lxd.service | grep 'LXD_UI'")
-
-    # Ensure the endpoint returns an HTML page with 'LXD UI' in the title
-    machine.succeed("curl -kLs https://localhost:8443/ui | grep '<title>LXD UI</title>'")
-  '';
-})
diff --git a/nixos/tests/lxd.nix b/nixos/tests/lxd.nix
deleted file mode 100644
index 2c2c19e0eecf..000000000000
--- a/nixos/tests/lxd.nix
+++ /dev/null
@@ -1,114 +0,0 @@
-import ./make-test-python.nix ({ pkgs, lib, ... } :
-
-let
-  lxd-image = import ../release.nix {
-    configuration = {
-      # Building documentation makes the test unnecessarily take a longer time:
-      documentation.enable = lib.mkForce false;
-
-      # Our tests require `grep` & friends:
-      environment.systemPackages = with pkgs; [ busybox ];
-    };
-  };
-
-  lxd-image-metadata = lxd-image.lxdMeta.${pkgs.stdenv.hostPlatform.system};
-  lxd-image-rootfs = lxd-image.lxdImage.${pkgs.stdenv.hostPlatform.system};
-
-in {
-  name = "lxd";
-
-  meta = with pkgs.lib.maintainers; {
-    maintainers = [ patryk27 ];
-  };
-
-  nodes.machine = { lib, ... }: {
-    virtualisation = {
-      diskSize = 4096;
-
-      # Since we're testing `limits.cpu`, we've gotta have a known number of
-      # cores to lean on
-      cores = 2;
-
-      # Ditto, for `limits.memory`
-      memorySize = 512;
-
-      lxc.lxcfs.enable = true;
-      lxd.enable = true;
-    };
-  };
-
-  testScript = ''
-    machine.wait_for_unit("sockets.target")
-    machine.wait_for_unit("lxd.service")
-    machine.wait_for_file("/var/lib/lxd/unix.socket")
-
-    # It takes additional second for lxd to settle
-    machine.sleep(1)
-
-    # lxd expects the pool's directory to already exist
-    machine.succeed("mkdir /var/lxd-pool")
-
-    machine.succeed(
-        "cat ${./common/lxd/config.yaml} | lxd init --preseed"
-    )
-
-    machine.succeed(
-        "lxc image import ${lxd-image-metadata}/*/*.tar.xz ${lxd-image-rootfs}/*/*.tar.xz --alias nixos"
-    )
-
-    with subtest("Container can be managed"):
-        machine.succeed("lxc launch nixos container")
-        machine.sleep(5)
-        machine.succeed("echo true | lxc exec container /run/current-system/sw/bin/bash -")
-        machine.succeed("lxc exec container true")
-        machine.succeed("lxc delete -f container")
-
-    with subtest("Container is mounted with lxcfs inside"):
-        machine.succeed("lxc launch nixos container")
-        machine.sleep(5)
-
-        ## ---------- ##
-        ## limits.cpu ##
-
-        machine.succeed("lxc config set container limits.cpu 1")
-        machine.succeed("lxc restart container")
-        machine.sleep(5)
-
-        assert (
-            "1"
-            == machine.succeed("lxc exec container grep -- -c ^processor /proc/cpuinfo").strip()
-        )
-
-        machine.succeed("lxc config set container limits.cpu 2")
-        machine.succeed("lxc restart container")
-        machine.sleep(5)
-
-        assert (
-            "2"
-            == machine.succeed("lxc exec container grep -- -c ^processor /proc/cpuinfo").strip()
-        )
-
-        ## ------------- ##
-        ## limits.memory ##
-
-        machine.succeed("lxc config set container limits.memory 64MB")
-        machine.succeed("lxc restart container")
-        machine.sleep(5)
-
-        assert (
-            "MemTotal:          62500 kB"
-            == machine.succeed("lxc exec container grep -- MemTotal /proc/meminfo").strip()
-        )
-
-        machine.succeed("lxc config set container limits.memory 128MB")
-        machine.succeed("lxc restart container")
-        machine.sleep(5)
-
-        assert (
-            "MemTotal:         125000 kB"
-            == machine.succeed("lxc exec container grep -- MemTotal /proc/meminfo").strip()
-        )
-
-        machine.succeed("lxc delete -f container")
-  '';
-})
diff --git a/nixos/tests/lxd/container.nix b/nixos/tests/lxd/container.nix
new file mode 100644
index 000000000000..9e56f6e41e05
--- /dev/null
+++ b/nixos/tests/lxd/container.nix
@@ -0,0 +1,118 @@
+import ../make-test-python.nix ({ pkgs, lib, ... } :
+
+let
+  lxd-image = import ../../release.nix {
+    configuration = {
+      # Building documentation makes the test unnecessarily take a longer time:
+      documentation.enable = lib.mkForce false;
+
+      # Our tests require `grep` & friends:
+      environment.systemPackages = with pkgs; [ busybox ];
+    };
+  };
+
+  lxd-image-metadata = lxd-image.lxdMeta.${pkgs.stdenv.hostPlatform.system};
+  lxd-image-rootfs = lxd-image.lxdImage.${pkgs.stdenv.hostPlatform.system};
+
+in {
+  name = "lxd";
+
+  meta = with pkgs.lib.maintainers; {
+    maintainers = [ patryk27 ];
+  };
+
+  nodes.machine = { lib, ... }: {
+    virtualisation = {
+      diskSize = 4096;
+
+      # Since we're testing `limits.cpu`, we've gotta have a known number of
+      # cores to lean on
+      cores = 2;
+
+      # Ditto, for `limits.memory`
+      memorySize = 512;
+
+      lxc.lxcfs.enable = true;
+      lxd.enable = true;
+    };
+  };
+
+  testScript = ''
+    def instance_is_up(_) -> bool:
+      status, _ = machine.execute("lxc exec container --disable-stdin --force-interactive /run/current-system/sw/bin/true")
+      return status == 0
+
+    machine.wait_for_unit("sockets.target")
+    machine.wait_for_unit("lxd.service")
+    machine.wait_for_file("/var/lib/lxd/unix.socket")
+
+    # Wait for lxd to settle
+    machine.succeed("lxd waitready")
+
+    machine.succeed("lxd init --minimal")
+
+    machine.succeed(
+        "lxc image import ${lxd-image-metadata}/*/*.tar.xz ${lxd-image-rootfs}/*/*.tar.xz --alias nixos"
+    )
+
+    with subtest("Container can be managed"):
+        machine.succeed("lxc launch nixos container")
+        with machine.nested("Waiting for instance to start and be usable"):
+          retry(instance_is_up)
+        machine.succeed("echo true | lxc exec container /run/current-system/sw/bin/bash -")
+        machine.succeed("lxc delete -f container")
+
+    with subtest("Container is mounted with lxcfs inside"):
+        machine.succeed("lxc launch nixos container")
+        with machine.nested("Waiting for instance to start and be usable"):
+            retry(instance_is_up)
+
+        ## ---------- ##
+        ## limits.cpu ##
+
+        machine.succeed("lxc config set container limits.cpu 1")
+        machine.succeed("lxc restart container")
+        with machine.nested("Waiting for instance to start and be usable"):
+            retry(instance_is_up)
+
+        assert (
+            "1"
+            == machine.succeed("lxc exec container grep -- -c ^processor /proc/cpuinfo").strip()
+        )
+
+        machine.succeed("lxc config set container limits.cpu 2")
+        machine.succeed("lxc restart container")
+        with machine.nested("Waiting for instance to start and be usable"):
+            retry(instance_is_up)
+
+        assert (
+            "2"
+            == machine.succeed("lxc exec container grep -- -c ^processor /proc/cpuinfo").strip()
+        )
+
+        ## ------------- ##
+        ## limits.memory ##
+
+        machine.succeed("lxc config set container limits.memory 64MB")
+        machine.succeed("lxc restart container")
+        with machine.nested("Waiting for instance to start and be usable"):
+            retry(instance_is_up)
+
+        assert (
+            "MemTotal:          62500 kB"
+            == machine.succeed("lxc exec container grep -- MemTotal /proc/meminfo").strip()
+        )
+
+        machine.succeed("lxc config set container limits.memory 128MB")
+        machine.succeed("lxc restart container")
+        with machine.nested("Waiting for instance to start and be usable"):
+            retry(instance_is_up)
+
+        assert (
+            "MemTotal:         125000 kB"
+            == machine.succeed("lxc exec container grep -- MemTotal /proc/meminfo").strip()
+        )
+
+        machine.succeed("lxc delete -f container")
+  '';
+})
diff --git a/nixos/tests/lxd/default.nix b/nixos/tests/lxd/default.nix
new file mode 100644
index 000000000000..2e34907d7936
--- /dev/null
+++ b/nixos/tests/lxd/default.nix
@@ -0,0 +1,9 @@
+{
+  system ? builtins.currentSystem,
+  config ? {},
+  pkgs ? import ../../.. {inherit system config;},
+}: {
+  container = import ./container.nix {inherit system pkgs;};
+  nftables = import ./nftables.nix {inherit system pkgs;};
+  ui = import ./ui.nix {inherit system pkgs;};
+}
diff --git a/nixos/tests/lxd/nftables.nix b/nixos/tests/lxd/nftables.nix
new file mode 100644
index 000000000000..b85caa9eb368
--- /dev/null
+++ b/nixos/tests/lxd/nftables.nix
@@ -0,0 +1,51 @@
+# This test makes sure that lxd stops implicitly depending on iptables when
+# user enabled nftables.
+#
+# It has been extracted from `lxd.nix` for clarity, and because switching from
+# iptables to nftables requires a full reboot, which is a bit hard inside NixOS
+# tests.
+
+import ../make-test-python.nix ({ pkgs, ...} : {
+  name = "lxd-nftables";
+
+  meta = with pkgs.lib.maintainers; {
+    maintainers = [ patryk27 ];
+  };
+
+  nodes.machine = { lib, ... }: {
+    virtualisation = {
+      lxd.enable = true;
+    };
+
+    networking = {
+      firewall.enable = false;
+      nftables.enable = true;
+      nftables.ruleset = ''
+        table inet filter {
+          chain incoming {
+            type filter hook input priority 0;
+            policy accept;
+          }
+
+          chain forward {
+            type filter hook forward priority 0;
+            policy accept;
+          }
+
+          chain output {
+            type filter hook output priority 0;
+            policy accept;
+          }
+        }
+      '';
+    };
+  };
+
+  testScript = ''
+    machine.wait_for_unit("network.target")
+
+    with subtest("When nftables are enabled, lxd doesn't depend on iptables anymore"):
+        machine.succeed("lsmod | grep nf_tables")
+        machine.fail("lsmod | grep ip_tables")
+  '';
+})
diff --git a/nixos/tests/lxd/ui.nix b/nixos/tests/lxd/ui.nix
new file mode 100644
index 000000000000..86cb30d8c2b6
--- /dev/null
+++ b/nixos/tests/lxd/ui.nix
@@ -0,0 +1,35 @@
+import ../make-test-python.nix ({ pkgs, lib, ... }: {
+  name = "lxd-ui";
+
+  meta = with pkgs.lib.maintainers; {
+    maintainers = [ jnsgruk ];
+  };
+
+  nodes.machine = { lib, ... }: {
+    virtualisation = {
+      lxd.enable = true;
+      lxd.ui.enable = true;
+    };
+
+    environment.systemPackages = [ pkgs.curl ];
+  };
+
+  testScript = ''
+    machine.wait_for_unit("sockets.target")
+    machine.wait_for_unit("lxd.service")
+    machine.wait_for_file("/var/lib/lxd/unix.socket")
+
+    # Wait for lxd to settle
+    machine.succeed("lxd waitready")
+
+    # Configure LXC listen address
+    machine.succeed("lxc config set core.https_address :8443")
+    machine.succeed("systemctl restart lxd")
+
+    # Check that the LXD_UI environment variable is populated in the systemd unit
+    machine.succeed("cat /etc/systemd/system/lxd.service | grep 'LXD_UI'")
+
+    # Ensure the endpoint returns an HTML page with 'LXD UI' in the title
+    machine.succeed("curl -kLs https://localhost:8443/ui | grep '<title>LXD UI</title>'")
+  '';
+})
diff --git a/pkgs/tools/admin/lxd/default.nix b/pkgs/tools/admin/lxd/default.nix
index 02bf8cbd4e6c..427d60f3edf6 100644
--- a/pkgs/tools/admin/lxd/default.nix
+++ b/pkgs/tools/admin/lxd/default.nix
@@ -76,8 +76,6 @@ buildGoModule rec {
   '';
 
   passthru.tests.lxd = nixosTests.lxd;
-  passthru.tests.lxd-nftables = nixosTests.lxd-nftables;
-  passthru.tests.lxd-ui = nixosTests.lxd-ui;
   passthru.ui = callPackage ./ui.nix { };
   passthru.updateScript = gitUpdater {
     url = "https://github.com/canonical/lxd.git";
