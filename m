From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] treewide: fix renamed kernel options
Date: Wed, 26 Oct 2022 14:52:22 +0000
Message-ID: <197916.patch.22222294da36@nixpkgs.nixlore.dev>
In-Reply-To: <197916@nixpkgs.nixlore.dev>
References: <197916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197916/commits/22222294da3642eef10bd14ff0ba34edfce65c47
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/configuration/config-file.section.md  |  2 +-
 .../manual/configuration/linux-kernel.chapter.md | 16 ++++++++--------
 .../manual/configuration/modularity.section.md   |  4 ++--
 .../installation/building-nixos.chapter.md       |  6 +++---
 .../manual/installation/installing.chapter.md    |  2 +-
 .../doc/manual/manpages/nixos-generate-config.8  |  2 +-
 .../doc/manual/release-notes/rl-1603.section.md  |  2 +-
 .../doc/manual/release-notes/rl-2111.section.md  |  2 +-
 nixos/lib/make-multi-disk-zfs-image.nix          |  2 +-
 nixos/lib/make-single-disk-zfs-image.nix         |  2 +-
 .../scripts/azure-new/examples/basic/system.nix  |  2 +-
 nixos/maintainers/scripts/ec2/amazon-image.nix   |  2 +-
 nixos/modules/config/zram.nix                    |  2 +-
 nixos/modules/hardware/all-firmware.nix          |  2 +-
 nixos/modules/hardware/device-tree.nix           |  4 ++--
 nixos/modules/hardware/i2c.nix                   |  2 +-
 nixos/modules/hardware/network/ath-user-regd.nix |  2 +-
 nixos/modules/hardware/network/b43.nix           |  2 +-
 nixos/modules/hardware/new-lg4ff.nix             |  4 ++--
 nixos/modules/hardware/opengl.nix                |  4 ++--
 nixos/modules/hardware/openrazer.nix             |  4 ++--
 nixos/modules/hardware/pcmcia.nix                |  2 +-
 nixos/modules/hardware/raid/hpsa.nix             |  2 +-
 nixos/modules/hardware/steam-hardware.nix        |  2 +-
 nixos/modules/hardware/system-76.nix             |  6 +++---
 nixos/modules/hardware/tuxedo-keyboard.nix       |  4 ++--
 nixos/modules/hardware/uinput.nix                |  2 +-
 nixos/modules/hardware/video/amdgpu-pro.nix      |  4 ++--
 nixos/modules/hardware/video/bumblebee.nix       |  4 ++--
 .../hardware/video/capture/mwprocapture.nix      |  4 ++--
 nixos/modules/hardware/video/displaylink.nix     |  4 ++--
 nixos/modules/hardware/video/nvidia.nix          | 12 ++++++------
 .../modules/hardware/video/webcam/facetimehd.nix |  4 ++--
 nixos/modules/hardware/video/webcam/ipu6.nix     |  2 +-
 nixos/modules/hardware/xone.nix                  |  2 +-
 nixos/modules/hardware/xpadneo.nix               |  6 +++---
 ...tallation-cd-graphical-plasma5-new-kernel.nix |  2 +-
 .../installation-cd-minimal-new-kernel.nix       |  2 +-
 nixos/modules/installer/cd-dvd/iso-image.nix     |  4 ++--
 nixos/modules/installer/netboot/netboot.nix      |  2 +-
 .../sd-card/sd-image-aarch64-new-kernel.nix      |  2 +-
 .../sd-card/sd-image-armv7l-multiplatform.nix    |  2 +-
 .../installer/sd-card/sd-image-raspberrypi.nix   |  2 +-
 .../installer/tools/nixos-generate-config.pl     |  6 +++---
 nixos/modules/profiles/hardened.nix              |  2 +-
 nixos/modules/profiles/qemu-guest.nix            |  2 +-
 nixos/modules/programs/appgate-sdp.nix           |  2 +-
 nixos/modules/programs/atop.nix                  |  4 ++--
 nixos/modules/programs/cdemu.nix                 |  4 ++--
 nixos/modules/programs/droidcam.nix              |  4 ++--
 nixos/modules/programs/nbd.nix                   |  2 +-
 nixos/modules/programs/sysdig.nix                |  2 +-
 nixos/modules/programs/systemtap.nix             |  2 +-
 nixos/modules/programs/usbtop.nix                |  2 +-
 nixos/modules/security/lock-kernel-modules.nix   |  4 ++--
 nixos/modules/services/audio/alsa.nix            |  2 +-
 nixos/modules/services/audio/jack.nix            |  2 +-
 .../services/cluster/kubernetes/kubelet.nix      |  2 +-
 .../modules/services/cluster/patroni/default.nix |  2 +-
 .../services/desktops/system76-scheduler.nix     |  4 ++--
 nixos/modules/services/hardware/ddccontrol.nix   |  2 +-
 nixos/modules/services/hardware/joycond.nix      |  2 +-
 .../modules/services/hardware/nvidia-optimus.nix |  4 ++--
 nixos/modules/services/hardware/openrgb.nix      |  2 +-
 nixos/modules/services/hardware/rasdaemon.nix    |  2 +-
 .../hardware/sane_extra_backends/dsseries.nix    |  2 +-
 nixos/modules/services/hardware/throttled.nix    |  2 +-
 nixos/modules/services/hardware/tlp.nix          |  2 +-
 nixos/modules/services/hardware/udev.nix         |  2 +-
 nixos/modules/services/hardware/undervolt.nix    |  2 +-
 nixos/modules/services/misc/autofs.nix           |  2 +-
 nixos/modules/services/misc/mbpfan.nix           |  2 +-
 nixos/modules/services/misc/xmrig.nix            |  2 +-
 nixos/modules/services/monitoring/hdaps.nix      |  2 +-
 .../services/network-filesystems/cachefilesd.nix |  2 +-
 .../services/network-filesystems/drbd.nix        |  2 +-
 .../network-filesystems/openafs/client.nix       |  4 ++--
 .../network-filesystems/orangefs/client.nix      |  2 +-
 nixos/modules/services/networking/cjdns.nix      |  2 +-
 nixos/modules/services/networking/expressvpn.nix |  2 +-
 .../services/networking/firewall-iptables.nix    |  2 +-
 nixos/modules/services/networking/firewall.nix   |  4 ++--
 nixos/modules/services/networking/hans.nix       |  2 +-
 nixos/modules/services/networking/iodine.nix     |  2 +-
 .../services/networking/iscsi/initiator.nix      |  2 +-
 .../services/networking/iscsi/root-initiator.nix |  2 +-
 .../modules/services/networking/iscsi/target.nix |  2 +-
 nixos/modules/services/networking/ivpn.nix       |  2 +-
 .../services/networking/jibri/default.nix        |  2 +-
 .../modules/services/networking/mullvad-vpn.nix  |  2 +-
 nixos/modules/services/networking/multipath.nix  |  4 ++--
 nixos/modules/services/networking/nat.nix        |  2 +-
 nixos/modules/services/networking/nbd.nix        |  2 +-
 nixos/modules/services/networking/netbird.nix    |  2 +-
 .../services/networking/networkmanager.nix       |  2 +-
 nixos/modules/services/networking/openvpn.nix    |  2 +-
 nixos/modules/services/networking/softether.nix  |  2 +-
 nixos/modules/services/networking/wg-quick.nix   |  2 +-
 nixos/modules/services/networking/wireguard.nix  |  2 +-
 .../modules/services/security/hologram-agent.nix |  2 +-
 nixos/modules/services/video/frigate.nix         |  2 +-
 nixos/modules/services/video/v4l2-relayd.nix     |  4 ++--
 nixos/modules/services/x11/clight.nix            |  2 +-
 nixos/modules/services/x11/hardware/digimend.nix |  2 +-
 nixos/modules/system/activation/bootspec.nix     |  6 +++---
 nixos/modules/system/activation/top-level.nix    |  4 ++--
 nixos/modules/system/boot/initrd-network.nix     |  2 +-
 nixos/modules/system/boot/initrd-openvpn.nix     |  2 +-
 .../boot/loader/systemd-boot/systemd-boot.nix    |  2 +-
 nixos/modules/system/boot/luksroot.nix           |  2 +-
 nixos/modules/system/boot/networkd.nix           |  2 +-
 nixos/modules/system/boot/stage-1.nix            | 10 ++++++----
 nixos/modules/system/boot/systemd/initrd.nix     |  6 +++---
 nixos/modules/system/boot/uvesafb.nix            |  6 +++---
 nixos/modules/tasks/cpu-freq.nix                 |  4 ++--
 nixos/modules/tasks/filesystems/apfs.nix         |  4 ++--
 nixos/modules/tasks/filesystems/bcachefs.nix     |  2 +-
 nixos/modules/tasks/filesystems/btrfs.nix        |  4 ++--
 nixos/modules/tasks/filesystems/exfat.nix        |  2 +-
 nixos/modules/tasks/filesystems/jfs.nix          |  2 +-
 nixos/modules/tasks/filesystems/nfs.nix          |  2 +-
 nixos/modules/tasks/filesystems/reiserfs.nix     |  2 +-
 nixos/modules/tasks/filesystems/unionfs-fuse.nix |  2 +-
 nixos/modules/tasks/filesystems/vboxsf.nix       |  2 +-
 nixos/modules/tasks/filesystems/vfat.nix         |  2 +-
 nixos/modules/tasks/filesystems/zfs.nix          | 10 +++++-----
 nixos/modules/tasks/lvm.nix                      |  6 +++---
 nixos/modules/tasks/network-interfaces.nix       |  2 +-
 .../modules/tasks/scsi-link-power-management.nix |  2 +-
 nixos/modules/virtualisation/amazon-image.nix    |  4 ++--
 nixos/modules/virtualisation/anbox.nix           |  4 ++--
 nixos/modules/virtualisation/azure-agent.nix     |  2 +-
 nixos/modules/virtualisation/azure-common.nix    |  2 +-
 nixos/modules/virtualisation/containers.nix      |  2 +-
 nixos/modules/virtualisation/cri-o.nix           |  2 +-
 .../virtualisation/digital-ocean-config.nix      |  4 ++--
 nixos/modules/virtualisation/docker.nix          |  2 +-
 .../virtualisation/google-compute-config.nix     |  4 ++--
 nixos/modules/virtualisation/hyperv-guest.nix    |  6 +++---
 nixos/modules/virtualisation/kvmgt.nix           |  4 ++--
 nixos/modules/virtualisation/libvirtd.nix        |  2 +-
 nixos/modules/virtualisation/linode-config.nix   |  4 ++--
 nixos/modules/virtualisation/lxd.nix             |  2 +-
 .../modules/virtualisation/nixos-containers.nix  |  4 ++--
 nixos/modules/virtualisation/openvswitch.nix     |  2 +-
 nixos/modules/virtualisation/parallels-guest.nix |  8 ++++----
 nixos/modules/virtualisation/qemu-vm.nix         |  2 +-
 .../modules/virtualisation/virtualbox-guest.nix  |  2 +-
 nixos/modules/virtualisation/virtualbox-host.nix |  4 ++--
 nixos/modules/virtualisation/vmware-guest.nix    |  2 +-
 nixos/modules/virtualisation/vmware-host.nix     |  4 ++--
 nixos/modules/virtualisation/waydroid.nix        |  4 ++--
 nixos/modules/virtualisation/xen-dom0.nix        |  4 ++--
 nixos/modules/virtualisation/xen-domU.nix        |  2 +-
 nixos/tests/boot-stage1.nix                      |  6 +++---
 nixos/tests/ceph-multi-node.nix                  |  2 +-
 nixos/tests/ceph-single-node-bluestore.nix       |  2 +-
 nixos/tests/ceph-single-node.nix                 |  2 +-
 nixos/tests/chrony-ptp.nix                       |  2 +-
 nixos/tests/cockroachdb.nix                      |  2 +-
 nixos/tests/connman.nix                          |  2 +-
 nixos/tests/containers-names.nix                 |  2 +-
 nixos/tests/ecryptfs.nix                         |  2 +-
 nixos/tests/env.nix                              |  2 +-
 nixos/tests/firefox.nix                          |  2 +-
 nixos/tests/hardened.nix                         |  6 +++---
 nixos/tests/initrd-secrets.nix                   |  2 +-
 nixos/tests/installer.nix                        |  2 +-
 nixos/tests/kernel-generic.nix                   |  2 +-
 nixos/tests/kernel-latest-ath-user-regd.nix      |  2 +-
 nixos/tests/login.nix                            |  2 +-
 nixos/tests/lvm2/systemd-stage-1.nix             |  2 +-
 nixos/tests/mpd.nix                              |  2 +-
 nixos/tests/networking.nix                       |  2 +-
 nixos/tests/systemd-analyze.nix                  |  2 +-
 nixos/tests/systemd-initrd-modprobe.nix          |  2 +-
 nixos/tests/systemd-initrd-swraid.nix            |  2 +-
 nixos/tests/virtualbox.nix                       |  2 +-
 nixos/tests/wireguard/wg-quick.nix               |  2 +-
 nixos/tests/wpa_supplicant.nix                   |  2 +-
 nixos/tests/zfs.nix                              |  2 +-
 181 files changed, 264 insertions(+), 262 deletions(-)

diff --git a/nixos/doc/manual/configuration/config-file.section.md b/nixos/doc/manual/configuration/config-file.section.md
index b010026c5828..fd1f8f034897 100644
--- a/nixos/doc/manual/configuration/config-file.section.md
+++ b/nixos/doc/manual/configuration/config-file.section.md
@@ -145,7 +145,7 @@ Lists
     separated by whitespace, like this:
 
     ```nix
-    boot.kernelModules = [ "fuse" "kvm-intel" "coretemp" ];
+    boot.kernel.modules = [ "fuse" "kvm-intel" "coretemp" ];
     ```
 
     List elements can be any other type, e.g. sets:
diff --git a/nixos/doc/manual/configuration/linux-kernel.chapter.md b/nixos/doc/manual/configuration/linux-kernel.chapter.md
index f5bce99dd1bb..a57ea670d08e 100644
--- a/nixos/doc/manual/configuration/linux-kernel.chapter.md
+++ b/nixos/doc/manual/configuration/linux-kernel.chapter.md
@@ -1,11 +1,11 @@
 # Linux Kernel {#sec-kernel-config}
 
 You can override the Linux kernel and associated packages using the
-option `boot.kernelPackages`. For instance, this selects the Linux 3.10
+option `boot.kernel.packages`. For instance, this selects the Linux 3.10
 kernel:
 
 ```nix
-boot.kernelPackages = pkgs.linuxKernel.packages.linux_3_10;
+boot.kernel.packages = pkgs.linuxKernel.packages.linux_3_10;
 ```
 
 Note that this not only replaces the kernel, but also packages that are
@@ -56,17 +56,17 @@ something as a kernel module).
 
 Kernel modules for hardware devices are generally loaded automatically
 by `udev`. You can force a module to be loaded via
-[](#opt-boot.kernelModules), e.g.
+[](#opt-boot.kernel.modules), e.g.
 
 ```nix
-boot.kernelModules = [ "fuse" "kvm-intel" "coretemp" ];
+boot.kernel.modules = [ "fuse" "kvm-intel" "coretemp" ];
 ```
 
 If the module is required early during the boot (e.g. to mount the root
-file system), you can use [](#opt-boot.initrd.kernelModules):
+file system), you can use [](#opt-boot.initrd.kernel.modules):
 
 ```nix
-boot.initrd.kernelModules = [ "cifs" ];
+boot.initrd.kernel.modules = [ "cifs" ];
 ```
 
 This causes the specified modules and their dependencies to be added to
@@ -108,7 +108,7 @@ affect the generated configuration. You can also build a custom version of Linux
 To use your custom kernel package in your NixOS configuration, set
 
 ```nix
-boot.kernelPackages = pkgs.linuxPackagesFor yourCustomKernel;
+boot.kernel.packages = pkgs.linuxPackagesFor yourCustomKernel;
 ```
 
 Note that this method will use the common configuration defined in `pkgs/os-specific/linux/kernel/common-config.nix`,
@@ -167,7 +167,7 @@ version *that is supported by ZFS* like this:
 
 ```nix
 {
-  boot.kernelPackages = pkgs.zfs.latestCompatibleLinuxPackages;
+  boot.kernel.packages = pkgs.zfs.latestCompatibleLinuxPackages;
 }
 ```
 
diff --git a/nixos/doc/manual/configuration/modularity.section.md b/nixos/doc/manual/configuration/modularity.section.md
index 2eff15387987..b126ed58e9b4 100644
--- a/nixos/doc/manual/configuration/modularity.section.md
+++ b/nixos/doc/manual/configuration/modularity.section.md
@@ -42,7 +42,7 @@ merged last, so for list-type options, it will appear at the end of the
 merged list. If you want it to appear first, you can use `mkBefore`:
 
 ```nix
-boot.kernelModules = mkBefore [ "kvm-intel" ];
+boot.kernel.modules = mkBefore [ "kvm-intel" ];
 ```
 
 This causes the `kvm-intel` kernel module to be loaded before any other
@@ -98,7 +98,7 @@ out:
 $ nixos-option services.xserver.enable
 true
 
-$ nixos-option boot.kernelModules
+$ nixos-option boot.kernel.modules
 [ "tun" "ipv6" "loop" ... ]
 ```
 
diff --git a/nixos/doc/manual/installation/building-nixos.chapter.md b/nixos/doc/manual/installation/building-nixos.chapter.md
index 7b0b5ea1c447..435c31d4193e 100644
--- a/nixos/doc/manual/installation/building-nixos.chapter.md
+++ b/nixos/doc/manual/installation/building-nixos.chapter.md
@@ -48,10 +48,10 @@ file at `modules/installer/cd-dvd/installation-cd-graphical-gnome-macbook.nix`:
 {
   imports = [ ./installation-cd-graphical-gnome.nix ];
 
-  boot.initrd.kernelModules = [ "wl" ];
+  boot.initrd.kernel.modules = [ "wl" ];
 
-  boot.kernelModules = [ "kvm-intel" "wl" ];
-  boot.extraModulePackages = [ config.boot.kernelPackages.broadcom_sta ];
+  boot.kernel.modules = [ "kvm-intel" "wl" ];
+  boot.extraModulePackages = [ config.boot.kernel.packages.broadcom_sta ];
 }
 ```
 
diff --git a/nixos/doc/manual/installation/installing.chapter.md b/nixos/doc/manual/installation/installing.chapter.md
index 53cf9ed14c33..0f40687497d3 100644
--- a/nixos/doc/manual/installation/installing.chapter.md
+++ b/nixos/doc/manual/installation/installing.chapter.md
@@ -467,7 +467,7 @@ Use the following commands:
 
     ::: {.note}
     Depending on your hardware configuration or type of file system, you
-    may need to set the option `boot.initrd.kernelModules` to include
+    may need to set the option `boot.initrd.kernel.modules` to include
     the kernel modules that are necessary for mounting the root file
     system, otherwise the installed system will not be able to boot. (If
     this happens, boot from the installation media again, mount the
diff --git a/nixos/doc/manual/manpages/nixos-generate-config.8 b/nixos/doc/manual/manpages/nixos-generate-config.8
index 1b95599e156a..c9218f923855 100644
--- a/nixos/doc/manual/manpages/nixos-generate-config.8
+++ b/nixos/doc/manual/manpages/nixos-generate-config.8
@@ -111,7 +111,7 @@ might look like this:
     ];
 
   boot.initrd.availableKernelModules = [ "ehci_hcd" "ahci" ];
-  boot.kernelModules = [ "kvm-intel" ];
+  boot.kernel.modules = [ "kvm-intel" ];
   boot.extraModulePackages = [ ];
 
   fileSystems."/" =
diff --git a/nixos/doc/manual/release-notes/rl-1603.section.md b/nixos/doc/manual/release-notes/rl-1603.section.md
index 532a16f937b0..03d63048c694 100644
--- a/nixos/doc/manual/release-notes/rl-1603.section.md
+++ b/nixos/doc/manual/release-notes/rl-1603.section.md
@@ -244,7 +244,7 @@ When upgrading from a previous release, please be aware of the following incompa
   error: path ‘/nix/store/*-broadcom-sta-*’ does not exist and cannot be created
   ```
 
-  you should either re-run `nixos-generate-config` or manually replace `"${config.boot.kernelPackages.broadcom_sta}"` by `config.boot.kernelPackages.broadcom_sta` in your `/etc/nixos/hardware-configuration.nix`. More discussion is on [ the github issue](https://github.com/NixOS/nixpkgs/pull/12595).
+  you should either re-run `nixos-generate-config` or manually replace `"${config.boot.kernel.packages.broadcom_sta}"` by `config.boot.kernel.packages.broadcom_sta` in your `/etc/nixos/hardware-configuration.nix`. More discussion is on [ the github issue](https://github.com/NixOS/nixpkgs/pull/12595).
 
 - The `services.xserver.startGnuPGAgent` option has been removed. GnuPG 2.1.x changed the way the gpg-agent works, and that new approach no longer requires (or even supports) the "start everything as a child of the agent" scheme we've implemented in NixOS for older versions. To configure the gpg-agent for your X session, add the following code to `~/.bashrc` or some file that's sourced when your shell is started:
 
diff --git a/nixos/doc/manual/release-notes/rl-2111.section.md b/nixos/doc/manual/release-notes/rl-2111.section.md
index 159881a0ac4c..7934bbdb64b6 100644
--- a/nixos/doc/manual/release-notes/rl-2111.section.md
+++ b/nixos/doc/manual/release-notes/rl-2111.section.md
@@ -517,7 +517,7 @@ In addition to numerous new and upgraded packages, this release has the followin
 
 - The [services.syncoid.enable](options.html#opt-services.syncoid.enable) module now properly drops ZFS permissions after usage. Before it delegated permissions to whole pools instead of datasets and didn't clean up after execution. You can manually look this up for your pools by running `zfs allow your-pool-name` and use `zfs unallow syncoid your-pool-name` to clean this up.
 
-- Zfs: `latestCompatibleLinuxPackages` is now exported on the zfs package. One can use `boot.kernelPackages = config.boot.zfs.package.latestCompatibleLinuxPackages;` to always track the latest compatible kernel with a given version of zfs.
+- Zfs: `latestCompatibleLinuxPackages` is now exported on the zfs package. One can use `boot.kernel.packages = config.boot.zfs.package.latestCompatibleLinuxPackages;` to always track the latest compatible kernel with a given version of zfs.
 
 - Nginx will use the value of `sslTrustedCertificate` if provided for a virtual host, even if `enableACME` is set. This is useful for providers not using the same certificate to sign OCSP responses and server certificates.
 
diff --git a/nixos/lib/make-multi-disk-zfs-image.nix b/nixos/lib/make-multi-disk-zfs-image.nix
index 077bb8f22707..b4fb52c260cb 100644
--- a/nixos/lib/make-multi-disk-zfs-image.nix
+++ b/nixos/lib/make-multi-disk-zfs-image.nix
@@ -120,7 +120,7 @@ let
   };
 
   modulesTree = pkgs.aggregateModules
-    (with config.boot.kernelPackages; [ kernel zfs ]);
+    (with config.boot.kernel.packages; [ kernel zfs ]);
 
   tools = lib.makeBinPath (
     with pkgs; [
diff --git a/nixos/lib/make-single-disk-zfs-image.nix b/nixos/lib/make-single-disk-zfs-image.nix
index a3564f9a8b68..7af9a9b35a7b 100644
--- a/nixos/lib/make-single-disk-zfs-image.nix
+++ b/nixos/lib/make-single-disk-zfs-image.nix
@@ -105,7 +105,7 @@ let
   };
 
   modulesTree = pkgs.aggregateModules
-    (with config.boot.kernelPackages; [ kernel zfs ]);
+    (with config.boot.kernel.packages; [ kernel zfs ]);
 
   tools = lib.makeBinPath (
     with pkgs; [
diff --git a/nixos/maintainers/scripts/azure-new/examples/basic/system.nix b/nixos/maintainers/scripts/azure-new/examples/basic/system.nix
index d283742701d1..d6fdde71ed6e 100644
--- a/nixos/maintainers/scripts/azure-new/examples/basic/system.nix
+++ b/nixos/maintainers/scripts/azure-new/examples/basic/system.nix
@@ -22,7 +22,7 @@ in
   virtualisation.azureImage.diskSize = 2500;
 
   system.stateVersion = "20.03";
-  boot.kernelPackages = pkgs.linuxPackages_latest;
+  boot.kernel.packages = pkgs.linuxPackages_latest;
 
   # test user doesn't have a password
   services.openssh.passwordAuthentication = false;
diff --git a/nixos/maintainers/scripts/ec2/amazon-image.nix b/nixos/maintainers/scripts/ec2/amazon-image.nix
index d12339bca1f8..f442b238c51a 100644
--- a/nixos/maintainers/scripts/ec2/amazon-image.nix
+++ b/nixos/maintainers/scripts/ec2/amazon-image.nix
@@ -15,7 +15,7 @@ in {
   # https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/nvme-ebs-volumes.html#timeout-nvme-ebs-volumes
   config.boot.kernelParams =
     let timeout =
-      if pkgs.lib.versionAtLeast config.boot.kernelPackages.kernel.version "4.15"
+      if pkgs.lib.versionAtLeast config.boot.kernel.packages.kernel.version "4.15"
       then "4294967295"
       else  "255";
     in [ "nvme_core.io_timeout=${timeout}" ];
diff --git a/nixos/modules/config/zram.nix b/nixos/modules/config/zram.nix
index 991387ea9b2b..3c4116dee6f4 100644
--- a/nixos/modules/config/zram.nix
+++ b/nixos/modules/config/zram.nix
@@ -112,7 +112,7 @@ in
 
     # Disabling this for the moment, as it would create and mkswap devices twice,
     # once in stage 2 boot, and again when the zram-reloader service starts.
-    # boot.kernelModules = [ "zram" ];
+    # boot.kernel.modules = [ "zram" ];
 
     systemd.packages = [ pkgs.zram-generator ];
     systemd.services."systemd-zram-setup@".path = [ pkgs.util-linux ]; # for mkswap
diff --git a/nixos/modules/hardware/all-firmware.nix b/nixos/modules/hardware/all-firmware.nix
index 75247286368b..d9ef52bc754e 100644
--- a/nixos/modules/hardware/all-firmware.nix
+++ b/nixos/modules/hardware/all-firmware.nix
@@ -63,7 +63,7 @@ in {
         sof-firmware
         libreelec-dvb-firmware
       ] ++ optional pkgs.stdenv.hostPlatform.isAarch raspberrypiWirelessFirmware
-        ++ optionals (versionOlder config.boot.kernelPackages.kernel.version "4.13") [
+        ++ optionals (versionOlder config.boot.kernel.packages.kernel.version "4.13") [
         rtl8723bs-firmware
       ];
       hardware.wirelessRegulatoryDatabase = true;
diff --git a/nixos/modules/hardware/device-tree.nix b/nixos/modules/hardware/device-tree.nix
index c568f52ab677..2af812de94d3 100644
--- a/nixos/modules/hardware/device-tree.nix
+++ b/nixos/modules/hardware/device-tree.nix
@@ -116,8 +116,8 @@ in
         };
 
         kernelPackage = mkOption {
-          default = config.boot.kernelPackages.kernel;
-          defaultText = literalExpression "config.boot.kernelPackages.kernel";
+          default = config.boot.kernel.packages.kernel;
+          defaultText = literalExpression "config.boot.kernel.packages.kernel";
           example = literalExpression "pkgs.linux_latest";
           type = types.path;
           description = lib.mdDoc ''
diff --git a/nixos/modules/hardware/i2c.nix b/nixos/modules/hardware/i2c.nix
index 9a5a2e44813e..a2faeeda7022 100644
--- a/nixos/modules/hardware/i2c.nix
+++ b/nixos/modules/hardware/i2c.nix
@@ -25,7 +25,7 @@ in
 
   config = mkIf cfg.enable {
 
-    boot.kernelModules = [ "i2c-dev" ];
+    boot.kernel.modules = [ "i2c-dev" ];
 
     users.groups = mkIf (cfg.group == "i2c") {
       i2c = { };
diff --git a/nixos/modules/hardware/network/ath-user-regd.nix b/nixos/modules/hardware/network/ath-user-regd.nix
index a7f023d26ce7..22dcfa25f2a8 100644
--- a/nixos/modules/hardware/network/ath-user-regd.nix
+++ b/nixos/modules/hardware/network/ath-user-regd.nix
@@ -2,7 +2,7 @@
 
 with lib;
 let
-  kernelVersion = config.boot.kernelPackages.kernel.version;
+  kernelVersion = config.boot.kernel.packages.kernel.version;
   linuxKernelMinVersion = "5.8";
   kernelPatch = pkgs.kernelPatches.ath_regd_optional // {
     extraConfig = ''
diff --git a/nixos/modules/hardware/network/b43.nix b/nixos/modules/hardware/network/b43.nix
index 7f045f7b70f9..d8959ee4ef99 100644
--- a/nixos/modules/hardware/network/b43.nix
+++ b/nixos/modules/hardware/network/b43.nix
@@ -2,7 +2,7 @@
 
 with lib;
 
-let kernelVersion = config.boot.kernelPackages.kernel.version; in
+let kernelVersion = config.boot.kernel.packages.kernel.version; in
 
 {
 
diff --git a/nixos/modules/hardware/new-lg4ff.nix b/nixos/modules/hardware/new-lg4ff.nix
index fac376eb7a75..eeae6e2d1df2 100644
--- a/nixos/modules/hardware/new-lg4ff.nix
+++ b/nixos/modules/hardware/new-lg4ff.nix
@@ -4,7 +4,7 @@ with lib;
 
 let
   cfg = config.hardware.new-lg4ff;
-  kernelPackages = config.boot.kernelPackages;
+  kernelPackages = config.boot.kernel.packages;
 in {
   options.hardware.new-lg4ff = {
     enable = mkOption {
@@ -21,7 +21,7 @@ in {
   config = lib.mkIf cfg.enable {
     boot = {
       extraModulePackages = [ kernelPackages.new-lg4ff ];
-      kernelModules = [ "hid-logitech-new" ];
+      kernel.modules = [ "hid-logitech-new" ];
     };
   };
 
diff --git a/nixos/modules/hardware/opengl.nix b/nixos/modules/hardware/opengl.nix
index 0ff018ddc47d..5cf2fec3a9b6 100644
--- a/nixos/modules/hardware/opengl.nix
+++ b/nixos/modules/hardware/opengl.nix
@@ -6,7 +6,7 @@ let
 
   cfg = config.hardware.opengl;
 
-  kernelPackages = config.boot.kernelPackages;
+  kernelPackages = config.boot.kernel.packages;
 
   videoDrivers = config.services.xserver.videoDrivers;
 
@@ -133,7 +133,7 @@ in
       { assertion = cfg.driSupport32Bit -> pkgs.stdenv.isx86_64;
         message = "Option driSupport32Bit only makes sense on a 64-bit system.";
       }
-      { assertion = cfg.driSupport32Bit -> (config.boot.kernelPackages.kernel.features.ia32Emulation or false);
+      { assertion = cfg.driSupport32Bit -> (config.boot.kernel.packages.kernel.features.ia32Emulation or false);
         message = "Option driSupport32Bit requires a kernel that supports 32bit emulation";
       }
     ];
diff --git a/nixos/modules/hardware/openrazer.nix b/nixos/modules/hardware/openrazer.nix
index aaa4000e758f..189018c26445 100644
--- a/nixos/modules/hardware/openrazer.nix
+++ b/nixos/modules/hardware/openrazer.nix
@@ -4,7 +4,7 @@ with lib;
 
 let
   cfg = config.hardware.openrazer;
-  kernelPackages = config.boot.kernelPackages;
+  kernelPackages = config.boot.kernel.packages;
 
   toPyBoolStr = b: if b then "True" else "False";
 
@@ -108,7 +108,7 @@ in
 
   config = mkIf cfg.enable {
     boot.extraModulePackages = [ kernelPackages.openrazer ];
-    boot.kernelModules = drivers;
+    boot.kernel.modules = drivers;
 
     # Makes the man pages available so you can successfully run
     # > systemctl --user help openrazer-daemon
diff --git a/nixos/modules/hardware/pcmcia.nix b/nixos/modules/hardware/pcmcia.nix
index f7a5565d773e..b5a6cb943c03 100644
--- a/nixos/modules/hardware/pcmcia.nix
+++ b/nixos/modules/hardware/pcmcia.nix
@@ -49,7 +49,7 @@ in
 
   config = mkIf config.hardware.pcmcia.enable {
 
-    boot.kernelModules = [ "pcmcia" ];
+    boot.kernel.modules = [ "pcmcia" ];
 
     services.udev.packages = [ pcmciaUtils ];
 
diff --git a/nixos/modules/hardware/raid/hpsa.nix b/nixos/modules/hardware/raid/hpsa.nix
index 2934cd19a8c1..426a613530a7 100644
--- a/nixos/modules/hardware/raid/hpsa.nix
+++ b/nixos/modules/hardware/raid/hpsa.nix
@@ -56,7 +56,7 @@ in {
 
   config = mkIf config.hardware.raid.HPSmartArray.enable {
 
-    boot.initrd.kernelModules = [ "sg" ]; /* hpssacli wants it */
+    boot.initrd.kernel.modules = [ "sg" ]; /* hpssacli wants it */
     boot.initrd.availableKernelModules = [ "hpsa" ];
 
     environment.systemPackages = [ hpssacli ];
diff --git a/nixos/modules/hardware/steam-hardware.nix b/nixos/modules/hardware/steam-hardware.nix
index 07edf6870390..d08d0ce3f1f5 100644
--- a/nixos/modules/hardware/steam-hardware.nix
+++ b/nixos/modules/hardware/steam-hardware.nix
@@ -27,6 +27,6 @@ in
     #
     # If the udev rules are not triggered, some controllers won't work with
     # steam.
-    boot.kernelModules = [ "uinput" ];
+    boot.kernel.modules = [ "uinput" ];
   };
 }
diff --git a/nixos/modules/hardware/system-76.nix b/nixos/modules/hardware/system-76.nix
index 3fb2c10a6e3b..ebc4d723c245 100644
--- a/nixos/modules/hardware/system-76.nix
+++ b/nixos/modules/hardware/system-76.nix
@@ -5,13 +5,13 @@ let
   cfg = config.hardware.system76;
   opt = options.hardware.system76;
 
-  kpkgs = config.boot.kernelPackages;
+  kpkgs = config.boot.kernel.packages;
   modules = [ "system76" "system76-io" ] ++ (optional (versionOlder kpkgs.kernel.version "5.5") "system76-acpi");
   modulePackages = map (m: kpkgs.${m}) modules;
   moduleConfig = mkIf cfg.kernel-modules.enable {
     boot.extraModulePackages = modulePackages;
 
-    boot.kernelModules = modules;
+    boot.kernel.modules = modules;
 
     services.udev.packages = modulePackages;
   };
@@ -36,7 +36,7 @@ let
     };
   };
 
-  power-pkg = config.boot.kernelPackages.system76-power;
+  power-pkg = config.boot.kernel.packages.system76-power;
   powerConfig = mkIf cfg.power-daemon.enable {
     # Make system76-power usable by root from the command line.
     environment.systemPackages = [ power-pkg ];
diff --git a/nixos/modules/hardware/tuxedo-keyboard.nix b/nixos/modules/hardware/tuxedo-keyboard.nix
index 3ae876bd1f18..cb111cfe3c83 100644
--- a/nixos/modules/hardware/tuxedo-keyboard.nix
+++ b/nixos/modules/hardware/tuxedo-keyboard.nix
@@ -4,7 +4,7 @@ with lib;
 
 let
   cfg = config.hardware.tuxedo-keyboard;
-  tuxedo-keyboard = config.boot.kernelPackages.tuxedo-keyboard;
+  tuxedo-keyboard = config.boot.kernel.packages.tuxedo-keyboard;
 in
   {
     options.hardware.tuxedo-keyboard = {
@@ -29,7 +29,7 @@ in
 
     config = mkIf cfg.enable
     {
-      boot.kernelModules = ["tuxedo_keyboard"];
+      boot.kernel.modules = ["tuxedo_keyboard"];
       boot.extraModulePackages = [ tuxedo-keyboard ];
     };
   }
diff --git a/nixos/modules/hardware/uinput.nix b/nixos/modules/hardware/uinput.nix
index 15fa66b8d83c..d37d98fd7b77 100644
--- a/nixos/modules/hardware/uinput.nix
+++ b/nixos/modules/hardware/uinput.nix
@@ -8,7 +8,7 @@ in {
   };
 
   config = lib.mkIf cfg.enable {
-    boot.kernelModules = [ "uinput" ];
+    boot.kernel.modules = [ "uinput" ];
 
     users.groups.uinput = {};
 
diff --git a/nixos/modules/hardware/video/amdgpu-pro.nix b/nixos/modules/hardware/video/amdgpu-pro.nix
index 299a30b0629b..966014c96f70 100644
--- a/nixos/modules/hardware/video/amdgpu-pro.nix
+++ b/nixos/modules/hardware/video/amdgpu-pro.nix
@@ -10,7 +10,7 @@ let
 
   enabled = elem "amdgpu-pro" drivers;
 
-  package = config.boot.kernelPackages.amdgpu-pro;
+  package = config.boot.kernel.packages.amdgpu-pro;
   package32 = pkgs.pkgsi686Linux.linuxPackages.amdgpu-pro.override { kernel = null; };
 
   opengl = config.hardware.opengl;
@@ -32,7 +32,7 @@ in
 
     boot.extraModulePackages = [ package.kmod ];
 
-    boot.kernelPackages = pkgs.linuxKernel.packagesFor
+    boot.kernel.packages = pkgs.linuxKernel.packagesFor
       (pkgs.linuxKernel.kernels.linux_5_10.override {
         structuredExtraConfig = {
           DEVICE_PRIVATE = kernel.yes;
diff --git a/nixos/modules/hardware/video/bumblebee.nix b/nixos/modules/hardware/video/bumblebee.nix
index 75f71d499e66..54ecc59885d2 100644
--- a/nixos/modules/hardware/video/bumblebee.nix
+++ b/nixos/modules/hardware/video/bumblebee.nix
@@ -4,7 +4,7 @@ with lib;
 let
   cfg = config.hardware.bumblebee;
 
-  kernel = config.boot.kernelPackages;
+  kernel = config.boot.kernel.packages;
 
   useNvidia = cfg.driver == "nvidia";
 
@@ -76,7 +76,7 @@ in
 
   config = mkIf cfg.enable {
     boot.blacklistedKernelModules = [ "nvidia-drm" "nvidia" "nouveau" ];
-    boot.kernelModules = optional useBbswitch "bbswitch";
+    boot.kernel.modules = optional useBbswitch "bbswitch";
     boot.extraModulePackages = optional useBbswitch kernel.bbswitch ++ optional useNvidia kernel.nvidia_x11.bin;
 
     environment.systemPackages = [ bumblebee primus ];
diff --git a/nixos/modules/hardware/video/capture/mwprocapture.nix b/nixos/modules/hardware/video/capture/mwprocapture.nix
index ddd3f3ec7f32..36045c69d4b4 100644
--- a/nixos/modules/hardware/video/capture/mwprocapture.nix
+++ b/nixos/modules/hardware/video/capture/mwprocapture.nix
@@ -6,7 +6,7 @@ let
 
   cfg = config.hardware.mwProCapture;
 
-  kernelPackages = config.boot.kernelPackages;
+  kernelPackages = config.boot.kernel.packages;
 
 in
 
@@ -16,7 +16,7 @@ in
 
   config = mkIf cfg.enable {
 
-    boot.kernelModules = [ "ProCapture" ];
+    boot.kernel.modules = [ "ProCapture" ];
 
     environment.systemPackages = [ kernelPackages.mwprocapture ];
 
diff --git a/nixos/modules/hardware/video/displaylink.nix b/nixos/modules/hardware/video/displaylink.nix
index 912f53da836a..fda6cbad4405 100644
--- a/nixos/modules/hardware/video/displaylink.nix
+++ b/nixos/modules/hardware/video/displaylink.nix
@@ -6,7 +6,7 @@ let
 
   enabled = elem "displaylink" config.services.xserver.videoDrivers;
 
-  evdi = config.boot.kernelPackages.evdi;
+  evdi = config.boot.kernel.packages.evdi;
 
   displaylink = pkgs.displaylink.override {
     inherit evdi;
@@ -19,7 +19,7 @@ in
   config = mkIf enabled {
 
     boot.extraModulePackages = [ evdi ];
-    boot.kernelModules = [ "evdi" ];
+    boot.kernel.modules = [ "evdi" ];
 
     environment.etc."X11/xorg.conf.d/40-displaylink.conf".text = ''
       Section "OutputClass"
diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix
index e72194653f30..cb1270c2e240 100644
--- a/nixos/modules/hardware/video/nvidia.nix
+++ b/nixos/modules/hardware/video/nvidia.nix
@@ -226,12 +226,12 @@ in
 
     hardware.nvidia.package = lib.mkOption {
       type = types.package;
-      default = config.boot.kernelPackages.nvidiaPackages.stable;
-      defaultText = literalExpression "config.boot.kernelPackages.nvidiaPackages.stable";
+      default = config.boot.kernel.packages.nvidiaPackages.stable;
+      defaultText = literalExpression "config.boot.kernel.packages.nvidiaPackages.stable";
       description = lib.mdDoc ''
         The NVIDIA X11 derivation to use.
       '';
-      example = literalExpression "config.boot.kernelPackages.nvidiaPackages.legacy_340";
+      example = literalExpression "config.boot.kernel.packages.nvidiaPackages.legacy_340";
     };
 
     hardware.nvidia.open = lib.mkOption {
@@ -457,14 +457,14 @@ in
     hardware.firmware = lib.optional cfg.open nvidia_x11.firmware;
 
     # nvidia-uvm is required by CUDA applications.
-    boot.kernelModules = [ "nvidia-uvm" ] ++
+    boot.kernel.modules = [ "nvidia-uvm" ] ++
       optionals config.services.xserver.enable [ "nvidia" "nvidia_modeset" "nvidia_drm" ];
 
     # If requested enable modesetting via kernel parameter.
     boot.kernelParams = optional (offloadCfg.enable || cfg.modesetting.enable) "nvidia-drm.modeset=1"
       ++ optional cfg.powerManagement.enable "nvidia.NVreg_PreserveVideoMemoryAllocations=1"
       ++ optional cfg.open "nvidia.NVreg_OpenRmEnableUnsupportedGpus=1"
-      ++ optional (config.boot.kernelPackages.kernel.kernelAtLeast "6.2" && !ibtSupport) "ibt=off";
+      ++ optional (config.boot.kernel.packages.kernel.kernelAtLeast "6.2" && !ibtSupport) "ibt=off";
 
     services.udev.extraRules =
       ''
@@ -475,7 +475,7 @@ in
         KERNEL=="nvidia_uvm", RUN+="${pkgs.runtimeShell} -c 'mknod -m 666 /dev/nvidia-uvm c $$(grep nvidia-uvm /proc/devices | cut -d \  -f 1) 0'"
         KERNEL=="nvidia_uvm", RUN+="${pkgs.runtimeShell} -c 'mknod -m 666 /dev/nvidia-uvm-tools c $$(grep nvidia-uvm /proc/devices | cut -d \  -f 1) 1'"
       '' + optionalString cfg.powerManagement.finegrained (
-      optionalString (versionOlder config.boot.kernelPackages.kernel.version "5.5") ''
+      optionalString (versionOlder config.boot.kernel.packages.kernel.version "5.5") ''
         # Remove NVIDIA USB xHCI Host Controller devices, if present
         ACTION=="add", SUBSYSTEM=="pci", ATTR{vendor}=="0x10de", ATTR{class}=="0x0c0330", ATTR{remove}="1"
 
diff --git a/nixos/modules/hardware/video/webcam/facetimehd.nix b/nixos/modules/hardware/video/webcam/facetimehd.nix
index 480c636aa0d9..c170cbbe8842 100644
--- a/nixos/modules/hardware/video/webcam/facetimehd.nix
+++ b/nixos/modules/hardware/video/webcam/facetimehd.nix
@@ -6,7 +6,7 @@ let
 
   cfg = config.hardware.facetimehd;
 
-  kernelPackages = config.boot.kernelPackages;
+  kernelPackages = config.boot.kernel.packages;
 
 in
 
@@ -28,7 +28,7 @@ in
 
   config = mkIf cfg.enable {
 
-    boot.kernelModules = [ "facetimehd" ];
+    boot.kernel.modules = [ "facetimehd" ];
 
     boot.blacklistedKernelModules = [ "bdc_pci" ];
 
diff --git a/nixos/modules/hardware/video/webcam/ipu6.nix b/nixos/modules/hardware/video/webcam/ipu6.nix
index fce78cda34c7..37d713dcc35e 100644
--- a/nixos/modules/hardware/video/webcam/ipu6.nix
+++ b/nixos/modules/hardware/video/webcam/ipu6.nix
@@ -25,7 +25,7 @@ in
 
   config = mkIf cfg.enable {
 
-    boot.extraModulePackages = with config.boot.kernelPackages; [
+    boot.extraModulePackages = with config.boot.kernel.packages; [
       ipu6-drivers
     ];
 
diff --git a/nixos/modules/hardware/xone.nix b/nixos/modules/hardware/xone.nix
index 211d3fce8679..e8cc6e1da9a4 100644
--- a/nixos/modules/hardware/xone.nix
+++ b/nixos/modules/hardware/xone.nix
@@ -12,7 +12,7 @@ in
   config = mkIf cfg.enable {
     boot = {
       blacklistedKernelModules = [ "xpad" "mt76x2u" ];
-      extraModulePackages = with config.boot.kernelPackages; [ xone ];
+      extraModulePackages = with config.boot.kernel.packages; [ xone ];
     };
     hardware.firmware = [ pkgs.xow_dongle-firmware ];
   };
diff --git a/nixos/modules/hardware/xpadneo.nix b/nixos/modules/hardware/xpadneo.nix
index a66e81d8b15b..9282e98ec705 100644
--- a/nixos/modules/hardware/xpadneo.nix
+++ b/nixos/modules/hardware/xpadneo.nix
@@ -16,11 +16,11 @@ in
       extraModprobeConfig =
         mkIf
           (config.hardware.bluetooth.enable &&
-            (lib.versionOlder config.boot.kernelPackages.kernel.version "5.12"))
+            (lib.versionOlder config.boot.kernel.packages.kernel.version "5.12"))
           "options bluetooth disable_ertm=1";
 
-      extraModulePackages = with config.boot.kernelPackages; [ xpadneo ];
-      kernelModules = [ "hid_xpadneo" ];
+      extraModulePackages = with config.boot.kernel.packages; [ xpadneo ];
+      kernel.modules = [ "hid_xpadneo" ];
     };
   };
 
diff --git a/nixos/modules/installer/cd-dvd/installation-cd-graphical-plasma5-new-kernel.nix b/nixos/modules/installer/cd-dvd/installation-cd-graphical-plasma5-new-kernel.nix
index d98325a99ac2..7fcb6845b09f 100644
--- a/nixos/modules/installer/cd-dvd/installation-cd-graphical-plasma5-new-kernel.nix
+++ b/nixos/modules/installer/cd-dvd/installation-cd-graphical-plasma5-new-kernel.nix
@@ -3,5 +3,5 @@
 {
   imports = [ ./installation-cd-graphical-plasma5.nix ];
 
-  boot.kernelPackages = pkgs.linuxPackages_latest;
+  boot.kernel.packages = pkgs.linuxPackages_latest;
 }
diff --git a/nixos/modules/installer/cd-dvd/installation-cd-minimal-new-kernel.nix b/nixos/modules/installer/cd-dvd/installation-cd-minimal-new-kernel.nix
index 3911a2b01b1e..6772cc1094e9 100644
--- a/nixos/modules/installer/cd-dvd/installation-cd-minimal-new-kernel.nix
+++ b/nixos/modules/installer/cd-dvd/installation-cd-minimal-new-kernel.nix
@@ -3,5 +3,5 @@
 {
   imports = [ ./installation-cd-minimal.nix ];
 
-  boot.kernelPackages = pkgs.linuxPackages_latest;
+  boot.kernel.packages = pkgs.linuxPackages_latest;
 }
diff --git a/nixos/modules/installer/cd-dvd/iso-image.nix b/nixos/modules/installer/cd-dvd/iso-image.nix
index f9cbafc28657..0e215e79aa1d 100644
--- a/nixos/modules/installer/cd-dvd/iso-image.nix
+++ b/nixos/modules/installer/cd-dvd/iso-image.nix
@@ -754,7 +754,7 @@ in
 
     boot.initrd.availableKernelModules = [ "squashfs" "iso9660" "uas" "overlay" ];
 
-    boot.initrd.kernelModules = [ "loop" "overlay" ];
+    boot.initrd.kernel.modules = [ "loop" "overlay" ];
 
     # Closures to be copied to the Nix store on the CD, namely the init
     # script and the top-level system configuration directory.
@@ -773,7 +773,7 @@ in
     # store on the CD.
     isoImage.contents =
       [
-        { source = config.boot.kernelPackages.kernel + "/" + config.system.boot.loader.kernelFile;
+        { source = config.boot.kernel.packages.kernel + "/" + config.system.boot.loader.kernelFile;
           target = "/boot/" + config.system.boot.loader.kernelFile;
         }
         { source = config.system.build.initialRamdisk + "/" + config.system.boot.loader.initrdFile;
diff --git a/nixos/modules/installer/netboot/netboot.nix b/nixos/modules/installer/netboot/netboot.nix
index a55c0ab2d655..3df3644ce42c 100644
--- a/nixos/modules/installer/netboot/netboot.nix
+++ b/nixos/modules/installer/netboot/netboot.nix
@@ -81,7 +81,7 @@ with lib;
 
     boot.initrd.availableKernelModules = [ "squashfs" "overlay" ];
 
-    boot.initrd.kernelModules = [ "loop" "overlay" ];
+    boot.initrd.kernel.modules = [ "loop" "overlay" ];
 
     # Closures to be copied to the Nix store, namely the init
     # script and the top-level system configuration directory.
diff --git a/nixos/modules/installer/sd-card/sd-image-aarch64-new-kernel.nix b/nixos/modules/installer/sd-card/sd-image-aarch64-new-kernel.nix
index 2882fbcc7305..9a6dc580aef6 100644
--- a/nixos/modules/installer/sd-card/sd-image-aarch64-new-kernel.nix
+++ b/nixos/modules/installer/sd-card/sd-image-aarch64-new-kernel.nix
@@ -3,5 +3,5 @@
 {
   imports = [ ./sd-image-aarch64.nix ];
 
-  boot.kernelPackages = pkgs.linuxPackages_latest;
+  boot.kernel.packages = pkgs.linuxPackages_latest;
 }
diff --git a/nixos/modules/installer/sd-card/sd-image-armv7l-multiplatform.nix b/nixos/modules/installer/sd-card/sd-image-armv7l-multiplatform.nix
index 23ed92851296..806606722022 100644
--- a/nixos/modules/installer/sd-card/sd-image-armv7l-multiplatform.nix
+++ b/nixos/modules/installer/sd-card/sd-image-armv7l-multiplatform.nix
@@ -12,7 +12,7 @@
   boot.loader.generic-extlinux-compatible.enable = true;
 
   boot.consoleLogLevel = lib.mkDefault 7;
-  boot.kernelPackages = pkgs.linuxPackages_latest;
+  boot.kernel.packages = pkgs.linuxPackages_latest;
   # The serial ports listed here are:
   # - ttyS0: for Tegra (Jetson TK1)
   # - ttymxc0: for i.MX6 (Wandboard)
diff --git a/nixos/modules/installer/sd-card/sd-image-raspberrypi.nix b/nixos/modules/installer/sd-card/sd-image-raspberrypi.nix
index 103d6787a03c..83d4f88edb30 100644
--- a/nixos/modules/installer/sd-card/sd-image-raspberrypi.nix
+++ b/nixos/modules/installer/sd-card/sd-image-raspberrypi.nix
@@ -12,7 +12,7 @@
   boot.loader.generic-extlinux-compatible.enable = true;
 
   boot.consoleLogLevel = lib.mkDefault 7;
-  boot.kernelPackages = pkgs.linuxKernel.packages.linux_rpi1;
+  boot.kernel.packages = pkgs.linuxKernel.packages.linux_rpi1;
 
   sdImage = {
     populateFirmwareCommands = let
diff --git a/nixos/modules/installer/tools/nixos-generate-config.pl b/nixos/modules/installer/tools/nixos-generate-config.pl
index 2e572ef02473..408b2368476c 100644
--- a/nixos/modules/installer/tools/nixos-generate-config.pl
+++ b/nixos/modules/installer/tools/nixos-generate-config.pl
@@ -174,7 +174,7 @@ sub pciCheck {
          $device eq "0x4331" || $device eq "0x43a0" || $device eq "0x43b1"
         ) )
      {
-        push @modulePackages, "config.boot.kernelPackages.broadcom_sta";
+        push @modulePackages, "config.boot.kernel.packages.broadcom_sta";
         push @kernelModules, "wl";
      }
 
@@ -585,8 +585,8 @@ my $hwConfig = <<EOF;
   imports =${\multiLineList("    ", @imports)};
 
   boot.initrd.availableKernelModules = [$initrdAvailableKernelModules ];
-  boot.initrd.kernelModules = [$initrdKernelModules ];
-  boot.kernelModules = [$kernelModules ];
+  boot.initrd.kernel.modules = [$initrdKernelModules ];
+  boot.kernel.modules = [$kernelModules ];
   boot.extraModulePackages = [$modulePackages ];
 $fsAndSwap
 $networkingDhcpConfig
diff --git a/nixos/modules/profiles/hardened.nix b/nixos/modules/profiles/hardened.nix
index 856ee480fc0b..25c4f34c0d55 100644
--- a/nixos/modules/profiles/hardened.nix
+++ b/nixos/modules/profiles/hardened.nix
@@ -15,7 +15,7 @@ with lib;
     maintainers = [ maintainers.joachifm maintainers.emily ];
   };
 
-  boot.kernelPackages = mkDefault pkgs.linuxPackages_hardened;
+  boot.kernel.packages = mkDefault pkgs.linuxPackages_hardened;
 
   nix.settings.allowed-users = mkDefault [ "@users" ];
 
diff --git a/nixos/modules/profiles/qemu-guest.nix b/nixos/modules/profiles/qemu-guest.nix
index 8b3df97ae0db..4a8e2a1e1bd2 100644
--- a/nixos/modules/profiles/qemu-guest.nix
+++ b/nixos/modules/profiles/qemu-guest.nix
@@ -5,7 +5,7 @@
 
 {
   boot.initrd.availableKernelModules = [ "virtio_net" "virtio_pci" "virtio_mmio" "virtio_blk" "virtio_scsi" "9p" "9pnet_virtio" ];
-  boot.initrd.kernelModules = [ "virtio_balloon" "virtio_console" "virtio_rng" ];
+  boot.initrd.kernel.modules = [ "virtio_balloon" "virtio_console" "virtio_rng" ];
 
   boot.initrd.postDeviceCommands = lib.mkIf (!config.boot.initrd.systemd.enable)
     ''
diff --git a/nixos/modules/programs/appgate-sdp.nix b/nixos/modules/programs/appgate-sdp.nix
index bdd538dc2f1f..3fae2edbe37b 100644
--- a/nixos/modules/programs/appgate-sdp.nix
+++ b/nixos/modules/programs/appgate-sdp.nix
@@ -10,7 +10,7 @@ with lib;
   };
 
   config = mkIf config.programs.appgate-sdp.enable {
-    boot.kernelModules = [ "tun" ];
+    boot.kernel.modules = [ "tun" ];
     environment.systemPackages = [ pkgs.appgate-sdp ];
     services.dbus.packages = [ pkgs.appgate-sdp ];
     systemd = {
diff --git a/nixos/modules/programs/atop.nix b/nixos/modules/programs/atop.nix
index 9d5843bd670e..632057e7a0c6 100644
--- a/nixos/modules/programs/atop.nix
+++ b/nixos/modules/programs/atop.nix
@@ -36,8 +36,8 @@ in
         };
         package = mkOption {
           type = types.package;
-          default = config.boot.kernelPackages.netatop;
-          defaultText = literalExpression "config.boot.kernelPackages.netatop";
+          default = config.boot.kernel.packages.netatop;
+          defaultText = literalExpression "config.boot.kernel.packages.netatop";
           description = lib.mdDoc ''
             Which package to use for netatop.
           '';
diff --git a/nixos/modules/programs/cdemu.nix b/nixos/modules/programs/cdemu.nix
index d43f009f2f92..6b13f58f617f 100644
--- a/nixos/modules/programs/cdemu.nix
+++ b/nixos/modules/programs/cdemu.nix
@@ -42,8 +42,8 @@ in {
   config = mkIf cfg.enable {
 
     boot = {
-      extraModulePackages = [ config.boot.kernelPackages.vhba ];
-      kernelModules = [ "vhba" ];
+      extraModulePackages = [ config.boot.kernel.packages.vhba ];
+      kernel.modules = [ "vhba" ];
     };
 
     services = {
diff --git a/nixos/modules/programs/droidcam.nix b/nixos/modules/programs/droidcam.nix
index c9b4457d1d18..bbc3792a084b 100644
--- a/nixos/modules/programs/droidcam.nix
+++ b/nixos/modules/programs/droidcam.nix
@@ -10,7 +10,7 @@ with lib;
   config = lib.mkIf config.programs.droidcam.enable {
     environment.systemPackages = [ pkgs.droidcam ];
 
-    boot.extraModulePackages = [ config.boot.kernelPackages.v4l2loopback ];
-    boot.kernelModules = [ "v4l2loopback" "snd-aloop" ];
+    boot.extraModulePackages = [ config.boot.kernel.packages.v4l2loopback ];
+    boot.kernel.modules = [ "v4l2loopback" "snd-aloop" ];
   };
 }
diff --git a/nixos/modules/programs/nbd.nix b/nixos/modules/programs/nbd.nix
index a44403021e35..c7c5ebbc7c78 100644
--- a/nixos/modules/programs/nbd.nix
+++ b/nixos/modules/programs/nbd.nix
@@ -14,6 +14,6 @@ in
 
   config = mkIf cfg.enable {
     environment.systemPackages = with pkgs; [ nbd ];
-    boot.kernelModules = [ "nbd" ];
+    boot.kernel.modules = [ "nbd" ];
   };
 }
diff --git a/nixos/modules/programs/sysdig.nix b/nixos/modules/programs/sysdig.nix
index ccb1e1d4c5f1..7fceca0d7e52 100644
--- a/nixos/modules/programs/sysdig.nix
+++ b/nixos/modules/programs/sysdig.nix
@@ -9,6 +9,6 @@ in {
 
   config = mkIf cfg.enable {
     environment.systemPackages = [ pkgs.sysdig ];
-    boot.extraModulePackages = [ config.boot.kernelPackages.sysdig ];
+    boot.extraModulePackages = [ config.boot.kernel.packages.sysdig ];
   };
 }
diff --git a/nixos/modules/programs/systemtap.nix b/nixos/modules/programs/systemtap.nix
index cbb9ec164c6c..031b87e201b1 100644
--- a/nixos/modules/programs/systemtap.nix
+++ b/nixos/modules/programs/systemtap.nix
@@ -22,7 +22,7 @@ in {
     ];
     boot.kernel.features.debug = true;
     environment.systemPackages = [
-      config.boot.kernelPackages.systemtap
+      config.boot.kernel.packages.systemtap
     ];
   };
 
diff --git a/nixos/modules/programs/usbtop.nix b/nixos/modules/programs/usbtop.nix
index e262ae3745be..da1d77eaef17 100644
--- a/nixos/modules/programs/usbtop.nix
+++ b/nixos/modules/programs/usbtop.nix
@@ -14,7 +14,7 @@ in {
       usbtop
     ];
 
-    boot.kernelModules = [
+    boot.kernel.modules = [
       "usbmon"
     ];
   };
diff --git a/nixos/modules/security/lock-kernel-modules.nix b/nixos/modules/security/lock-kernel-modules.nix
index 674ba857818c..8176625b088f 100644
--- a/nixos/modules/security/lock-kernel-modules.nix
+++ b/nixos/modules/security/lock-kernel-modules.nix
@@ -15,13 +15,13 @@ with lib;
         Disable kernel module loading once the system is fully initialised.
         Module loading is disabled until the next reboot. Problems caused
         by delayed module loading can be fixed by adding the module(s) in
-        question to {option}`boot.kernelModules`.
+        question to {option}`boot.kernel.modules`.
       '';
     };
   };
 
   config = mkIf config.security.lockKernelModules {
-    boot.kernelModules = concatMap (x:
+    boot.kernel.modules = concatMap (x:
       if x.device != null
         then
           if x.fsType == "vfat"
diff --git a/nixos/modules/services/audio/alsa.nix b/nixos/modules/services/audio/alsa.nix
index 155780199fd6..b1d815ed599c 100644
--- a/nixos/modules/services/audio/alsa.nix
+++ b/nixos/modules/services/audio/alsa.nix
@@ -96,7 +96,7 @@ in
     # ALSA provides a udev rule for restoring volume settings.
     services.udev.packages = [ alsa-utils ];
 
-    boot.kernelModules = optional config.sound.enableOSSEmulation "snd_pcm_oss";
+    boot.kernel.modules = optional config.sound.enableOSSEmulation "snd_pcm_oss";
 
     systemd.services.alsa-store =
       { description = "Store Sound Card State";
diff --git a/nixos/modules/services/audio/jack.nix b/nixos/modules/services/audio/jack.nix
index 105e99cb2f5e..5f88b5345671 100644
--- a/nixos/modules/services/audio/jack.nix
+++ b/nixos/modules/services/audio/jack.nix
@@ -142,7 +142,7 @@ in {
     })
 
     (mkIf loopback {
-      boot.kernelModules = [ "snd-aloop" ];
+      boot.kernel.modules = [ "snd-aloop" ];
       boot.kernelParams = [ "snd-aloop.index=${toString cfg.loopback.index}" ];
       sound.extraConfig = cfg.loopback.config;
     })
diff --git a/nixos/modules/services/cluster/kubernetes/kubelet.nix b/nixos/modules/services/cluster/kubernetes/kubelet.nix
index fd2dce7ee6a2..a6140333ff10 100644
--- a/nixos/modules/services/cluster/kubernetes/kubelet.nix
+++ b/nixos/modules/services/cluster/kubernetes/kubelet.nix
@@ -340,7 +340,7 @@ in
       # Always include cni plugins
       services.kubernetes.kubelet.cni.packages = [pkgs.cni-plugins pkgs.cni-plugin-flannel];
 
-      boot.kernelModules = ["br_netfilter" "overlay"];
+      boot.kernel.modules = ["br_netfilter" "overlay"];
 
       services.kubernetes.kubelet.hostname =
         mkDefault config.networking.fqdnOrHostName;
diff --git a/nixos/modules/services/cluster/patroni/default.nix b/nixos/modules/services/cluster/patroni/default.nix
index 83b372f59497..bc28f3577580 100644
--- a/nixos/modules/services/cluster/patroni/default.nix
+++ b/nixos/modules/services/cluster/patroni/default.nix
@@ -245,7 +245,7 @@ in
       };
     };
 
-    boot.kernelModules = mkIf cfg.softwareWatchdog [ "softdog" ];
+    boot.kernel.modules = mkIf cfg.softwareWatchdog [ "softdog" ];
 
     services.udev.extraRules = mkIf cfg.softwareWatchdog ''
       KERNEL=="watchdog", OWNER="${cfg.user}", GROUP="${cfg.group}", MODE="0600"
diff --git a/nixos/modules/services/desktops/system76-scheduler.nix b/nixos/modules/services/desktops/system76-scheduler.nix
index 267b528cc5dd..887c71d94513 100644
--- a/nixos/modules/services/desktops/system76-scheduler.nix
+++ b/nixos/modules/services/desktops/system76-scheduler.nix
@@ -95,8 +95,8 @@ in {
 
       package = mkOption {
         type = types.package;
-        default = config.boot.kernelPackages.system76-scheduler;
-        defaultText = literalExpression "config.boot.kernelPackages.system76-scheduler";
+        default = config.boot.kernel.packages.system76-scheduler;
+        defaultText = literalExpression "config.boot.kernel.packages.system76-scheduler";
         description = mdDoc "Which System76-Scheduler package to use.";
       };
 
diff --git a/nixos/modules/services/hardware/ddccontrol.nix b/nixos/modules/services/hardware/ddccontrol.nix
index 0f1e8bf0d26c..72b5514abed8 100644
--- a/nixos/modules/services/hardware/ddccontrol.nix
+++ b/nixos/modules/services/hardware/ddccontrol.nix
@@ -21,7 +21,7 @@ in
 
   config = lib.mkIf cfg.enable {
     # Load the i2c-dev module
-    boot.kernelModules = [ "i2c_dev" ];
+    boot.kernel.modules = [ "i2c_dev" ];
 
     # Give users access to the "gddccontrol" tool
     environment.systemPackages = [
diff --git a/nixos/modules/services/hardware/joycond.nix b/nixos/modules/services/hardware/joycond.nix
index 1af18b3b63d3..43773d323113 100644
--- a/nixos/modules/services/hardware/joycond.nix
+++ b/nixos/modules/services/hardware/joycond.nix
@@ -2,7 +2,7 @@
 
 let
   cfg = config.services.joycond;
-  kernelPackages = config.boot.kernelPackages;
+  kernelPackages = config.boot.kernel.packages;
 in
 
 with lib;
diff --git a/nixos/modules/services/hardware/nvidia-optimus.nix b/nixos/modules/services/hardware/nvidia-optimus.nix
index 5b5273ed7823..c0c65b8764a6 100644
--- a/nixos/modules/services/hardware/nvidia-optimus.nix
+++ b/nixos/modules/services/hardware/nvidia-optimus.nix
@@ -1,6 +1,6 @@
 { config, lib, ... }:
 
-let kernel = config.boot.kernelPackages; in
+let kernel = config.boot.kernel.packages; in
 
 {
 
@@ -24,7 +24,7 @@ let kernel = config.boot.kernelPackages; in
 
   config = lib.mkIf config.hardware.nvidiaOptimus.disable {
     boot.blacklistedKernelModules = ["nouveau" "nvidia" "nvidiafb" "nvidia-drm"];
-    boot.kernelModules = [ "bbswitch" ];
+    boot.kernel.modules = [ "bbswitch" ];
     boot.extraModulePackages = [ kernel.bbswitch ];
 
     systemd.services.bbswitch = {
diff --git a/nixos/modules/services/hardware/openrgb.nix b/nixos/modules/services/hardware/openrgb.nix
index 310615ecc539..2c1f6ba68c94 100644
--- a/nixos/modules/services/hardware/openrgb.nix
+++ b/nixos/modules/services/hardware/openrgb.nix
@@ -33,7 +33,7 @@ in {
     environment.systemPackages = [ cfg.package ];
     services.udev.packages = [ cfg.package ];
 
-    boot.kernelModules = [ "i2c-dev" ]
+    boot.kernel.modules = [ "i2c-dev" ]
      ++ lib.optionals (cfg.motherboard == "amd") [ "i2c-piix4" ]
      ++ lib.optionals (cfg.motherboard == "intel") [ "i2c-i801" ];
 
diff --git a/nixos/modules/services/hardware/rasdaemon.nix b/nixos/modules/services/hardware/rasdaemon.nix
index a1334684b7d5..f77431a2aab7 100644
--- a/nixos/modules/services/hardware/rasdaemon.nix
+++ b/nixos/modules/services/hardware/rasdaemon.nix
@@ -103,7 +103,7 @@ in
         aer-inject
       ]);
 
-    boot.initrd.kernelModules = cfg.extraModules
+    boot.initrd.kernel.modules = cfg.extraModules
       ++ optionals (cfg.testing) [
         # edac_core and amd64_edac should get loaded automatically
         # i7core_edac may not be, and may not be required, but should load successfully
diff --git a/nixos/modules/services/hardware/sane_extra_backends/dsseries.nix b/nixos/modules/services/hardware/sane_extra_backends/dsseries.nix
index 5b05694abc01..a90d5f18b9e2 100644
--- a/nixos/modules/services/hardware/sane_extra_backends/dsseries.nix
+++ b/nixos/modules/services/hardware/sane_extra_backends/dsseries.nix
@@ -20,7 +20,7 @@ with lib;
 
     hardware.sane.extraBackends = [ pkgs.dsseries ];
     services.udev.packages = [ pkgs.dsseries ];
-    boot.kernelModules = [ "sg" ];
+    boot.kernel.modules = [ "sg" ];
 
   };
 }
diff --git a/nixos/modules/services/hardware/throttled.nix b/nixos/modules/services/hardware/throttled.nix
index afca24d976e1..a985bdc8e88c 100644
--- a/nixos/modules/services/hardware/throttled.nix
+++ b/nixos/modules/services/hardware/throttled.nix
@@ -30,7 +30,7 @@ in {
     # Kernel 5.9 spams warnings whenever userspace writes to CPU MSRs.
     # See https://github.com/erpalma/throttled/issues/215
     boot.kernelParams =
-      optional (versionAtLeast config.boot.kernelPackages.kernel.version "5.9")
+      optional (versionAtLeast config.boot.kernel.packages.kernel.version "5.9")
       "msr.allow_writes=on";
   };
 }
diff --git a/nixos/modules/services/hardware/tlp.nix b/nixos/modules/services/hardware/tlp.nix
index d2cc7c661c69..7ebf1534fb85 100644
--- a/nixos/modules/services/hardware/tlp.nix
+++ b/nixos/modules/services/hardware/tlp.nix
@@ -47,7 +47,7 @@ in
 
   ###### implementation
   config = mkIf cfg.enable {
-    boot.kernelModules = [ "msr" ];
+    boot.kernel.modules = [ "msr" ];
 
     warnings = optional (cfg.extraConfig != "") ''
       Using config.services.tlp.extraConfig is deprecated and will become unsupported in a future release. Use config.services.tlp.settings instead.
diff --git a/nixos/modules/services/hardware/udev.nix b/nixos/modules/services/hardware/udev.nix
index 94406b60b29c..363496f1b31d 100644
--- a/nixos/modules/services/hardware/udev.nix
+++ b/nixos/modules/services/hardware/udev.nix
@@ -166,7 +166,7 @@ let
       mv etc/udev/hwdb.bin $out
     '';
 
-  compressFirmware = firmware: if (config.boot.kernelPackages.kernelAtLeast "5.3" && (firmware.compressFirmware or true)) then
+  compressFirmware = firmware: if (config.boot.kernel.packages.kernelAtLeast "5.3" && (firmware.compressFirmware or true)) then
     pkgs.compressFirmwareXz firmware
   else
     id firmware;
diff --git a/nixos/modules/services/hardware/undervolt.nix b/nixos/modules/services/hardware/undervolt.nix
index 944777475401..16ff3547015c 100644
--- a/nixos/modules/services/hardware/undervolt.nix
+++ b/nixos/modules/services/hardware/undervolt.nix
@@ -159,7 +159,7 @@ in
   };
 
   config = mkIf cfg.enable {
-    boot.kernelModules = [ "msr" ];
+    boot.kernel.modules = [ "msr" ];
 
     environment.systemPackages = [ cfg.package ];
 
diff --git a/nixos/modules/services/misc/autofs.nix b/nixos/modules/services/misc/autofs.nix
index 55ab15ff003d..c1bd805aad34 100644
--- a/nixos/modules/services/misc/autofs.nix
+++ b/nixos/modules/services/misc/autofs.nix
@@ -74,7 +74,7 @@ in
 
   config = mkIf cfg.enable {
 
-    boot.kernelModules = [ "autofs4" ];
+    boot.kernel.modules = [ "autofs4" ];
 
     systemd.services.autofs =
       { description = "Automounts filesystems on demand";
diff --git a/nixos/modules/services/misc/mbpfan.nix b/nixos/modules/services/misc/mbpfan.nix
index e75c35254143..24406470fe88 100644
--- a/nixos/modules/services/misc/mbpfan.nix
+++ b/nixos/modules/services/misc/mbpfan.nix
@@ -77,7 +77,7 @@ in {
       general.max_temp = mkDefault 70;
     };
 
-    boot.kernelModules = [ "coretemp" "applesmc" ];
+    boot.kernel.modules = [ "coretemp" "applesmc" ];
     environment.systemPackages = [ cfg.package ];
     environment.etc."mbpfan.conf".source = settingsFile;
 
diff --git a/nixos/modules/services/misc/xmrig.nix b/nixos/modules/services/misc/xmrig.nix
index d2aa3df45d53..a7dca3c54677 100644
--- a/nixos/modules/services/misc/xmrig.nix
+++ b/nixos/modules/services/misc/xmrig.nix
@@ -52,7 +52,7 @@ with lib;
   };
 
   config = mkIf cfg.enable {
-    boot.kernelModules = [ "msr" ];
+    boot.kernel.modules = [ "msr" ];
 
     systemd.services.xmrig = {
       wantedBy = [ "multi-user.target" ];
diff --git a/nixos/modules/services/monitoring/hdaps.nix b/nixos/modules/services/monitoring/hdaps.nix
index 59b8b9b3c054..9f1fedca9872 100644
--- a/nixos/modules/services/monitoring/hdaps.nix
+++ b/nixos/modules/services/monitoring/hdaps.nix
@@ -16,7 +16,7 @@ in
   };
 
   config = mkIf cfg.enable {
-    boot.kernelModules = [ "hdapsd" ];
+    boot.kernel.modules = [ "hdapsd" ];
     services.udev.packages = hdapsd;
     systemd.packages = hdapsd;
   };
diff --git a/nixos/modules/services/network-filesystems/cachefilesd.nix b/nixos/modules/services/network-filesystems/cachefilesd.nix
index da5a79a062c7..556bece7e16a 100644
--- a/nixos/modules/services/network-filesystems/cachefilesd.nix
+++ b/nixos/modules/services/network-filesystems/cachefilesd.nix
@@ -43,7 +43,7 @@ in
 
   config = mkIf cfg.enable {
 
-    boot.kernelModules = [ "cachefiles" ];
+    boot.kernel.modules = [ "cachefiles" ];
 
     systemd.services.cachefilesd = {
       description = "Local network file caching management daemon";
diff --git a/nixos/modules/services/network-filesystems/drbd.nix b/nixos/modules/services/network-filesystems/drbd.nix
index e74ed391d48e..14683e85e95c 100644
--- a/nixos/modules/services/network-filesystems/drbd.nix
+++ b/nixos/modules/services/network-filesystems/drbd.nix
@@ -40,7 +40,7 @@ let cfg = config.services.drbd; in
 
     services.udev.packages = [ pkgs.drbd ];
 
-    boot.kernelModules = [ "drbd" ];
+    boot.kernel.modules = [ "drbd" ];
 
     boot.extraModprobeConfig =
       ''
diff --git a/nixos/modules/services/network-filesystems/openafs/client.nix b/nixos/modules/services/network-filesystems/openafs/client.nix
index bb0fee087e62..5b3c18feb81a 100644
--- a/nixos/modules/services/network-filesystems/openafs/client.nix
+++ b/nixos/modules/services/network-filesystems/openafs/client.nix
@@ -147,8 +147,8 @@ in
 
       packages = {
         module = mkOption {
-          default = config.boot.kernelPackages.openafs;
-          defaultText = literalExpression "config.boot.kernelPackages.openafs";
+          default = config.boot.kernel.packages.openafs;
+          defaultText = literalExpression "config.boot.kernel.packages.openafs";
           type = types.package;
           description = lib.mdDoc "OpenAFS kernel module package. MUST match the userland package!";
         };
diff --git a/nixos/modules/services/network-filesystems/orangefs/client.nix b/nixos/modules/services/network-filesystems/orangefs/client.nix
index 68f23f477af1..7e14a429c126 100644
--- a/nixos/modules/services/network-filesystems/orangefs/client.nix
+++ b/nixos/modules/services/network-filesystems/orangefs/client.nix
@@ -63,7 +63,7 @@ in {
     environment.systemPackages = [ pkgs.orangefs ];
 
     boot.supportedFilesystems = [ "pvfs2" ];
-    boot.kernelModules = [ "orangefs" ];
+    boot.kernel.modules = [ "orangefs" ];
 
     systemd.services.orangefs-client = {
       requires = [ "network-online.target" ];
diff --git a/nixos/modules/services/networking/cjdns.nix b/nixos/modules/services/networking/cjdns.nix
index 5a19475161fd..6713cd398851 100644
--- a/nixos/modules/services/networking/cjdns.nix
+++ b/nixos/modules/services/networking/cjdns.nix
@@ -229,7 +229,7 @@ in
 
   config = mkIf cfg.enable {
 
-    boot.kernelModules = [ "tun" ];
+    boot.kernel.modules = [ "tun" ];
 
     # networking.firewall.allowedUDPPorts = ...
 
diff --git a/nixos/modules/services/networking/expressvpn.nix b/nixos/modules/services/networking/expressvpn.nix
index 30de6987d31f..6965b7f17d63 100644
--- a/nixos/modules/services/networking/expressvpn.nix
+++ b/nixos/modules/services/networking/expressvpn.nix
@@ -11,7 +11,7 @@ with lib;
   };
 
   config = mkIf config.services.expressvpn.enable {
-    boot.kernelModules = [ "tun" ];
+    boot.kernel.modules = [ "tun" ];
 
     systemd.services.expressvpn = {
       description = "ExpressVPN Daemon";
diff --git a/nixos/modules/services/networking/firewall-iptables.nix b/nixos/modules/services/networking/firewall-iptables.nix
index 63e952194d67..17b63ea29469 100644
--- a/nixos/modules/services/networking/firewall-iptables.nix
+++ b/nixos/modules/services/networking/firewall-iptables.nix
@@ -38,7 +38,7 @@ let
 
   cfg = config.networking.firewall;
 
-  inherit (config.boot.kernelPackages) kernel;
+  inherit (config.boot.kernel.packages) kernel;
 
   kernelHasRPFilter = ((kernel.config.isEnabled or (x: false)) "IP_NF_MATCH_RPFILTER") || (kernel.features.netfilterRPFilter or false);
 
diff --git a/nixos/modules/services/networking/firewall.nix b/nixos/modules/services/networking/firewall.nix
index ac02a93836b8..bc725e9a7115 100644
--- a/nixos/modules/services/networking/firewall.nix
+++ b/nixos/modules/services/networking/firewall.nix
@@ -270,7 +270,7 @@ in
         message = "filterForward only works with the nftables based firewall";
       }
       {
-        assertion = cfg.autoLoadConntrackHelpers -> lib.versionOlder config.boot.kernelPackages.kernel.version "6";
+        assertion = cfg.autoLoadConntrackHelpers -> lib.versionOlder config.boot.kernel.packages.kernel.version "6";
         message = "conntrack helper autoloading has been removed from kernel 6.0 and newer";
       }
     ];
@@ -279,7 +279,7 @@ in
 
     environment.systemPackages = [ cfg.package ] ++ cfg.extraPackages;
 
-    boot.kernelModules = (optional cfg.autoLoadConntrackHelpers "nf_conntrack")
+    boot.kernel.modules = (optional cfg.autoLoadConntrackHelpers "nf_conntrack")
       ++ map (x: "nf_conntrack_${x}") cfg.connectionTrackingModules;
     boot.extraModprobeConfig = optionalString cfg.autoLoadConntrackHelpers ''
       options nf_conntrack nf_conntrack_helper=1
diff --git a/nixos/modules/services/networking/hans.nix b/nixos/modules/services/networking/hans.nix
index 3ea95b3bdae9..5e4f9f48a4b6 100644
--- a/nixos/modules/services/networking/hans.nix
+++ b/nixos/modules/services/networking/hans.nix
@@ -106,7 +106,7 @@ in
       "net.ipv4.icmp_echo_ignore_all" = 1;
     };
 
-    boot.kernelModules = [ "tun" ];
+    boot.kernel.modules = [ "tun" ];
 
     systemd.services =
     let
diff --git a/nixos/modules/services/networking/iodine.nix b/nixos/modules/services/networking/iodine.nix
index ea2fa3ac4be4..20f4d682a046 100644
--- a/nixos/modules/services/networking/iodine.nix
+++ b/nixos/modules/services/networking/iodine.nix
@@ -123,7 +123,7 @@ in
 
   config = mkIf (cfg.server.enable || cfg.clients != {}) {
     environment.systemPackages = [ pkgs.iodine ];
-    boot.kernelModules = [ "tun" ];
+    boot.kernel.modules = [ "tun" ];
 
     systemd.services =
       let
diff --git a/nixos/modules/services/networking/iscsi/initiator.nix b/nixos/modules/services/networking/iscsi/initiator.nix
index d2865a660ead..edb3e12ae787 100644
--- a/nixos/modules/services/networking/iscsi/initiator.nix
+++ b/nixos/modules/services/networking/iscsi/initiator.nix
@@ -79,6 +79,6 @@ in
     };
 
     environment.systemPackages = [ cfg.package ];
-    boot.kernelModules = [ "iscsi_tcp" ];
+    boot.kernel.modules = [ "iscsi_tcp" ];
   };
 }
diff --git a/nixos/modules/services/networking/iscsi/root-initiator.nix b/nixos/modules/services/networking/iscsi/root-initiator.nix
index 895467cc674a..eaad771e0327 100644
--- a/nixos/modules/services/networking/iscsi/root-initiator.nix
+++ b/nixos/modules/services/networking/iscsi/root-initiator.nix
@@ -108,7 +108,7 @@ in
       # the network not work.
       network.flushBeforeStage2 = false;
 
-      kernelModules = [ "iscsi_tcp" ];
+      kernel.modules = [ "iscsi_tcp" ];
 
       extraUtilsCommands = ''
         copy_bin_and_libs ${pkgs.openiscsi}/bin/iscsid
diff --git a/nixos/modules/services/networking/iscsi/target.nix b/nixos/modules/services/networking/iscsi/target.nix
index 88eaf4590030..a2e5e627c469 100644
--- a/nixos/modules/services/networking/iscsi/target.nix
+++ b/nixos/modules/services/networking/iscsi/target.nix
@@ -31,7 +31,7 @@ in
 
     environment.systemPackages = with pkgs; [ targetcli ];
 
-    boot.kernelModules = [ "configfs" "target_core_mod" "iscsi_target_mod" ];
+    boot.kernel.modules = [ "configfs" "target_core_mod" "iscsi_target_mod" ];
 
     systemd.services.iscsi-target = {
       enable = true;
diff --git a/nixos/modules/services/networking/ivpn.nix b/nixos/modules/services/networking/ivpn.nix
index 6df630c1f194..f8d0624e6f3b 100644
--- a/nixos/modules/services/networking/ivpn.nix
+++ b/nixos/modules/services/networking/ivpn.nix
@@ -16,7 +16,7 @@ with lib;
   };
 
   config = mkIf cfg.enable {
-    boot.kernelModules = [ "tun" ];
+    boot.kernel.modules = [ "tun" ];
 
     environment.systemPackages = with pkgs; [ ivpn ivpn-service ];
 
diff --git a/nixos/modules/services/networking/jibri/default.nix b/nixos/modules/services/networking/jibri/default.nix
index a931831fc281..8702fee673fc 100644
--- a/nixos/modules/services/networking/jibri/default.nix
+++ b/nixos/modules/services/networking/jibri/default.nix
@@ -409,7 +409,7 @@ in
       extraModprobeConfig = ''
         options snd-aloop enable=1,1,1,1,1,1,1,1
       '';
-      kernelModules = [ "snd-aloop" ];
+      kernel.modules = [ "snd-aloop" ];
     };
   };
 
diff --git a/nixos/modules/services/networking/mullvad-vpn.nix b/nixos/modules/services/networking/mullvad-vpn.nix
index 82e68bf92af1..effc7f41e309 100644
--- a/nixos/modules/services/networking/mullvad-vpn.nix
+++ b/nixos/modules/services/networking/mullvad-vpn.nix
@@ -34,7 +34,7 @@ with lib;
   };
 
   config = mkIf cfg.enable {
-    boot.kernelModules = [ "tun" ];
+    boot.kernel.modules = [ "tun" ];
 
     environment.systemPackages = [ cfg.package ];
 
diff --git a/nixos/modules/services/networking/multipath.nix b/nixos/modules/services/networking/multipath.nix
index bd403e109c2a..f4a8e5f0197f 100644
--- a/nixos/modules/services/networking/multipath.nix
+++ b/nixos/modules/services/networking/multipath.nix
@@ -541,12 +541,12 @@ in {
     systemd.packages = [ cfg.package ];
 
     environment.systemPackages = [ cfg.package ];
-    boot.kernelModules = [ "dm-multipath" "dm-service-time" ];
+    boot.kernel.modules = [ "dm-multipath" "dm-service-time" ];
 
     # We do not have systemd in stage-1 boot so must invoke `multipathd`
     # with the `-1` argument which disables systemd calls. Invoke `multipath`
     # to display the multipath mappings in the output of `journalctl -b`.
-    boot.initrd.kernelModules = [ "dm-multipath" "dm-service-time" ];
+    boot.initrd.kernel.modules = [ "dm-multipath" "dm-service-time" ];
     boot.initrd.postDeviceCommands = ''
       modprobe -a dm-multipath dm-service-time
       multipathd -s
diff --git a/nixos/modules/services/networking/nat.nix b/nixos/modules/services/networking/nat.nix
index 3afe6fe0a971..30b9fd0980dc 100644
--- a/nixos/modules/services/networking/nat.nix
+++ b/nixos/modules/services/networking/nat.nix
@@ -176,7 +176,7 @@ in
     environment.systemPackages = [ config.networking.firewall.package ];
 
     boot = {
-      kernelModules = [ "nf_nat_ftp" ];
+      kernel.modules = [ "nf_nat_ftp" ];
       kernel.sysctl = {
         "net.ipv4.conf.all.forwarding" = mkOverride 99 true;
         "net.ipv4.conf.default.forwarding" = mkOverride 99 true;
diff --git a/nixos/modules/services/networking/nbd.nix b/nixos/modules/services/networking/nbd.nix
index 454380aa3154..1efde73267a3 100644
--- a/nixos/modules/services/networking/nbd.nix
+++ b/nixos/modules/services/networking/nbd.nix
@@ -114,7 +114,7 @@ in
       }
     ];
 
-    boot.kernelModules = [ "nbd" ];
+    boot.kernel.modules = [ "nbd" ];
 
     systemd.services.nbd-server = {
       after = [ "network-online.target" ];
diff --git a/nixos/modules/services/networking/netbird.nix b/nixos/modules/services/networking/netbird.nix
index 647c0ce3e6d1..30760de23805 100644
--- a/nixos/modules/services/networking/netbird.nix
+++ b/nixos/modules/services/networking/netbird.nix
@@ -4,7 +4,7 @@ with lib;
 
 let
   cfg = config.services.netbird;
-  kernel = config.boot.kernelPackages;
+  kernel = config.boot.kernel.packages;
   interfaceName = "wt0";
 in {
   meta.maintainers = with maintainers; [ misuzu ];
diff --git a/nixos/modules/services/networking/networkmanager.nix b/nixos/modules/services/networking/networkmanager.nix
index 3b28cec83cb7..4999c01cf1ff 100644
--- a/nixos/modules/services/networking/networkmanager.nix
+++ b/nixos/modules/services/networking/networkmanager.nix
@@ -528,7 +528,7 @@ in {
       }
     ];
 
-    boot.kernelModules = [ "ctr" ];
+    boot.kernel.modules = [ "ctr" ];
 
     security.polkit.enable = true;
     security.polkit.extraConfig = polkitConf;
diff --git a/nixos/modules/services/networking/openvpn.nix b/nixos/modules/services/networking/openvpn.nix
index 9a5866f2afd4..365960381aad 100644
--- a/nixos/modules/services/networking/openvpn.nix
+++ b/nixos/modules/services/networking/openvpn.nix
@@ -228,7 +228,7 @@ in
 
     environment.systemPackages = [ openvpn ];
 
-    boot.kernelModules = [ "tun" ];
+    boot.kernel.modules = [ "tun" ];
 
   };
 
diff --git a/nixos/modules/services/networking/softether.nix b/nixos/modules/services/networking/softether.nix
index c8e888eafcc2..a4f46b2a7520 100644
--- a/nixos/modules/services/networking/softether.nix
+++ b/nixos/modules/services/networking/softether.nix
@@ -155,7 +155,7 @@ in
             ${cfg.vpnclient.down}
         '';
       };
-      boot.kernelModules = [ "tun" ];
+      boot.kernel.modules = [ "tun" ];
     })
 
   ]);
diff --git a/nixos/modules/services/networking/wg-quick.nix b/nixos/modules/services/networking/wg-quick.nix
index 34210580f538..8575a179601d 100644
--- a/nixos/modules/services/networking/wg-quick.nix
+++ b/nixos/modules/services/networking/wg-quick.nix
@@ -4,7 +4,7 @@ with lib;
 let
   cfg = config.networking.wg-quick;
 
-  kernel = config.boot.kernelPackages;
+  kernel = config.boot.kernel.packages;
 
   # interface options
 
diff --git a/nixos/modules/services/networking/wireguard.nix b/nixos/modules/services/networking/wireguard.nix
index 21473388d76e..23f4f747c558 100644
--- a/nixos/modules/services/networking/wireguard.nix
+++ b/nixos/modules/services/networking/wireguard.nix
@@ -7,7 +7,7 @@ let
   cfg = config.networking.wireguard;
   opt = options.networking.wireguard;
 
-  kernel = config.boot.kernelPackages;
+  kernel = config.boot.kernel.packages;
 
   # interface options
 
diff --git a/nixos/modules/services/security/hologram-agent.nix b/nixos/modules/services/security/hologram-agent.nix
index 666d95b9b94a..62f8b6a308a4 100644
--- a/nixos/modules/services/security/hologram-agent.nix
+++ b/nixos/modules/services/security/hologram-agent.nix
@@ -33,7 +33,7 @@ in {
   };
 
   config = mkIf cfg.enable {
-    boot.kernelModules = [ "dummy" ];
+    boot.kernel.modules = [ "dummy" ];
 
     networking.interfaces.dummy0.ipv4.addresses = [
       { address = "169.254.169.254"; prefixLength = 32; }
diff --git a/nixos/modules/services/video/frigate.nix b/nixos/modules/services/video/frigate.nix
index 217637cbebcf..112733a70acf 100644
--- a/nixos/modules/services/video/frigate.nix
+++ b/nixos/modules/services/video/frigate.nix
@@ -337,7 +337,7 @@ in
       };
       path = with pkgs; [
         # unfree:
-        # config.boot.kernelPackages.nvidiaPackages.latest.bin
+        # config.boot.kernel.packages.nvidiaPackages.latest.bin
         ffmpeg_5-headless
         libva-utils
         procps
diff --git a/nixos/modules/services/video/v4l2-relayd.nix b/nixos/modules/services/video/v4l2-relayd.nix
index 2a9dbe00158f..78dfb41d3efd 100644
--- a/nixos/modules/services/video/v4l2-relayd.nix
+++ b/nixos/modules/services/video/v4l2-relayd.nix
@@ -7,7 +7,7 @@ let
 
   cfg = config.services.v4l2-relayd;
 
-  kernelPackages = config.boot.kernelPackages;
+  kernelPackages = config.boot.kernel.packages;
 
   gst = (with pkgs.gst_all_1; [
     gst-plugins-bad
@@ -188,7 +188,7 @@ in
 
       boot = mkIf ((length enabledInstances) > 0) {
         extraModulePackages = [ kernelPackages.v4l2loopback ];
-        kernelModules = [ "v4l2loopback" ];
+        kernel.modules = [ "v4l2loopback" ];
       };
 
       systemd.services = mkInstanceServices enabledInstances;
diff --git a/nixos/modules/services/x11/clight.nix b/nixos/modules/services/x11/clight.nix
index 0f66e191fe28..73d190080a20 100644
--- a/nixos/modules/services/x11/clight.nix
+++ b/nixos/modules/services/x11/clight.nix
@@ -73,7 +73,7 @@ in {
         message = "You must specify a valid latitude and longitude if manually providing location"; }
     ];
 
-    boot.kernelModules = [ "i2c_dev" ];
+    boot.kernel.modules = [ "i2c_dev" ];
     environment.systemPackages = with pkgs; [ clight clightd ];
     services.dbus.packages = with pkgs; [ clight clightd ];
     services.upower.enable = true;
diff --git a/nixos/modules/services/x11/hardware/digimend.nix b/nixos/modules/services/x11/hardware/digimend.nix
index f82aac41a320..a22bdd4cb679 100644
--- a/nixos/modules/services/x11/hardware/digimend.nix
+++ b/nixos/modules/services/x11/hardware/digimend.nix
@@ -6,7 +6,7 @@ let
 
   cfg = config.services.xserver.digimend;
 
-  pkg = config.boot.kernelPackages.digimend;
+  pkg = config.boot.kernel.packages.digimend;
 
 in
 
diff --git a/nixos/modules/system/activation/bootspec.nix b/nixos/modules/system/activation/bootspec.nix
index 9e1fa309d5db..eab61414411f 100644
--- a/nixos/modules/system/activation/bootspec.nix
+++ b/nixos/modules/system/activation/bootspec.nix
@@ -21,10 +21,10 @@ let
           (cfg.extensions //
           {
             "org.nixos.bootspec.v1" = {
-              system = config.boot.kernelPackages.stdenv.hostPlatform.system;
-              kernel = "${config.boot.kernelPackages.kernel}/${config.system.boot.loader.kernelFile}";
+              system = config.boot.kernel.packages.stdenv.hostPlatform.system;
+              kernel = "${config.boot.kernel.packages.kernel}/${config.system.boot.loader.kernelFile}";
               kernelParams = config.boot.kernelParams;
-              label = "${config.system.nixos.distroName} ${config.system.nixos.codeName} ${config.system.nixos.label} (Linux ${config.boot.kernelPackages.kernel.modDirVersion})";
+              label = "${config.system.nixos.distroName} ${config.system.nixos.codeName} ${config.system.nixos.label} (Linux ${config.boot.kernel.packages.kernel.modDirVersion})";
             } // lib.optionalAttrs config.boot.initrd.enable {
               initrd = "${config.system.build.initialRamdisk}/${config.system.boot.loader.initrdFile}";
               initrdSecrets = "${config.system.build.initialRamdiskSecretAppender}/bin/append-initrd-secrets";
diff --git a/nixos/modules/system/activation/top-level.nix b/nixos/modules/system/activation/top-level.nix
index c4427149d9c9..b853d46665b1 100644
--- a/nixos/modules/system/activation/top-level.nix
+++ b/nixos/modules/system/activation/top-level.nix
@@ -5,7 +5,7 @@ with lib;
 let
   systemBuilder =
     let
-      kernelPath = "${config.boot.kernelPackages.kernel}/" +
+      kernelPath = "${config.boot.kernel.packages.kernel}/" +
         "${config.system.boot.loader.kernelFile}";
       initrdPath = "${config.system.build.initialRamdisk}/" +
         "${config.system.boot.loader.initrdFile}";
@@ -61,7 +61,7 @@ let
 
       echo -n "systemd ${toString config.systemd.package.interfaceVersion}" > $out/init-interface-version
       echo -n "$nixosLabel" > $out/nixos-version
-      echo -n "${config.boot.kernelPackages.stdenv.hostPlatform.system}" > $out/system
+      echo -n "${config.boot.kernel.packages.stdenv.hostPlatform.system}" > $out/system
 
       mkdir $out/bin
       export localeArchive="${config.i18n.glibcLocales}/lib/locale/locale-archive"
diff --git a/nixos/modules/system/boot/initrd-network.nix b/nixos/modules/system/boot/initrd-network.nix
index e8bbf1d04032..ac352321cd4f 100644
--- a/nixos/modules/system/boot/initrd-network.nix
+++ b/nixos/modules/system/boot/initrd-network.nix
@@ -103,7 +103,7 @@ in
 
   config = mkIf cfg.enable {
 
-    boot.initrd.kernelModules = [ "af_packet" ];
+    boot.initrd.kernel.modules = [ "af_packet" ];
 
     boot.initrd.extraUtilsCommands = ''
       copy_bin_and_libs ${pkgs.klibc}/lib/klibc/bin.static/ipconfig
diff --git a/nixos/modules/system/boot/initrd-openvpn.nix b/nixos/modules/system/boot/initrd-openvpn.nix
index 2530240628e4..41de559bfd70 100644
--- a/nixos/modules/system/boot/initrd-openvpn.nix
+++ b/nixos/modules/system/boot/initrd-openvpn.nix
@@ -47,7 +47,7 @@ in
     ];
 
     # Add kernel modules needed for OpenVPN
-    boot.initrd.kernelModules = [ "tun" "tap" ];
+    boot.initrd.kernel.modules = [ "tun" "tap" ];
 
     # Add openvpn and ip binaries to the initrd
     # The shared libraries are required for DNS resolution
diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
index 8a3e89e5888b..019d0f7c7fc7 100644
--- a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
+++ b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
@@ -243,7 +243,7 @@ in {
   config = mkIf cfg.enable {
     assertions = [
       {
-        assertion = (config.boot.kernelPackages.kernel.features or { efiBootStub = true; }) ? efiBootStub;
+        assertion = (config.boot.kernel.packages.kernel.features or { efiBootStub = true; }) ? efiBootStub;
         message = "This kernel does not support the EFI boot stub";
       }
     ] ++ concatMap (filename: [
diff --git a/nixos/modules/system/boot/luksroot.nix b/nixos/modules/system/boot/luksroot.nix
index 71036044a2dc..8245cefb7d7d 100644
--- a/nixos/modules/system/boot/luksroot.nix
+++ b/nixos/modules/system/boot/luksroot.nix
@@ -4,7 +4,7 @@ with lib;
 
 let
   luks = config.boot.initrd.luks;
-  kernelPackages = config.boot.kernelPackages;
+  kernelPackages = config.boot.kernel.packages;
   defaultPrio = (mkOptionDefault {}).priority;
 
   commonFunctions = ''
diff --git a/nixos/modules/system/boot/networkd.nix b/nixos/modules/system/boot/networkd.nix
index d88f88f9fdaf..b3b921fde1a6 100644
--- a/nixos/modules/system/boot/networkd.nix
+++ b/nixos/modules/system/boot/networkd.nix
@@ -3208,7 +3208,7 @@ let
         "${config.boot.initrd.systemd.package}/lib/systemd/systemd-networkd-wait-online"
         "${config.boot.initrd.systemd.package}/lib/systemd/systemd-network-generator"
       ];
-      kernelModules = [ "af_packet" ];
+      kernel.modules = [ "af_packet" ];
 
       systemd.services.nixos-flush-networkd = mkIf config.boot.initrd.network.flushBeforeStage2 {
         description = "Flush Network Configuration";
diff --git a/nixos/modules/system/boot/stage-1.nix b/nixos/modules/system/boot/stage-1.nix
index dcb15cf7d42b..e681cf15036c 100644
--- a/nixos/modules/system/boot/stage-1.nix
+++ b/nixos/modules/system/boot/stage-1.nix
@@ -11,7 +11,7 @@ let
 
   udev = config.systemd.package;
 
-  kernel-name = config.boot.kernelPackages.kernel.name or "kernel";
+  kernel-name = config.boot.kernel.packages.kernel.name or "kernel";
 
   modulesTree = config.system.modulesTree.override { name = kernel-name + "-modules"; };
   firmware = config.hardware.firmware;
@@ -19,7 +19,7 @@ let
 
   # Determine the set of modules that we need to mount the root FS.
   modulesClosure = pkgs.makeModulesClosure {
-    rootModules = config.boot.initrd.availableKernelModules ++ config.boot.initrd.kernelModules;
+    rootModules = config.boot.initrd.availableKernelModules ++ config.boot.initrd.kernel.modules;
     kernel = modulesTree;
     firmware = firmware;
     allowMissing = false;
@@ -321,7 +321,9 @@ let
     inherit (config.system.build) earlyMountScript;
 
     inherit (config.boot.initrd) checkJournalingFS verbose
-      preLVMCommands preDeviceCommands postDeviceCommands postMountCommands preFailCommands kernelModules;
+      preLVMCommands preDeviceCommands postDeviceCommands postMountCommands preFailCommands;
+
+    inherit (config.boot.initrd.kernel) modules;
 
     resumeDevices = map (sd: if sd ? device then sd.device else "/dev/disk/by-label/${sd.label}")
                     (filter (sd: hasPrefix "/dev/" sd.device && !sd.randomEncryption.enable
@@ -585,7 +587,7 @@ in
 
     boot.initrd.compressor = mkOption {
       default = (
-        if lib.versionAtLeast config.boot.kernelPackages.kernel.version "5.9"
+        if lib.versionAtLeast config.boot.kernel.packages.kernel.version "5.9"
         then "zstd"
         else "gzip"
       );
diff --git a/nixos/modules/system/boot/systemd/initrd.nix b/nixos/modules/system/boot/systemd/initrd.nix
index 3f40a5b2dfa0..60fd463dfef4 100644
--- a/nixos/modules/system/boot/systemd/initrd.nix
+++ b/nixos/modules/system/boot/systemd/initrd.nix
@@ -93,12 +93,12 @@ let
 
   needMakefs = lib.any (fs: fs.autoFormat) fileSystems;
 
-  kernel-name = config.boot.kernelPackages.kernel.name or "kernel";
+  kernel-name = config.boot.kernel.packages.kernel.name or "kernel";
   modulesTree = config.system.modulesTree.override { name = kernel-name + "-modules"; };
   firmware = config.hardware.firmware;
   # Determine the set of modules that we need to mount the root FS.
   modulesClosure = pkgs.makeModulesClosure {
-    rootModules = config.boot.initrd.availableKernelModules ++ config.boot.initrd.kernelModules;
+    rootModules = config.boot.initrd.availableKernelModules ++ config.boot.initrd.kernel.modules;
     kernel = modulesTree;
     firmware = firmware;
     allowMissing = false;
@@ -371,7 +371,7 @@ in {
         "/lib/modules".source = "${modulesClosure}/lib/modules";
         "/lib/firmware".source = "${modulesClosure}/lib/firmware";
 
-        "/etc/modules-load.d/nixos.conf".text = concatStringsSep "\n" config.boot.initrd.kernelModules;
+        "/etc/modules-load.d/nixos.conf".text = concatStringsSep "\n" config.boot.initrd.kernel.modules;
 
         # We can use either ! or * to lock the root account in the
         # console, but some software like OpenSSH won't even allow you
diff --git a/nixos/modules/system/boot/uvesafb.nix b/nixos/modules/system/boot/uvesafb.nix
index b10dc42887a1..1721b57141b9 100644
--- a/nixos/modules/system/boot/uvesafb.nix
+++ b/nixos/modules/system/boot/uvesafb.nix
@@ -16,10 +16,10 @@ in {
       v86d.package = mkOption {
         type = types.package;
         description = mdDoc "Which v86d package to use with uvesafb";
-        defaultText = ''config.boot.kernelPackages.v86d.overrideAttrs (old: {
+        defaultText = ''config.boot.kernel.packages.v86d.overrideAttrs (old: {
           hardeningDisable = [ "all" ];
         })'';
-        default = config.boot.kernelPackages.v86d.overrideAttrs (old: {
+        default = config.boot.kernel.packages.v86d.overrideAttrs (old: {
           hardeningDisable = [ "all" ];
         });
       };
@@ -27,7 +27,7 @@ in {
   };
   config = mkIf cfg.enable {
     boot.initrd = {
-      kernelModules = [ "uvesafb" ];
+      kernel.modules = [ "uvesafb" ];
       extraFiles."/usr/v86d".source = cfg.v86d.package;
     };
 
diff --git a/nixos/modules/tasks/cpu-freq.nix b/nixos/modules/tasks/cpu-freq.nix
index 6869ef8b7915..0cc2655c8e66 100644
--- a/nixos/modules/tasks/cpu-freq.nix
+++ b/nixos/modules/tasks/cpu-freq.nix
@@ -3,7 +3,7 @@
 with lib;
 
 let
-  cpupower = config.boot.kernelPackages.cpupower;
+  cpupower = config.boot.kernel.packages.cpupower;
   cfg = config.powerManagement;
 in
 
@@ -65,7 +65,7 @@ in
     in
     mkIf enable {
 
-      boot.kernelModules = optional governorEnable "cpufreq_${cfg.cpuFreqGovernor}";
+      boot.kernel.modules = optional governorEnable "cpufreq_${cfg.cpuFreqGovernor}";
 
       environment.systemPackages = [ cpupower ];
 
diff --git a/nixos/modules/tasks/filesystems/apfs.nix b/nixos/modules/tasks/filesystems/apfs.nix
index 2f2be351df61..ad0874a83606 100644
--- a/nixos/modules/tasks/filesystems/apfs.nix
+++ b/nixos/modules/tasks/filesystems/apfs.nix
@@ -13,9 +13,9 @@ in
 
     system.fsPackages = [ pkgs.apfsprogs ];
 
-    boot.extraModulePackages = [ config.boot.kernelPackages.apfs ];
+    boot.extraModulePackages = [ config.boot.kernel.packages.apfs ];
 
-    boot.initrd.kernelModules = mkIf inInitrd [ "apfs" ];
+    boot.initrd.kernel.modules = mkIf inInitrd [ "apfs" ];
 
     # Don't copy apfsck into the initramfs since it does not support repairing the filesystem
   };
diff --git a/nixos/modules/tasks/filesystems/bcachefs.nix b/nixos/modules/tasks/filesystems/bcachefs.nix
index 851c09781339..6122144f6a23 100644
--- a/nixos/modules/tasks/filesystems/bcachefs.nix
+++ b/nixos/modules/tasks/filesystems/bcachefs.nix
@@ -49,7 +49,7 @@ in
       environment.systemPackages = lib.optional (config.boot.initrd.systemd.enable) pkgs.bcachefs-tools;
 
       # use kernel package with bcachefs support until it's in mainline
-      boot.kernelPackages = pkgs.linuxPackages_testing_bcachefs;
+      boot.kernel.packages = pkgs.linuxPackages_testing_bcachefs;
     }
 
     (mkIf ((elem "bcachefs" config.boot.initrd.supportedFilesystems) || (bootFs != {})) {
diff --git a/nixos/modules/tasks/filesystems/btrfs.nix b/nixos/modules/tasks/filesystems/btrfs.nix
index 82fdd6058710..58d115e02b96 100644
--- a/nixos/modules/tasks/filesystems/btrfs.nix
+++ b/nixos/modules/tasks/filesystems/btrfs.nix
@@ -53,10 +53,10 @@ in
     (mkIf enableBtrfs {
       system.fsPackages = [ pkgs.btrfs-progs ];
 
-      boot.initrd.kernelModules = mkIf inInitrd [ "btrfs" ];
+      boot.initrd.kernel.modules = mkIf inInitrd [ "btrfs" ];
       boot.initrd.availableKernelModules = mkIf inInitrd (
         [ "crc32c" ]
-        ++ optionals (config.boot.kernelPackages.kernel.kernelAtLeast "5.5") [
+        ++ optionals (config.boot.kernel.packages.kernel.kernelAtLeast "5.5") [
           # Needed for mounting filesystems with new checksums
           "xxhash_generic"
           "blake2b_generic"
diff --git a/nixos/modules/tasks/filesystems/exfat.nix b/nixos/modules/tasks/filesystems/exfat.nix
index 540b9b91c3ec..104aa83064f8 100644
--- a/nixos/modules/tasks/filesystems/exfat.nix
+++ b/nixos/modules/tasks/filesystems/exfat.nix
@@ -4,7 +4,7 @@ with lib;
 
 {
   config = mkIf (any (fs: fs == "exfat") config.boot.supportedFilesystems) {
-    system.fsPackages = if config.boot.kernelPackages.kernelOlder "5.7" then [
+    system.fsPackages = if config.boot.kernel.packages.kernelOlder "5.7" then [
       pkgs.exfat # FUSE
     ] else [
       pkgs.exfatprogs # non-FUSE
diff --git a/nixos/modules/tasks/filesystems/jfs.nix b/nixos/modules/tasks/filesystems/jfs.nix
index 6d80c4c657da..efaf374763fe 100644
--- a/nixos/modules/tasks/filesystems/jfs.nix
+++ b/nixos/modules/tasks/filesystems/jfs.nix
@@ -10,7 +10,7 @@ in
 
     system.fsPackages = [ pkgs.jfsutils ];
 
-    boot.initrd.kernelModules = mkIf inInitrd [ "jfs" ];
+    boot.initrd.kernel.modules = mkIf inInitrd [ "jfs" ];
 
     boot.initrd.extraUtilsCommands = mkIf (inInitrd && !config.boot.initrd.systemd.enable) ''
       copy_bin_and_libs ${pkgs.jfsutils}/sbin/fsck.jfs
diff --git a/nixos/modules/tasks/filesystems/nfs.nix b/nixos/modules/tasks/filesystems/nfs.nix
index 8c631f0772db..161a3a9b9231 100644
--- a/nixos/modules/tasks/filesystems/nfs.nix
+++ b/nixos/modules/tasks/filesystems/nfs.nix
@@ -78,7 +78,7 @@ in
 
     system.fsPackages = [ pkgs.nfs-utils ];
 
-    boot.initrd.kernelModules = mkIf inInitrd [ "nfs" ];
+    boot.initrd.kernel.modules = mkIf inInitrd [ "nfs" ];
 
     systemd.packages = [ pkgs.nfs-utils ];
 
diff --git a/nixos/modules/tasks/filesystems/reiserfs.nix b/nixos/modules/tasks/filesystems/reiserfs.nix
index 7b017a83db84..df8c56281ca5 100644
--- a/nixos/modules/tasks/filesystems/reiserfs.nix
+++ b/nixos/modules/tasks/filesystems/reiserfs.nix
@@ -13,7 +13,7 @@ in
 
     system.fsPackages = [ pkgs.reiserfsprogs ];
 
-    boot.initrd.kernelModules = mkIf inInitrd [ "reiserfs" ];
+    boot.initrd.kernel.modules = mkIf inInitrd [ "reiserfs" ];
 
     boot.initrd.extraUtilsCommands = mkIf (inInitrd && !config.boot.initrd.systemd.enable)
       ''
diff --git a/nixos/modules/tasks/filesystems/unionfs-fuse.nix b/nixos/modules/tasks/filesystems/unionfs-fuse.nix
index f9954b5182f9..b5b1f43e1872 100644
--- a/nixos/modules/tasks/filesystems/unionfs-fuse.nix
+++ b/nixos/modules/tasks/filesystems/unionfs-fuse.nix
@@ -4,7 +4,7 @@
   config = lib.mkMerge [
 
     (lib.mkIf (lib.any (fs: fs == "unionfs-fuse") config.boot.initrd.supportedFilesystems) {
-      boot.initrd.kernelModules = [ "fuse" ];
+      boot.initrd.kernel.modules = [ "fuse" ];
 
       boot.initrd.extraUtilsCommands = lib.mkIf (!config.boot.initrd.systemd.enable) ''
         copy_bin_and_libs ${pkgs.fuse}/sbin/mount.fuse
diff --git a/nixos/modules/tasks/filesystems/vboxsf.nix b/nixos/modules/tasks/filesystems/vboxsf.nix
index 5497194f6a8d..206ab7056849 100644
--- a/nixos/modules/tasks/filesystems/vboxsf.nix
+++ b/nixos/modules/tasks/filesystems/vboxsf.nix
@@ -17,7 +17,7 @@ in
 
     system.fsPackages = [ package ];
 
-    boot.initrd.kernelModules = mkIf inInitrd [ "vboxsf" ];
+    boot.initrd.kernel.modules = mkIf inInitrd [ "vboxsf" ];
 
   };
 }
diff --git a/nixos/modules/tasks/filesystems/vfat.nix b/nixos/modules/tasks/filesystems/vfat.nix
index 5421b617b43b..11bae136715a 100644
--- a/nixos/modules/tasks/filesystems/vfat.nix
+++ b/nixos/modules/tasks/filesystems/vfat.nix
@@ -13,7 +13,7 @@ in
 
     system.fsPackages = [ pkgs.dosfstools pkgs.mtools ];
 
-    boot.initrd.kernelModules = mkIf inInitrd [ "vfat" "nls_cp437" "nls_iso8859-1" ];
+    boot.initrd.kernel.modules = mkIf inInitrd [ "vfat" "nls_cp437" "nls_iso8859-1" ];
 
     boot.initrd.extraUtilsCommands = mkIf (inInitrd && !config.boot.initrd.systemd.enable)
       ''
diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
index f18ab10bafd7..0c589767aa67 100644
--- a/nixos/modules/tasks/filesystems/zfs.nix
+++ b/nixos/modules/tasks/filesystems/zfs.nix
@@ -535,22 +535,22 @@ in
       ];
 
       boot = {
-        kernelModules = [ "zfs" ];
+        kernel.modules = [ "zfs" ];
         # https://github.com/openzfs/zfs/issues/260
         # https://github.com/openzfs/zfs/issues/12842
         # https://github.com/NixOS/nixpkgs/issues/106093
-        kernelParams = lib.optionals (!config.boot.zfs.allowHibernation) [ "nohibernate" ];
+        kernel.params = lib.optionals (!config.boot.zfs.allowHibernation) [ "nohibernate" ];
 
         extraModulePackages = [
           (if config.boot.zfs.enableUnstable then
-            config.boot.kernelPackages.zfsUnstable
+            config.boot.kernel.packages.zfsUnstable
            else
-            config.boot.kernelPackages.zfs)
+            config.boot.kernel.packages.zfs)
         ];
       };
 
       boot.initrd = mkIf inInitrd {
-        kernelModules = [ "zfs" ] ++ optional (!cfgZfs.enableUnstable) "spl";
+        kernel.modules = [ "zfs" ] ++ optional (!cfgZfs.enableUnstable) "spl";
         extraUtilsCommands =
           ''
             copy_bin_and_libs ${cfgZfs.package}/sbin/zfs
diff --git a/nixos/modules/tasks/lvm.nix b/nixos/modules/tasks/lvm.nix
index a14f26c02e48..9db1af6a2a4f 100644
--- a/nixos/modules/tasks/lvm.nix
+++ b/nixos/modules/tasks/lvm.nix
@@ -58,7 +58,7 @@ in {
     })
     (mkIf cfg.boot.thin.enable {
       boot.initrd = {
-        kernelModules = [ "dm-snapshot" "dm-thin-pool" ];
+        kernel.modules = [ "dm-snapshot" "dm-thin-pool" ];
 
         systemd.initrdBin = lib.mkIf config.boot.initrd.services.lvm.enable [ pkgs.thin-provisioning-tools ];
 
@@ -84,7 +84,7 @@ in {
     (mkIf cfg.boot.vdo.enable {
       boot = {
         initrd = {
-          kernelModules = [ "kvdo" ];
+          kernel.modules = [ "kvdo" ];
 
           systemd.initrdBin = lib.mkIf config.boot.initrd.services.lvm.enable [ pkgs.vdo ];
 
@@ -102,7 +102,7 @@ in {
             done
           '';
         };
-        extraModulePackages = [ config.boot.kernelPackages.kvdo ];
+        extraModulePackages = [ config.boot.kernel.packages.kvdo ];
       };
 
       services.lvm.package = mkOverride 999 pkgs.lvm2_vdo;  # this overrides mkDefault
diff --git a/nixos/modules/tasks/network-interfaces.nix b/nixos/modules/tasks/network-interfaces.nix
index 954d7ffba71d..c0f21e60519b 100644
--- a/nixos/modules/tasks/network-interfaces.nix
+++ b/nixos/modules/tasks/network-interfaces.nix
@@ -1359,7 +1359,7 @@ in
         }
       ];
 
-    boot.kernelModules = [ ]
+    boot.kernel.modules = [ ]
       ++ optional hasVirtuals "tun"
       ++ optional hasSits "sit"
       ++ optional hasGres "gre"
diff --git a/nixos/modules/tasks/scsi-link-power-management.nix b/nixos/modules/tasks/scsi-link-power-management.nix
index a5395657e992..0af7cc72641b 100644
--- a/nixos/modules/tasks/scsi-link-power-management.nix
+++ b/nixos/modules/tasks/scsi-link-power-management.nix
@@ -6,7 +6,7 @@ let
 
   cfg = config.powerManagement.scsiLinkPolicy;
 
-  kernel = config.boot.kernelPackages.kernel;
+  kernel = config.boot.kernel.packages.kernel;
 
   allowedValues = [
     "min_power"
diff --git a/nixos/modules/virtualisation/amazon-image.nix b/nixos/modules/virtualisation/amazon-image.nix
index aa44f2642697..d96e1c4b857a 100644
--- a/nixos/modules/virtualisation/amazon-image.nix
+++ b/nixos/modules/virtualisation/amazon-image.nix
@@ -47,9 +47,9 @@ in
     boot.zfs.devNodes = mkIf cfg.zfs.enable "/dev/";
 
     boot.extraModulePackages = [
-      config.boot.kernelPackages.ena
+      config.boot.kernel.packages.ena
     ];
-    boot.initrd.kernelModules = [ "xen-blkfront" ];
+    boot.initrd.kernel.modules = [ "xen-blkfront" ];
     boot.initrd.availableKernelModules = [ "nvme" ];
     boot.kernelParams = [ "console=ttyS0,115200n8" "random.trust_cpu=on" ];
 
diff --git a/nixos/modules/virtualisation/anbox.nix b/nixos/modules/virtualisation/anbox.nix
index c7e9e23c4c92..4b4f2a55cdd5 100644
--- a/nixos/modules/virtualisation/anbox.nix
+++ b/nixos/modules/virtualisation/anbox.nix
@@ -5,7 +5,7 @@ with lib;
 let
 
   cfg = config.virtualisation.anbox;
-  kernelPackages = config.boot.kernelPackages;
+  kernelPackages = config.boot.kernel.packages;
   addrOpts = v: addr: pref: name: {
     address = mkOption {
       default = addr;
@@ -67,7 +67,7 @@ in
   config = mkIf cfg.enable {
 
     assertions = singleton {
-      assertion = versionAtLeast (getVersion config.boot.kernelPackages.kernel) "4.18";
+      assertion = versionAtLeast (getVersion config.boot.kernel.packages.kernel) "4.18";
       message = "Anbox needs user namespace support to work properly";
     };
 
diff --git a/nixos/modules/virtualisation/azure-agent.nix b/nixos/modules/virtualisation/azure-agent.nix
index 6e6021cf80fe..29bdaa57f93e 100644
--- a/nixos/modules/virtualisation/azure-agent.nix
+++ b/nixos/modules/virtualisation/azure-agent.nix
@@ -43,7 +43,7 @@ in
         message = "Windows Azure Linux Agent is not compatible with NetworkManager";
       }];
 
-    boot.initrd.kernelModules = [ "ata_piix" ];
+    boot.initrd.kernel.modules = [ "ata_piix" ];
     networking.firewall.allowedUDPPorts = [ 68 ];
 
 
diff --git a/nixos/modules/virtualisation/azure-common.nix b/nixos/modules/virtualisation/azure-common.nix
index cd1ffdb6cbcc..d766283471f4 100644
--- a/nixos/modules/virtualisation/azure-common.nix
+++ b/nixos/modules/virtualisation/azure-common.nix
@@ -8,7 +8,7 @@ with lib;
   virtualisation.azure.agent.enable = true;
 
   boot.kernelParams = [ "console=ttyS0" "earlyprintk=ttyS0" "rootdelay=300" "panic=1" "boot.panic_on_fail" ];
-  boot.initrd.kernelModules = [ "hv_vmbus" "hv_netvsc" "hv_utils" "hv_storvsc" ];
+  boot.initrd.kernel.modules = [ "hv_vmbus" "hv_netvsc" "hv_utils" "hv_storvsc" ];
 
   # Generate a GRUB menu.
   boot.loader.grub.device = "/dev/sda";
diff --git a/nixos/modules/virtualisation/containers.nix b/nixos/modules/virtualisation/containers.nix
index 3e33cabf2660..144eb83fc459 100644
--- a/nixos/modules/virtualisation/containers.nix
+++ b/nixos/modules/virtualisation/containers.nix
@@ -120,7 +120,7 @@ in
       engine = {
         init_path = "${pkgs.catatonit}/bin/catatonit";
       } // lib.optionalAttrs cfg.ociSeccompBpfHook.enable {
-        hooks_dir = [ config.boot.kernelPackages.oci-seccomp-bpf-hook ];
+        hooks_dir = [ config.boot.kernel.packages.oci-seccomp-bpf-hook ];
       };
     };
 
diff --git a/nixos/modules/virtualisation/cri-o.nix b/nixos/modules/virtualisation/cri-o.nix
index dacd700537c7..eabb1203666d 100644
--- a/nixos/modules/virtualisation/cri-o.nix
+++ b/nixos/modules/virtualisation/cri-o.nix
@@ -118,7 +118,7 @@ in
         pinns_path = "${cfg.package}/bin/pinns";
         hooks_dir =
           optional (config.virtualisation.containers.ociSeccompBpfHook.enable)
-            config.boot.kernelPackages.oci-seccomp-bpf-hook;
+            config.boot.kernel.packages.oci-seccomp-bpf-hook;
 
         default_runtime = mkIf (cfg.runtime != null) cfg.runtime;
         runtimes = mkIf (cfg.runtime != null) {
diff --git a/nixos/modules/virtualisation/digital-ocean-config.nix b/nixos/modules/virtualisation/digital-ocean-config.nix
index e004b7880aad..2968467e5e43 100644
--- a/nixos/modules/virtualisation/digital-ocean-config.nix
+++ b/nixos/modules/virtualisation/digital-ocean-config.nix
@@ -39,8 +39,8 @@ with lib;
       boot = {
         growPartition = true;
         kernelParams = [ "console=ttyS0" "panic=1" "boot.panic_on_fail" ];
-        initrd.kernelModules = [ "virtio_scsi" ];
-        kernelModules = [ "virtio_pci" "virtio_net" ];
+        initrd.kernel.modules = [ "virtio_scsi" ];
+        kernel.modules = [ "virtio_pci" "virtio_net" ];
         loader = {
           grub.device = "/dev/vda";
           timeout = 0;
diff --git a/nixos/modules/virtualisation/docker.nix b/nixos/modules/virtualisation/docker.nix
index 046b8e2f7901..97b82e5b91aa 100644
--- a/nixos/modules/virtualisation/docker.nix
+++ b/nixos/modules/virtualisation/docker.nix
@@ -163,7 +163,7 @@ in
   ###### implementation
 
   config = mkIf cfg.enable (mkMerge [{
-      boot.kernelModules = [ "bridge" "veth" "br_netfilter" "xt_nat" ];
+      boot.kernel.modules = [ "bridge" "veth" "br_netfilter" "xt_nat" ];
       boot.kernel.sysctl = {
         "net.ipv4.conf.all.forwarding" = mkOverride 98 true;
         "net.ipv4.conf.default.forwarding" = mkOverride 98 true;
diff --git a/nixos/modules/virtualisation/google-compute-config.nix b/nixos/modules/virtualisation/google-compute-config.nix
index cf94ce0faf36..d99ba4c1fb28 100644
--- a/nixos/modules/virtualisation/google-compute-config.nix
+++ b/nixos/modules/virtualisation/google-compute-config.nix
@@ -25,8 +25,8 @@ in
 
   boot.growPartition = true;
   boot.kernelParams = [ "console=ttyS0" "panic=1" "boot.panic_on_fail" ];
-  boot.initrd.kernelModules = [ "virtio_scsi" ];
-  boot.kernelModules = [ "virtio_pci" "virtio_net" ];
+  boot.initrd.kernel.modules = [ "virtio_scsi" ];
+  boot.kernel.modules = [ "virtio_pci" "virtio_net" ];
 
   # Generate a GRUB menu.
   boot.loader.grub.device = "/dev/sda";
diff --git a/nixos/modules/virtualisation/hyperv-guest.nix b/nixos/modules/virtualisation/hyperv-guest.nix
index cba4f92abe82..d7aaebf52e7a 100644
--- a/nixos/modules/virtualisation/hyperv-guest.nix
+++ b/nixos/modules/virtualisation/hyperv-guest.nix
@@ -27,7 +27,7 @@ in {
 
   config = mkIf cfg.enable {
     boot = {
-      initrd.kernelModules = [
+      initrd.kernel.modules = [
         "hv_balloon" "hv_netvsc" "hv_storvsc" "hv_utils" "hv_vmbus"
       ];
 
@@ -38,7 +38,7 @@ in {
       ];
     };
 
-    environment.systemPackages = [ config.boot.kernelPackages.hyperv-daemons.bin ];
+    environment.systemPackages = [ config.boot.kernel.packages.hyperv-daemons.bin ];
 
     # enable hotadding cpu/memory
     services.udev.packages = lib.singleton (pkgs.writeTextFile {
@@ -54,7 +54,7 @@ in {
     });
 
     systemd = {
-      packages = [ config.boot.kernelPackages.hyperv-daemons.lib ];
+      packages = [ config.boot.kernel.packages.hyperv-daemons.lib ];
 
       targets.hyperv-daemons = {
         wantedBy = [ "multi-user.target" ];
diff --git a/nixos/modules/virtualisation/kvmgt.nix b/nixos/modules/virtualisation/kvmgt.nix
index 1e02636f81f4..8d3d31adb447 100644
--- a/nixos/modules/virtualisation/kvmgt.nix
+++ b/nixos/modules/virtualisation/kvmgt.nix
@@ -5,7 +5,7 @@ with lib;
 let
   cfg = config.virtualisation.kvmgt;
 
-  kernelPackages = config.boot.kernelPackages;
+  kernelPackages = config.boot.kernel.packages;
 
   vgpuOptions = {
     uuid = mkOption {
@@ -48,7 +48,7 @@ in {
       message = "KVMGT is not properly supported for kernels older than 4.16";
     };
 
-    boot.kernelModules = [ "kvmgt" ];
+    boot.kernel.modules = [ "kvmgt" ];
     boot.kernelParams = [ "i915.enable_gvt=1" ];
 
     services.udev.extraRules = ''
diff --git a/nixos/modules/virtualisation/libvirtd.nix b/nixos/modules/virtualisation/libvirtd.nix
index 8dfe04cea542..4f8629148a05 100644
--- a/nixos/modules/virtualisation/libvirtd.nix
+++ b/nixos/modules/virtualisation/libvirtd.nix
@@ -277,7 +277,7 @@ in
       etc.ethertypes.source = "${pkgs.iptables}/etc/ethertypes";
     };
 
-    boot.kernelModules = [ "tun" ];
+    boot.kernel.modules = [ "tun" ];
 
     users.groups.libvirtd.gid = config.ids.gids.libvirtd;
 
diff --git a/nixos/modules/virtualisation/linode-config.nix b/nixos/modules/virtualisation/linode-config.nix
index bbf81bda9c02..e4cfdd5b41a5 100644
--- a/nixos/modules/virtualisation/linode-config.nix
+++ b/nixos/modules/virtualisation/linode-config.nix
@@ -49,8 +49,8 @@ with lib;
     ];
 
     # Set Up LISH Serial Connection
-    kernelParams = [ "console=ttyS0,19200n8" ];
-    kernelModules = [ "virtio_net" ];
+    kernel.params = [ "console=ttyS0,19200n8" ];
+    kernel.modules = [ "virtio_net" ];
 
     loader = {
       # Increase Timeout to Allow LISH Connection
diff --git a/nixos/modules/virtualisation/lxd.nix b/nixos/modules/virtualisation/lxd.nix
index 738382ef41a5..bf8ba4759873 100644
--- a/nixos/modules/virtualisation/lxd.nix
+++ b/nixos/modules/virtualisation/lxd.nix
@@ -184,7 +184,7 @@ in {
       "kernel.keys.maxkeys" = 2000;
     };
 
-    boot.kernelModules = [ "veth" "xt_comment" "xt_CHECKSUM" "xt_MASQUERADE" ]
+    boot.kernel.modules = [ "veth" "xt_comment" "xt_CHECKSUM" "xt_MASQUERADE" ]
       ++ optionals (!config.networking.nftables.enable) [ "iptable_mangle" ];
   };
 }
diff --git a/nixos/modules/virtualisation/nixos-containers.nix b/nixos/modules/virtualisation/nixos-containers.nix
index c3949564d4bd..08a4b56bfd3b 100644
--- a/nixos/modules/virtualisation/nixos-containers.nix
+++ b/nixos/modules/virtualisation/nixos-containers.nix
@@ -290,7 +290,7 @@ let
     DeviceAllow = map (d: "${d.node} ${d.modifier}") cfg.allowedDevices;
   };
 
-  kernelVersion = config.boot.kernelPackages.kernel.version;
+  kernelVersion = config.boot.kernel.packages.kernel.version;
 
   bindMountOpts = { name, ... }: {
 
@@ -890,7 +890,7 @@ in
       nixos-container
     ];
 
-    boot.kernelModules = [
+    boot.kernel.modules = [
       "bridge"
       "macvlan"
       "tap"
diff --git a/nixos/modules/virtualisation/openvswitch.nix b/nixos/modules/virtualisation/openvswitch.nix
index 32646f60f8e0..c2cb4d822dc2 100644
--- a/nixos/modules/virtualisation/openvswitch.nix
+++ b/nixos/modules/virtualisation/openvswitch.nix
@@ -56,7 +56,7 @@ in {
 
   in {
     environment.systemPackages = [ cfg.package ];
-    boot.kernelModules = [ "tun" "openvswitch" ];
+    boot.kernel.modules = [ "tun" "openvswitch" ];
 
     boot.extraModulePackages = [ cfg.package ];
 
diff --git a/nixos/modules/virtualisation/parallels-guest.nix b/nixos/modules/virtualisation/parallels-guest.nix
index dba8ce02b724..9bfcaaa2adbd 100644
--- a/nixos/modules/virtualisation/parallels-guest.nix
+++ b/nixos/modules/virtualisation/parallels-guest.nix
@@ -33,9 +33,9 @@ in
 
       package = mkOption {
         type = types.nullOr types.package;
-        default = config.boot.kernelPackages.prl-tools;
-        defaultText = "config.boot.kernelPackages.prl-tools";
-        example = literalExpression "config.boot.kernelPackages.prl-tools";
+        default = config.boot.kernel.packages.prl-tools;
+        defaultText = "config.boot.kernel.packages.prl-tools";
+        example = literalExpression "config.boot.kernel.packages.prl-tools";
         description = lib.mdDoc ''
           Defines which package to use for prl-tools. Override to change the version.
         '';
@@ -52,7 +52,7 @@ in
 
     boot.extraModulePackages = [ prl-tools ];
 
-    boot.kernelModules = [ "prl_fs" "prl_fs_freeze" "prl_tg" ]
+    boot.kernel.modules = [ "prl_fs" "prl_fs_freeze" "prl_tg" ]
       ++ optional (pkgs.stdenv.hostPlatform.system == "aarch64-linux") "prl_notifier";
 
     services.timesyncd.enable = false;
diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
index f576676fa335..75de32038ff0 100644
--- a/nixos/modules/virtualisation/qemu-vm.nix
+++ b/nixos/modules/virtualisation/qemu-vm.nix
@@ -961,7 +961,7 @@ in
     boot.loader.grub.device = mkVMOverride (if cfg.useEFIBoot then "nodev" else cfg.bootLoaderDevice);
     boot.loader.grub.gfxmodeBios = with cfg.resolution; "${toString x}x${toString y}";
 
-    boot.initrd.kernelModules = optionals (cfg.useNixStoreImage && !cfg.writableStore) [ "erofs" ];
+    boot.initrd.kernel.modules = optionals (cfg.useNixStoreImage && !cfg.writableStore) [ "erofs" ];
 
     boot.loader.supportsInitrdSecrets = mkIf (!cfg.useBootLoader) (mkVMOverride false);
 
diff --git a/nixos/modules/virtualisation/virtualbox-guest.nix b/nixos/modules/virtualisation/virtualbox-guest.nix
index 94f70c65436c..a5fa926bdeb1 100644
--- a/nixos/modules/virtualisation/virtualbox-guest.nix
+++ b/nixos/modules/virtualisation/virtualbox-guest.nix
@@ -7,7 +7,7 @@ with lib;
 let
 
   cfg = config.virtualisation.virtualbox.guest;
-  kernel = config.boot.kernelPackages;
+  kernel = config.boot.kernel.packages;
 
 in
 
diff --git a/nixos/modules/virtualisation/virtualbox-host.nix b/nixos/modules/virtualisation/virtualbox-host.nix
index b1565a09682a..d2912f397596 100644
--- a/nixos/modules/virtualisation/virtualbox-host.nix
+++ b/nixos/modules/virtualisation/virtualbox-host.nix
@@ -10,7 +10,7 @@ let
     extensionPack = if cfg.enableExtensionPack then pkgs.virtualboxExtpack else null;
   };
 
-  kernelModules = config.boot.kernelPackages.virtualbox.override {
+  kernelModules = config.boot.kernel.packages.virtualbox.override {
     inherit virtualbox;
   };
 
@@ -93,7 +93,7 @@ in
   config = mkIf cfg.enable (mkMerge [{
     warnings = mkIf (config.nixpkgs.config.virtualbox.enableExtensionPack or false)
       ["'nixpkgs.virtualbox.enableExtensionPack' has no effect, please use 'virtualisation.virtualbox.host.enableExtensionPack'"];
-    boot.kernelModules = [ "vboxdrv" "vboxnetadp" "vboxnetflt" ];
+    boot.kernel.modules = [ "vboxdrv" "vboxnetadp" "vboxnetflt" ];
     boot.extraModulePackages = [ kernelModules ];
     environment.systemPackages = [ virtualbox ];
 
diff --git a/nixos/modules/virtualisation/vmware-guest.nix b/nixos/modules/virtualisation/vmware-guest.nix
index b8f0a4cf668e..b77d7feb2fa9 100644
--- a/nixos/modules/virtualisation/vmware-guest.nix
+++ b/nixos/modules/virtualisation/vmware-guest.nix
@@ -29,7 +29,7 @@ in
     } ];
 
     boot.initrd.availableKernelModules = [ "mptspi" ];
-    boot.initrd.kernelModules = [ "vmw_pvscsi" ];
+    boot.initrd.kernel.modules = [ "vmw_pvscsi" ];
 
     environment.systemPackages = [ open-vm-tools ];
 
diff --git a/nixos/modules/virtualisation/vmware-host.nix b/nixos/modules/virtualisation/vmware-host.nix
index 4b2dc28aeac7..283f9e2081a6 100644
--- a/nixos/modules/virtualisation/vmware-host.nix
+++ b/nixos/modules/virtualisation/vmware-host.nix
@@ -63,9 +63,9 @@ in
   };
 
   config = lib.mkIf cfg.enable {
-    boot.extraModulePackages = [ config.boot.kernelPackages.vmware ];
+    boot.extraModulePackages = [ config.boot.kernel.packages.vmware ];
     boot.extraModprobeConfig = "alias char-major-10-229 fuse";
-    boot.kernelModules = [ "vmw_pvscsi" "vmw_vmci" "vmmon" "vmnet" "fuse" ];
+    boot.kernel.modules = [ "vmw_pvscsi" "vmw_vmci" "vmmon" "vmnet" "fuse" ];
 
     environment.systemPackages = [ cfg.package ] ++ cfg.extraPackages;
     services.printing.drivers = [ cfg.package ];
diff --git a/nixos/modules/virtualisation/waydroid.nix b/nixos/modules/virtualisation/waydroid.nix
index 46e5f901015d..b3846789022b 100644
--- a/nixos/modules/virtualisation/waydroid.nix
+++ b/nixos/modules/virtualisation/waydroid.nix
@@ -5,7 +5,7 @@ with lib;
 let
 
   cfg = config.virtualisation.waydroid;
-  kernelPackages = config.boot.kernelPackages;
+  kernelPackages = config.boot.kernel.packages;
   waydroidGbinderConf = pkgs.writeText "waydroid.conf" ''
     [Protocol]
     /dev/binder = aidl2
@@ -27,7 +27,7 @@ in
 
   config = mkIf cfg.enable {
     assertions = singleton {
-      assertion = versionAtLeast (getVersion config.boot.kernelPackages.kernel) "4.18";
+      assertion = versionAtLeast (getVersion config.boot.kernel.packages.kernel) "4.18";
       message = "Waydroid needs user namespace support to work properly";
     };
 
diff --git a/nixos/modules/virtualisation/xen-dom0.nix b/nixos/modules/virtualisation/xen-dom0.nix
index 8f361a7ac020..9fc8bcb092f7 100644
--- a/nixos/modules/virtualisation/xen-dom0.nix
+++ b/nixos/modules/virtualisation/xen-dom0.nix
@@ -161,7 +161,7 @@ in
 
     environment.systemPackages = [ cfg.package ];
 
-    boot.kernelModules =
+    boot.kernel.modules =
       [ "xen-evtchn" "xen-gntdev" "xen-gntalloc" "xen-blkback" "xen-netback"
         "xen-pciback" "evtchn" "gntdev" "netbk" "blkbk" "xen-scsibk"
         "usbbk" "pciback" "xen-acpi-processor" "blktap2" "tun" "netxen_nic"
@@ -172,7 +172,7 @@ in
     # The xenfs module is needed in system.activationScripts.xen, but
     # the modprobe command there fails silently. Include xenfs in the
     # initrd as a work around.
-    boot.initrd.kernelModules = [ "xenfs" ];
+    boot.initrd.kernel.modules = [ "xenfs" ];
 
     # The radeonfb kernel module causes the screen to go black as soon
     # as it's loaded, so don't load it.
diff --git a/nixos/modules/virtualisation/xen-domU.nix b/nixos/modules/virtualisation/xen-domU.nix
index ce5a482b1145..bf5edafd3f38 100644
--- a/nixos/modules/virtualisation/xen-domU.nix
+++ b/nixos/modules/virtualisation/xen-domU.nix
@@ -5,7 +5,7 @@
 {
   boot.loader.grub.device = "nodev";
 
-  boot.initrd.kernelModules =
+  boot.initrd.kernel.modules =
     [ "xen-blkfront" "xen-tpmfront" "xen-kbdfront" "xen-fbfront"
       "xen-netfront" "xen-pcifront" "xen-scsifront"
     ];
diff --git a/nixos/tests/boot-stage1.nix b/nixos/tests/boot-stage1.nix
index f07802b8c31e..03c35382a5a0 100644
--- a/nixos/tests/boot-stage1.nix
+++ b/nixos/tests/boot-stage1.nix
@@ -5,8 +5,8 @@ import ./make-test-python.nix ({ pkgs, ... }: {
     boot.extraModulePackages = let
       compileKernelModule = name: source: pkgs.runCommandCC name rec {
         inherit source;
-        kdev = config.boot.kernelPackages.kernel.dev;
-        kver = config.boot.kernelPackages.kernel.modDirVersion;
+        kdev = config.boot.kernel.packages.kernel.dev;
+        kver = config.boot.kernel.packages.kernel.modDirVersion;
         ksrc = "${kdev}/lib/modules/${kver}/build";
         hardeningDisable = [ "pic" ];
         nativeBuildInputs = kdev.moduleBuildDependencies;
@@ -67,7 +67,7 @@ import ./make-test-python.nix ({ pkgs, ... }: {
 
     in lib.singleton kcanary;
 
-    boot.initrd.kernelModules = [ "kcanary" ];
+    boot.initrd.kernel.modules = [ "kcanary" ];
 
     boot.initrd.extraUtilsCommands = let
       compile = name: source: pkgs.runCommandCC name { inherit source; } ''
diff --git a/nixos/tests/ceph-multi-node.nix b/nixos/tests/ceph-multi-node.nix
index 556546beee76..d08a3efd38e2 100644
--- a/nixos/tests/ceph-multi-node.nix
+++ b/nixos/tests/ceph-multi-node.nix
@@ -51,7 +51,7 @@ let
       libressl.nc
     ];
 
-    boot.kernelModules = [ "xfs" ];
+    boot.kernel.modules = [ "xfs" ];
 
     services.ceph = cephConfig;
   };
diff --git a/nixos/tests/ceph-single-node-bluestore.nix b/nixos/tests/ceph-single-node-bluestore.nix
index acaae4cf300e..b6707c1d9716 100644
--- a/nixos/tests/ceph-single-node-bluestore.nix
+++ b/nixos/tests/ceph-single-node-bluestore.nix
@@ -47,7 +47,7 @@ let
       xfsprogs
     ];
 
-    boot.kernelModules = [ "xfs" ];
+    boot.kernel.modules = [ "xfs" ];
 
     services.ceph = cephConfig;
   };
diff --git a/nixos/tests/ceph-single-node.nix b/nixos/tests/ceph-single-node.nix
index 4a5636fac156..9db04912ce22 100644
--- a/nixos/tests/ceph-single-node.nix
+++ b/nixos/tests/ceph-single-node.nix
@@ -47,7 +47,7 @@ let
       xfsprogs
     ];
 
-    boot.kernelModules = [ "xfs" ];
+    boot.kernel.modules = [ "xfs" ];
 
     services.ceph = cephConfig;
   };
diff --git a/nixos/tests/chrony-ptp.nix b/nixos/tests/chrony-ptp.nix
index b2634a8cfc5c..87ef1cfc6475 100644
--- a/nixos/tests/chrony-ptp.nix
+++ b/nixos/tests/chrony-ptp.nix
@@ -8,7 +8,7 @@ import ./make-test-python.nix ({ lib, ... }:
 
   nodes = {
     qemuGuest = { lib, ... }: {
-      boot.kernelModules = [ "ptp_kvm" ];
+      boot.kernel.modules = [ "ptp_kvm" ];
 
       services.chrony = {
         enable = true;
diff --git a/nixos/tests/cockroachdb.nix b/nixos/tests/cockroachdb.nix
index 5b1e1a7dee1f..8cd9c6628350 100644
--- a/nixos/tests/cockroachdb.nix
+++ b/nixos/tests/cockroachdb.nix
@@ -61,7 +61,7 @@ let
       # device to appear as a reference clock, synchronized to the host clock.
       # Because CockroachDB *requires* a time-synchronization mechanism for
       # the system time in a cluster scenario, this is necessary to work.
-      boot.kernelModules = [ "ptp_kvm" ];
+      boot.kernel.modules = [ "ptp_kvm" ];
 
       # Enable and configure Chrony, using the given virtualized clock passed
       # through by KVM.
diff --git a/nixos/tests/connman.nix b/nixos/tests/connman.nix
index 348b2a895a63..8bfe5ce3c622 100644
--- a/nixos/tests/connman.nix
+++ b/nixos/tests/connman.nix
@@ -39,7 +39,7 @@ import ./make-test-python.nix ({ pkgs, lib, ...}:
     virtualisation.vlans = [ 1 ];
 
     # add a virtual wlan interface
-    boot.kernelModules = [ "mac80211_hwsim" ];
+    boot.kernel.modules = [ "mac80211_hwsim" ];
     boot.extraModprobeConfig = ''
       options mac80211_hwsim radios=1
     '';
diff --git a/nixos/tests/containers-names.nix b/nixos/tests/containers-names.nix
index 721f64990724..8f3fe9bb7f48 100644
--- a/nixos/tests/containers-names.nix
+++ b/nixos/tests/containers-names.nix
@@ -7,7 +7,7 @@ import ./make-test-python.nix ({ pkgs, lib, ... }: {
   nodes.machine = { ... }: {
     # We're using the newest kernel, so that we can test containers with long names.
     # Please see https://github.com/NixOS/nixpkgs/issues/38509 for details.
-    boot.kernelPackages = pkgs.linuxPackages_latest;
+    boot.kernel.packages = pkgs.linuxPackages_latest;
 
     containers = let
       container = subnet: {
diff --git a/nixos/tests/ecryptfs.nix b/nixos/tests/ecryptfs.nix
index 1c67d307a00e..d5904d8f81cb 100644
--- a/nixos/tests/ecryptfs.nix
+++ b/nixos/tests/ecryptfs.nix
@@ -4,7 +4,7 @@ import ./make-test-python.nix ({ ... }:
 
   nodes.machine = { pkgs, ... }: {
     imports = [ ./common/user-account.nix ];
-    boot.kernelModules = [ "ecryptfs" ];
+    boot.kernel.modules = [ "ecryptfs" ];
     security.pam.enableEcryptfs = true;
     environment.systemPackages = with pkgs; [ keyutils ];
   };
diff --git a/nixos/tests/env.nix b/nixos/tests/env.nix
index dec17b6b565a..4fe4a5d30a53 100644
--- a/nixos/tests/env.nix
+++ b/nixos/tests/env.nix
@@ -6,7 +6,7 @@ import ./make-test-python.nix ({ pkgs, ...} : {
 
   nodes.machine = { pkgs, ... }:
     {
-      boot.kernelPackages = pkgs.linuxPackages;
+      boot.kernel.packages = pkgs.linuxPackages;
       environment.etc.plainFile.text = ''
         Hello World
       '';
diff --git a/nixos/tests/firefox.nix b/nixos/tests/firefox.nix
index 3f9cea6662fb..c1ee185f8211 100644
--- a/nixos/tests/firefox.nix
+++ b/nixos/tests/firefox.nix
@@ -24,7 +24,7 @@ in
 
       # Create a virtual sound device, with mixing
       # and all, for recording audio.
-      boot.kernelModules = [ "snd-aloop" ];
+      boot.kernel.modules = [ "snd-aloop" ];
       sound.enable = true;
       sound.extraConfig = ''
         pcm.!default {
diff --git a/nixos/tests/hardened.nix b/nixos/tests/hardened.nix
index f54506224e51..fc0208f7a824 100644
--- a/nixos/tests/hardened.nix
+++ b/nixos/tests/hardened.nix
@@ -28,9 +28,9 @@ import ./make-test-python.nix ({ pkgs, ... } : {
         };
       };
       boot.extraModulePackages =
-        optional (versionOlder config.boot.kernelPackages.kernel.version "5.6")
-          config.boot.kernelPackages.wireguard;
-      boot.kernelModules = [ "wireguard" ];
+        optional (versionOlder config.boot.kernel.packages.kernel.version "5.6")
+          config.boot.kernel.packages.wireguard;
+      boot.kernel.modules = [ "wireguard" ];
     };
 
   testScript =
diff --git a/nixos/tests/initrd-secrets.nix b/nixos/tests/initrd-secrets.nix
index 0f3f83b0904e..5009effa2acc 100644
--- a/nixos/tests/initrd-secrets.nix
+++ b/nixos/tests/initrd-secrets.nix
@@ -24,7 +24,7 @@ let
       '';
       boot.initrd.compressor = compressor;
       # zstd compression is only supported from 5.9 onwards. Remove when 5.10 becomes default.
-      boot.kernelPackages = pkgs.linuxPackages_latest;
+      boot.kernel.packages = pkgs.linuxPackages_latest;
     };
 
     testScript = ''
diff --git a/nixos/tests/installer.nix b/nixos/tests/installer.nix
index 1f575f63bee8..61699888e094 100644
--- a/nixos/tests/installer.nix
+++ b/nixos/tests/installer.nix
@@ -201,7 +201,7 @@ let
 
       # FIXME: Nix 2.4 broke nixos-option, someone has to fix it.
       # with subtest("Test nixos-option"):
-      #     kernel_modules = machine.succeed("nixos-option boot.initrd.kernelModules")
+      #     kernel_modules = machine.succeed("nixos-option boot.initrd.kernel.modules")
       #     assert "virtio_console" in kernel_modules
       #     assert "List of modules" in kernel_modules
       #     assert "qemu-guest.nix" in kernel_modules
diff --git a/nixos/tests/kernel-generic.nix b/nixos/tests/kernel-generic.nix
index 3e74554de339..5127adb0387c 100644
--- a/nixos/tests/kernel-generic.nix
+++ b/nixos/tests/kernel-generic.nix
@@ -14,7 +14,7 @@ let
 
     nodes.machine = { ... }:
       {
-        boot.kernelPackages = linuxPackages;
+        boot.kernel.packages = linuxPackages;
       };
 
     testScript =
diff --git a/nixos/tests/kernel-latest-ath-user-regd.nix b/nixos/tests/kernel-latest-ath-user-regd.nix
index 09e1da9d2aff..6b690058c73d 100644
--- a/nixos/tests/kernel-latest-ath-user-regd.nix
+++ b/nixos/tests/kernel-latest-ath-user-regd.nix
@@ -6,7 +6,7 @@ import ./make-test-python.nix ({ pkgs, ...} : {
 
   nodes.machine = { pkgs, ... }:
     {
-      boot.kernelPackages = pkgs.linuxPackages_latest;
+      boot.kernel.packages = pkgs.linuxPackages_latest;
       networking.wireless.athUserRegulatoryDomain = true;
     };
 
diff --git a/nixos/tests/login.nix b/nixos/tests/login.nix
index 67f5764a0a16..14da091e93d0 100644
--- a/nixos/tests/login.nix
+++ b/nixos/tests/login.nix
@@ -8,7 +8,7 @@ import ./make-test-python.nix ({ pkgs, latestKernel ? false, ... }:
 
   nodes.machine =
     { pkgs, lib, ... }:
-    { boot.kernelPackages = lib.mkIf latestKernel pkgs.linuxPackages_latest;
+    { boot.kernel.packages = lib.mkIf latestKernel pkgs.linuxPackages_latest;
       sound.enable = true; # needed for the factl test, /dev/snd/* exists without them but udev doesn't care then
     };
 
diff --git a/nixos/tests/lvm2/systemd-stage-1.nix b/nixos/tests/lvm2/systemd-stage-1.nix
index b581f2b23507..af71dd27a2a3 100644
--- a/nixos/tests/lvm2/systemd-stage-1.nix
+++ b/nixos/tests/lvm2/systemd-stage-1.nix
@@ -19,7 +19,7 @@
 
   extraConfig = {
     raid = {
-      boot.initrd.kernelModules = [
+      boot.initrd.kernel.modules = [
         "dm-raid"
         "raid0"
       ];
diff --git a/nixos/tests/mpd.nix b/nixos/tests/mpd.nix
index 52d9c7fd33a1..b1795ee473f1 100644
--- a/nixos/tests/mpd.nix
+++ b/nixos/tests/mpd.nix
@@ -36,7 +36,7 @@ import ./make-test-python.nix ({ pkgs, lib, ... }:
     };
 
     mkServer = { mpd, musicService, }:
-      { boot.kernelModules = [ "snd-dummy" ];
+      { boot.kernel.modules = [ "snd-dummy" ];
         sound.enable = true;
         services.mpd = mpd;
         systemd.services.musicService = musicService;
diff --git a/nixos/tests/networking.nix b/nixos/tests/networking.nix
index 05fed0f4b473..3452a4cd27b9 100644
--- a/nixos/tests/networking.nix
+++ b/nixos/tests/networking.nix
@@ -985,7 +985,7 @@ let
     in {
       name = "WlanInterface";
       nodes.machine = { pkgs, ... }: {
-        boot.kernelModules = [ "mac80211_hwsim" ];
+        boot.kernel.modules = [ "mac80211_hwsim" ];
         networking.wlanInterfaces = {
           wlan0 = { device = "wlan0"; };
           wap0 = { device = "wlan0"; mac = testMac; };
diff --git a/nixos/tests/systemd-analyze.nix b/nixos/tests/systemd-analyze.nix
index 31588e2b41aa..8740da203ace 100644
--- a/nixos/tests/systemd-analyze.nix
+++ b/nixos/tests/systemd-analyze.nix
@@ -8,7 +8,7 @@ import ./make-test-python.nix ({ pkgs, latestKernel ? false, ... }:
 
   nodes.machine =
     { pkgs, lib, ... }:
-    { boot.kernelPackages = lib.mkIf latestKernel pkgs.linuxPackages_latest;
+    { boot.kernel.packages = lib.mkIf latestKernel pkgs.linuxPackages_latest;
       sound.enable = true; # needed for the factl test, /dev/snd/* exists without them but udev doesn't care then
     };
 
diff --git a/nixos/tests/systemd-initrd-modprobe.nix b/nixos/tests/systemd-initrd-modprobe.nix
index bf635a10d0e9..710f09c1daec 100644
--- a/nixos/tests/systemd-initrd-modprobe.nix
+++ b/nixos/tests/systemd-initrd-modprobe.nix
@@ -3,7 +3,7 @@ import ./make-test-python.nix ({ lib, pkgs, ... }: {
 
   nodes.machine = { pkgs, ... }: {
     boot.initrd.systemd.enable = true;
-    boot.initrd.kernelModules = [ "loop" ]; # Load module in initrd.
+    boot.initrd.kernel.modules = [ "loop" ]; # Load module in initrd.
     boot.extraModprobeConfig = ''
       options loop max_loop=42
     '';
diff --git a/nixos/tests/systemd-initrd-swraid.nix b/nixos/tests/systemd-initrd-swraid.nix
index 0d5a1c6354d0..a6d3e1fa7350 100644
--- a/nixos/tests/systemd-initrd-swraid.nix
+++ b/nixos/tests/systemd-initrd-swraid.nix
@@ -25,7 +25,7 @@ import ./make-test-python.nix ({ lib, pkgs, ... }: {
           ARRAY /dev/md0 devices=/dev/vdb,/dev/vdc
         '';
       };
-      kernelModules = [ "raid0" ];
+      kernel.modules = [ "raid0" ];
     };
 
     specialisation.boot-swraid.configuration.virtualisation.rootDevice = "/dev/disk/by-label/testraid";
diff --git a/nixos/tests/virtualbox.nix b/nixos/tests/virtualbox.nix
index 1ebd99f5d75d..ab3ec037adc9 100644
--- a/nixos/tests/virtualbox.nix
+++ b/nixos/tests/virtualbox.nix
@@ -57,7 +57,7 @@ let
 
     virtualisation.virtualbox.guest.enable = true;
 
-    boot.initrd.kernelModules = [
+    boot.initrd.kernel.modules = [
       "af_packet" "vboxsf"
       "virtio" "virtio_pci" "virtio_ring" "virtio_net" "vboxguest"
     ];
diff --git a/nixos/tests/wireguard/wg-quick.nix b/nixos/tests/wireguard/wg-quick.nix
index ec2b8d7f2d9d..16a5083ec0e7 100644
--- a/nixos/tests/wireguard/wg-quick.nix
+++ b/nixos/tests/wireguard/wg-quick.nix
@@ -3,7 +3,7 @@ import ../make-test-python.nix ({ pkgs, lib, kernelPackages ? null, nftables ? f
     wg-snakeoil-keys = import ./snakeoil-keys.nix;
     peer = import ./make-peer.nix { inherit lib; };
     commonConfig = {
-      boot.kernelPackages = lib.mkIf (kernelPackages != null) kernelPackages;
+      boot.kernel.packages = lib.mkIf (kernelPackages != null) kernelPackages;
       networking.nftables.enable = nftables;
       # Make sure iptables doesn't work with nftables enabled
       boot.blacklistedKernelModules = lib.mkIf nftables [ "nft_compat" ];
diff --git a/nixos/tests/wpa_supplicant.nix b/nixos/tests/wpa_supplicant.nix
index a05a79e8367d..212f38272e17 100644
--- a/nixos/tests/wpa_supplicant.nix
+++ b/nixos/tests/wpa_supplicant.nix
@@ -9,7 +9,7 @@ import ./make-test-python.nix ({ pkgs, lib, ...}:
     imports = [ ../modules/profiles/minimal.nix ];
 
     # add a virtual wlan interface
-    boot.kernelModules = [ "mac80211_hwsim" ];
+    boot.kernel.modules = [ "mac80211_hwsim" ];
 
     # wireless access point
     services.hostapd = {
diff --git a/nixos/tests/zfs.nix b/nixos/tests/zfs.nix
index 8e52e0065745..71513effb155 100644
--- a/nixos/tests/zfs.nix
+++ b/nixos/tests/zfs.nix
@@ -34,7 +34,7 @@ let
         boot.loader.timeout = 0;
         boot.loader.efi.canTouchEfiVariables = true;
         networking.hostId = "deadbeef";
-        boot.kernelPackages = kernelPackage;
+        boot.kernel.packages = kernelPackage;
         boot.supportedFilesystems = [ "zfs" ];
         boot.zfs.enableUnstable = enableUnstable;
         boot.initrd.systemd.enable = enableSystemdStage1;
