From: "Ryan Mulligan" <ryan@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] drbd: add nixos test
Date: Mon, 19 Apr 2021 21:24:58 +0000
Message-ID: <119904.patch.af1774297d3d@nixpkgs.nixlore.dev>
In-Reply-To: <119904@nixpkgs.nixlore.dev>
References: <119904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119904/commits/af1774297d3d0fb9b6f82d650feb57ad3f2b0f3e
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix                     |  1 +
 nixos/tests/drbd.nix                          | 86 +++++++++++++++++++
 pkgs/os-specific/linux/drbd-utils/default.nix | 15 ++--
 3 files changed, 96 insertions(+), 6 deletions(-)
 create mode 100644 nixos/tests/drbd.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 47384cf5a8a2..73a99a382ce9 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -101,6 +101,7 @@ in
   documize = handleTest ./documize.nix {};
   dokuwiki = handleTest ./dokuwiki.nix {};
   dovecot = handleTest ./dovecot.nix {};
+  drbd = handleTest ./drbd.nix {};
   ec2-config = (handleTestOn ["x86_64-linux"] ./ec2.nix {}).boot-ec2-config or {};
   ec2-nixops = (handleTestOn ["x86_64-linux"] ./ec2.nix {}).boot-ec2-nixops or {};
   ecryptfs = handleTest ./ecryptfs.nix {};
diff --git a/nixos/tests/drbd.nix b/nixos/tests/drbd.nix
new file mode 100644
index 000000000000..71cb06473583
--- /dev/null
+++ b/nixos/tests/drbd.nix
@@ -0,0 +1,86 @@
+import ./make-test-python.nix (
+  { pkgs, lib, ... }:
+  let drbdConfig =
+    { nodes, ... }:
+    {
+      virtualisation.memorySize = 2048;
+      virtualisation.emptyDiskImages = [ 1 ];
+
+      imports = [ common/user-account.nix ];
+
+      services.drbd = {
+        enable = true;
+        config = ''
+          global {
+            usage-count yes;
+          }
+
+          common {
+            net {
+              protocol C;
+            }
+          }
+
+          resource r0 {
+            volume 0 {
+              device    /dev/drbd0;
+              disk      /dev/vdb;
+              meta-disk internal;
+            }
+
+            on drbd1 {
+              address ${nodes.drbd1.config.networking.primaryIPAddress}:7789;
+            }
+
+            on drbd2 {
+              address ${nodes.drbd2.config.networking.primaryIPAddress}:7789;
+            }
+          }
+        '';
+      };
+
+      networking.firewall.allowedTCPPorts = [ 7789 ];
+    };
+  in
+  {
+    name = "drbd";
+    meta = with pkgs.lib.maintainers; {
+      maintainers = [ ryantm ];
+    };
+
+    nodes.drbd1 = drbdConfig;
+    nodes.drbd2 = drbdConfig;
+
+    testScript = { nodes }: ''
+      drbd1.start()
+      drbd2.start()
+
+      drbd1.wait_for_unit("network.target")
+      drbd2.wait_for_unit("network.target")
+
+      drbd1.succeed(
+          "drbdadm create-md r0",
+          "drbdadm up r0",
+          "drbdadm primary r0 --force",
+      )
+
+      drbd2.succeed("drbdadm create-md r0", "drbdadm up r0")
+
+      drbd1.succeed(
+          "mkfs.ext4 /dev/drbd0",
+          "mkdir -p /mnt/drbd",
+          "mount /dev/drbd0 /mnt/drbd",
+          "touch /mnt/drbd/hello",
+          "umount /mnt/drbd",
+          "drbdadm secondary r0",
+      )
+
+      drbd2.succeed(
+          "drbdadm primary r0",
+          "mkdir -p /mnt/drbd",
+          "mount /dev/drbd0 /mnt/drbd",
+          "ls /mnt/drbd/hello",
+      )
+    '';
+  }
+)
diff --git a/pkgs/os-specific/linux/drbd-utils/default.nix b/pkgs/os-specific/linux/drbd-utils/default.nix
index fda192079368..9af45582bbe7 100644
--- a/pkgs/os-specific/linux/drbd-utils/default.nix
+++ b/pkgs/os-specific/linux/drbd-utils/default.nix
@@ -1,14 +1,15 @@
 { lib
 , stdenv
-, fetchurl
-, flex
-, systemd
-, perl
-, docbook_xsl
-, libxslt
 , docbook_xml_dtd_44
 , docbook_xml_dtd_45
+, docbook_xsl
+, fetchurl
+, flex
 , kmod
+, libxslt
+, nixosTests
+, perl
+, systemd
 
 # drbd-utils are compiled twice, once with forOCF = true to extract
 # its OCF definitions for use in the ocf-resource-agents derivation,
@@ -111,6 +112,8 @@ stdenv.mkDerivation rec {
     export PATH=${systemd}/sbin:$PATH
   '';
 
+  passthru.tests.drbd = nixosTests.drbd;
+
   meta = with lib; {
     homepage = "https://linbit.com/drbd/";
     description = "DRBD userspace utilities";
