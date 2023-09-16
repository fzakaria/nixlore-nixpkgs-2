From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/14] nixos/tests/boot: convert ubootExtlinux to new framework
Date: Sat, 16 Sep 2023 02:07:28 +0000
Message-ID: <255404.patch.ef0150e06f52@nixpkgs.nixlore.dev>
In-Reply-To: <255404@nixpkgs.nixlore.dev>
References: <255404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255404/commits/ef0150e06f52879ef32c2b0b6713f842ccb4d0c6
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is an attempt to use the new QEMU test framework.
---
 nixos/tests/boot.nix | 20 +++++++++++++-------
 1 file changed, 13 insertions(+), 7 deletions(-)

diff --git a/nixos/tests/boot.nix b/nixos/tests/boot.nix
index ec2a9f6527c9..8551b0399086 100644
--- a/nixos/tests/boot.nix
+++ b/nixos/tests/boot.nix
@@ -123,14 +123,20 @@ in {
     ubootExtlinux = let
       sdImage = "${sd}/sd-image/${sd.imageName}";
       mutableImage = "/tmp/linked-image.qcow2";
-
-      machineConfig = pythonDict {
-        bios = "${pkgs.ubootQemuX86}/u-boot.rom";
-        qemuFlags = "-m 768 -machine type=pc,accel=tcg -drive file=${mutableImage},if=ide,format=qcow2";
-      };
     in makeTest {
       name = "boot-uboot-extlinux";
-      nodes = { };
+      meta = with maintainers; {
+        maintainers = [ raitobezarius ];
+      };
+      nodes.machine = { ... }: {
+        virtualisation = {
+          firmware = "uboot";
+          diskImage = null;
+          qemu.options = [
+            "-drive file=${mutableImage},if=ide,format=qcow2"
+          ];
+        };
+      };
       testScript = ''
         import os
 
@@ -138,7 +144,7 @@ in {
         if os.system("qemu-img create -f qcow2 -F raw -b ${sdImage} ${mutableImage}") != 0:
             raise RuntimeError("Could not create mutable linked image")
 
-        machine = create_machine(${machineConfig})
+        os.environ['NIX_DISK_IMAGE'] = "${mutableImage}"
         machine.start()
         machine.wait_for_unit("multi-user.target")
         machine.succeed("nix store verify -r --no-trust --option experimental-features nix-command /run/current-system")
