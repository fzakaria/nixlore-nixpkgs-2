From: "Nick Bathum" <nickbathum@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/lib/make-multi-disk-zfs-image: expose memSize parameter
Date: Fri, 24 Feb 2023 16:02:20 +0000
Message-ID: <218043.patch.519958c94bbe@nixpkgs.nixlore.dev>
In-Reply-To: <218043@nixpkgs.nixlore.dev>
References: <218043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218043/commits/519958c94bbe5dd9a9b34f529e0a8e56afc40df1
X-GitHub-Login: addict3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

closes #178095
---
 nixos/lib/make-multi-disk-zfs-image.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/lib/make-multi-disk-zfs-image.nix b/nixos/lib/make-multi-disk-zfs-image.nix
index f9046a485a7d..ecbde44971a9 100644
--- a/nixos/lib/make-multi-disk-zfs-image.nix
+++ b/nixos/lib/make-multi-disk-zfs-image.nix
@@ -73,6 +73,9 @@
 , # Shell code executed after the VM has finished.
   postVM ? ""
 
+, # Guest memory size
+  memSize ? 1024
+
 , name ? "nixos-disk-image"
 
 , # Disk image format, one of qcow2, qcow2-compressed, vdi, vpc, raw.
@@ -242,6 +245,7 @@ let
       {
         QEMU_OPTS = "-drive file=$bootDiskImage,if=virtio,cache=unsafe,werror=report"
          + " -drive file=$rootDiskImage,if=virtio,cache=unsafe,werror=report";
+         inherit memSize;
         preVM = ''
           PATH=$PATH:${pkgs.qemu_kvm}/bin
           mkdir $out
