From: "Ben Price" <ben@brprice.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nixos/qemu-vm: load nix db if boot via bootloader
Date: Fri, 16 Jul 2021 16:35:58 +0000
Message-ID: <130383.patch.36fedd0ab71b@nixpkgs.nixlore.dev>
In-Reply-To: <130383@nixpkgs.nixlore.dev>
References: <130383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130383/commits/36fedd0ab71bb954c1ceada6a96323569878ea51
X-GitHub-Login: brprice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously, we only loaded the host's shared DB when booting the kernel
directly, since this information was transmitted via the kernel command
line given to QEMU. We now also load this when booting via a bootloader.

This is implemented via recording the path to load in the /boot
partition, and then loading it via a systemd unit. Thus it is
independent of whether we choose (e.g.) systemd-boot or grub, as opposed
to the strategy of manually mangling the kernel parameters in the
bootloader configuration.
---
 nixos/modules/virtualisation/qemu-vm.nix | 30 +++++++++++++++++++-----
 1 file changed, 24 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
index 4520408ca337..fb4fd957be27 100644
--- a/nixos/modules/virtualisation/qemu-vm.nix
+++ b/nixos/modules/virtualisation/qemu-vm.nix
@@ -284,6 +284,10 @@ let
           export NIXOS_INSTALL_BOOTLOADER=1
           ${config.system.build.toplevel}/bin/switch-to-configuration boot
 
+          # Record the nix db to load on boot (underlying nix store is shared with host)
+          # This is a poor man's symlink, as the /boot fs doesn't support true symlinks
+          echo "${regInfo}/registration" > /boot/regInfo
+
           umount /boot
         '' # */
     );
@@ -905,18 +909,32 @@ in
 
     # After booting, register the closure of the paths in
     # `virtualisation.additionalPaths' in the Nix database in the VM.  This
-    # allows Nix operations to work in the VM.  The path to the
-    # registration file is passed through the kernel command line to
-    # allow `system.build.toplevel' to be included.  (If we had a direct
-    # reference to ${regInfo} here, then we would get a cyclic
-    # dependency.)
-    boot.postBootCommands = lib.mkIf config.nix.enable
+    # allows Nix operations to work in the VM.
+    # When running without a bootloader, the path to the registration file is
+    # passed through the kernel command line to allow `system.build.toplevel'
+    # to be included.  (If we had a direct reference to ${regInfo} here, then
+    # we would get a cyclic dependency.)
+    # When running with a bootloader, we instead pass through a file in /boot,
+    # which is loaded by systemd after the fs is mounted. (This is to support
+    # both systemd-boot and grub.)
+    boot.postBootCommands = lib.mkIf (config.nix.enable && !cfg.useBootLoader)
       ''
         if [[ "$(cat /proc/cmdline)" =~ regInfo=([^ ]*) ]]; then
           ${config.nix.package.out}/bin/nix-store --load-db < ''${BASH_REMATCH[1]}
         fi
       '';
 
+    systemd.services.nix-load-db = lib.mkIf (config.nix.enable && cfg.useBootLoader) {
+        description = "Load nix db shared by host";
+        wantedBy = [ "default.target" ];
+        wants = ["boot.mount"];
+        after = ["boot.mount"];
+        serviceConfig = {
+          Type = "oneshot";
+          ExecStart = "/bin/sh -c 'cat $(cat /boot/regInfo) | ${config.nix.package.out}/bin/nix-store --load-db'";
+        };
+      };
+
     boot.initrd.availableKernelModules =
       optional cfg.writableStore "overlay"
       ++ optional (cfg.qemu.diskInterface == "scsi") "sym53c8xx";
