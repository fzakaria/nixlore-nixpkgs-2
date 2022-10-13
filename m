From: "Mark K Gardner" <22477669+mkgvt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/virtualisation/lxd: add support for OVS bridges to LXD
Date: Thu, 13 Oct 2022 14:51:36 +0000
Message-ID: <195818.patch.83218eaead8d@nixpkgs.nixlore.dev>
In-Reply-To: <195818@nixpkgs.nixlore.dev>
References: <195818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195818/commits/83218eaead8d9655b55f6fc25698c645367b1866
X-GitHub-Login: mkgvt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2211.section.md   |  2 ++
 nixos/modules/virtualisation/lxd.nix          | 14 +++++++-
 nixos/tests/all-tests.nix                     |  1 +
 nixos/tests/lxd-ovs.nix                       | 33 +++++++++++++++++++
 4 files changed, 49 insertions(+), 1 deletion(-)
 create mode 100644 nixos/tests/lxd-ovs.nix

diff --git a/nixos/doc/manual/release-notes/rl-2211.section.md b/nixos/doc/manual/release-notes/rl-2211.section.md
index 881501ea3de2..042329d13ad5 100644
--- a/nixos/doc/manual/release-notes/rl-2211.section.md
+++ b/nixos/doc/manual/release-notes/rl-2211.section.md
@@ -48,6 +48,8 @@ In addition to numerous new and upgraded packages, this release has the followin
   Alternatively, you can remove the `hostPlatform` line and use NixOS like you
   would in NixOS 22.05 and earlier.
 
+- LXD now supports creating Open vSwitch bridges.
+
 - PHP now defaults to PHP 8.1, updated from 8.0.
 
 - Perl has been updated to 5.36, and its core module `HTTP::Tiny` was patched to verify SSL/TLS certificates by default.
diff --git a/nixos/modules/virtualisation/lxd.nix b/nixos/modules/virtualisation/lxd.nix
index 764bb5e3b40e..bb9af88d4d88 100644
--- a/nixos/modules/virtualisation/lxd.nix
+++ b/nixos/modules/virtualisation/lxd.nix
@@ -85,6 +85,17 @@ in {
           considered failed and systemd will attempt to restart it.
         '';
       };
+
+      ovsSupport = mkOption {
+        type = types.bool;
+        default = config.virtualisation.vswitch.enable;
+        defaultText = literalExpression "config.virtualisation.vswitch.enable";
+        description = lib.mdDoc ''
+          Enables lxd to use open vswitch as a network bridge for containers.
+
+          This option is enabled by default if Open vSwitch is enabled.
+        '';
+      };
     };
   };
 
@@ -133,7 +144,8 @@ in {
       requires = [ "network-online.target" "lxd.socket"  "lxcfs.service" ];
       documentation = [ "man:lxd(1)" ];
 
-      path = optional cfg.zfsSupport config.boot.zfs.package;
+      path = (optionals cfg.zfsSupport [ config.boot.zfs.package ]) ++
+             (optionals cfg.ovsSupport [ config.virtualisation.vswitch.package ]);
 
       serviceConfig = {
         ExecStart = "@${cfg.package}/bin/lxd lxd --group lxd";
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 3b697139dc84..164ed2bca547 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -343,6 +343,7 @@ in {
   lvm2 = handleTest ./lvm2 {};
   lxd = handleTest ./lxd.nix {};
   lxd-nftables = handleTest ./lxd-nftables.nix {};
+  lxd-ovs = handleTest ./lxd-ovs.nix {};
   lxd-image-server = handleTest ./lxd-image-server.nix {};
   #logstash = handleTest ./logstash.nix {};
   lorri = handleTest ./lorri/default.nix {};
diff --git a/nixos/tests/lxd-ovs.nix b/nixos/tests/lxd-ovs.nix
new file mode 100644
index 000000000000..7fcc90cc1e7a
--- /dev/null
+++ b/nixos/tests/lxd-ovs.nix
@@ -0,0 +1,33 @@
+# This test makes sure that lxd supports creating an OVS bridge.
+
+import ./make-test-python.nix ({ pkgs, lib, ...} :
+
+{
+  name = "lxd-ovs";
+
+  meta = with pkgs.lib.maintainers; {
+    maintainers = [ patryk27 ];
+  };
+
+  nodes.machine = { lib, ... }: {
+    virtualisation = {
+      lxd.enable = true;
+      lxd.ovsSupport = true;
+      vswitch.enable = true;
+    };
+  };
+
+  testScript = ''
+    machine.wait_for_unit("sockets.target")
+    machine.wait_for_unit("lxd.service")
+    machine.wait_for_file("/var/lib/lxd/unix.socket")
+
+    # It takes additional second for lxd to settle
+    machine.sleep(1)
+
+    with subtest("Open vSwitch bridge can be created"):
+        machine.succeed("lxc network create ovsbr0 --type=bridge bridge.driver=openvswitch")
+
+    machine.execute("lxc network list")
+  '';
+})
