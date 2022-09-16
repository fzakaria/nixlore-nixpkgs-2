From: "Tako Marks" <me@github.tako.mx>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libvirtd: add zfs storage driver tests
Date: Fri, 16 Sep 2022 20:02:18 +0000
Message-ID: <191552.patch.a0f2ca21dabd@nixpkgs.nixlore.dev>
In-Reply-To: <191552@nixpkgs.nixlore.dev>
References: <191552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191552/commits/a0f2ca21dabd29e3490075f87c6ce1184a3a623e
X-GitHub-Login: Tasqa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/libvirtd.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/nixos/tests/libvirtd.nix b/nixos/tests/libvirtd.nix
index 1ab082c1e9d1..ce122682da73 100644
--- a/nixos/tests/libvirtd.nix
+++ b/nixos/tests/libvirtd.nix
@@ -12,6 +12,8 @@ import ./make-test-python.nix ({ pkgs, ... }: {
 
           libvirtd.enable = true;
         };
+        boot.supportedFilesystems = [ "zfs" ];
+        networking.hostId = "deadbeef"; # needed for zfs
         networking.nameservers = [ "192.168.122.1" ];
         security.polkit.enable = true;
         environment.systemPackages = with pkgs; [ virt-manager ];
@@ -37,6 +39,13 @@ import ./make-test-python.nix ({ pkgs, ... }: {
       virthost.succeed("virsh vol-create-as foo loop0p1 25MB")
       virthost.succeed("virsh vol-create-as foo loop0p2 50MB")
 
+    with subtest("check if virsh zfs pools work"):
+      virthost.succeed("fallocate -l100m /tmp/zfs; losetup /dev/loop1 /tmp/zfs;")
+      virthost.succeed("zpool create zfs_loop /dev/loop1")
+      virthost.succeed("virsh pool-define-as --name zfs_storagepool --source-name zfs_loop --type zfs")
+      virthost.succeed("virsh pool-start zfs_storagepool")
+      virthost.succeed("virsh vol-create-as zfs_storagepool disk1 25MB")
+
     with subtest("check if nixos install iso boots and network works"):
       virthost.succeed(
         "virt-install -n nixos --osinfo=nixos-unstable --ram=1024 --graphics=none --disk=`find ${nixosInstallISO}/iso -type f | head -n1`,readonly=on --import --noautoconsole"
