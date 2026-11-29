From: "illustris" <rharikrishnan95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/proxmox: add a hybrid cloud image
Date: Sun, 29 Nov 2026 06:24:00 +0000
Message-ID: <594909.patch.3db959e44149@nixpkgs.nixlore.dev>
In-Reply-To: <594909@nixpkgs.nixlore.dev>
References: <594909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594909/commits/3db959e441498623291d0b04beab540dee160e46
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes: https://github.com/NixOS/nixpkgs/issues/593170

> It builds only with BIOS boot support, so cannot be booted by
> hypervisors that only support EFI boot.

Assisted-by: OMP (gpt-6.2-sol)
---
 nixos/doc/manual/release-notes/rl-2705.section.md |  3 +++
 .../virtualisation/proxmox-image-hybrid.nix       |  9 +++++++++
 nixos/modules/virtualisation/proxmox-image.nix    |  2 ++
 nixos/release.nix                                 | 15 +++++++++++++++
 4 files changed, 29 insertions(+)
 create mode 100644 nixos/modules/virtualisation/proxmox-image-hybrid.nix

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index f32619527df7..6ad1ee1d325c 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -55,3 +55,6 @@
 - GARM can be configured declaratively with [services.garm.provision](#opt-services.garm.provision.enable), which applies its admin user, credentials, repositories, pools and scale sets with [garm-reconcile](https://github.com/katexochen/garm-reconcile).
 
 - The new option {option}`boot.loader.limine.installDeviceTree` passes the devicetree blob set by {option}`hardware.deviceTree.name` to Linux, like {option}`boot.loader.systemd-boot.installDeviceTree`.
+
+- Hydra now builds `proxmoxCloudImageHybrid` for `x86_64-linux`, a GPT disk image with cloud-init that boots with both legacy BIOS and UEFI. The existing `proxmoxCloudImage` remains BIOS-only.
+  When configuring a VM created from the hybrid image, import `nixos/modules/virtualisation/proxmox-image-hybrid.nix` from Nixpkgs instead of `proxmox-image.nix`. The hybrid module keeps the guest's bootloader and `/boot` mount settings aligned with the image without a separate `proxmox.partitionTableType` setting.
diff --git a/nixos/modules/virtualisation/proxmox-image-hybrid.nix b/nixos/modules/virtualisation/proxmox-image-hybrid.nix
new file mode 100644
index 000000000000..7431f2a152a9
--- /dev/null
+++ b/nixos/modules/virtualisation/proxmox-image-hybrid.nix
@@ -0,0 +1,9 @@
+{ config, lib, ... }:
+{
+  imports = [ ./proxmox-image.nix ];
+
+  proxmox.partitionTableType = "hybrid";
+  proxmox.filenameSuffix = lib.mkDefault "${config.proxmox.qemuConf.name}-hybrid";
+
+  meta.maintainers = [ lib.maintainers.illustris ];
+}
diff --git a/nixos/modules/virtualisation/proxmox-image.nix b/nixos/modules/virtualisation/proxmox-image.nix
index 22113785c297..586f683d611e 100644
--- a/nixos/modules/virtualisation/proxmox-image.nix
+++ b/nixos/modules/virtualisation/proxmox-image.nix
@@ -382,4 +382,6 @@ with lib;
       proxmox.qemuExtraConf.${cfg.cloudInit.device} =
         "${cfg.cloudInit.defaultStorage}:vm-9999-cloudinit,media=cdrom";
     };
+
+  meta.maintainers = [ lib.maintainers.illustris ];
 }
diff --git a/nixos/release.nix b/nixos/release.nix
index 58cf13a85da9..9b982e3ae26d 100644
--- a/nixos/release.nix
+++ b/nixos/release.nix
@@ -319,6 +319,21 @@ rec {
     )
   );
 
+  # Separate cloud-init image that boots with either legacy BIOS or UEFI.
+  proxmoxCloudImageHybrid = forMatchingSystems [ "x86_64-linux" ] (
+    system:
+    with import ./.. { inherit system; };
+
+    hydraJob (
+      (import ./lib/eval-config.nix {
+        inherit system;
+        modules = [
+          ./modules/virtualisation/proxmox-image-hybrid.nix
+        ];
+      }).config.system.build.cloudImage
+    )
+  );
+
   # LXC tarball for proxmox
   proxmoxLXC = forMatchingSystems [ "x86_64-linux" ] (
     system:
