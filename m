From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] smartmontools: 7.1 -> 7.2 and devicedb updated to latest
Date: Sun, 17 Jan 2021 12:09:59 +0000
Message-ID: <109566.c761801865@nixpkgs.nixlore.dev>
In-Reply-To: <109566@nixpkgs.nixlore.dev>
References: <109566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109566#issuecomment-761801865
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review which does not build all packages (e.g. lumo, tensorflow or pytorch)
If you find some bugs or got suggestions for further things to search or run please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 109566` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

6 packages marked as broken and skipped:

- linuxPackages_hardkernel_4_14.zfs
- linuxPackages_hardkernel_4_14.zfsStable
- linuxPackages_hardkernel_4_14.zfsUnstable
- linuxPackages_hardkernel_latest.zfs
- linuxPackages_hardkernel_latest.zfsStable
- linuxPackages_hardkernel_latest.zfsUnstable

1 package blacklisted:

- tests.nixos-functions.nixosTest-test

  4 packages failed to build and are new build failures:

- libvmi: log was empty
- linuxPackages-libre.zfs: log was empty
- (linuxPackages-libre.zfsStable: log was empty
- ,linuxPackages-libre.zfsUnstable): log was empty

64 packages built:

- collectd
- collectd-data
- docker-machine-kvm
- docker-machine-kvm2
- easysnap
- gnome3.gnome-boxes
- grub2 (grub2_full)
- grub2_efi
- grub2_pvgrub_image
- grub2_xen
- gsmartcontrol
- haskellPackages.libvirt-hs
- haskellPackages.libzfs
- libguestfs
- libvirt
- libvirt-glib
- libvirt_5_9_0
- linuxPackages.zfs (linuxPackages.zfsStable ,linuxPackages.zfsUnstable ,linuxPackages_5_4.zfs ,linuxPackages_5_4.zfsStable ,linuxPackages_5_4.zfsUnstable)
- linuxPackages_4_14.zfs (linuxPackages_4_14.zfsStable ,linuxPackages_4_14.zfsUnstable)
- linuxPackages_4_19.zfs (linuxPackages_4_19.zfsStable ,linuxPackages_4_19.zfsUnstable)
- linuxPackages_4_4.zfs (linuxPackages_4_4.zfsStable ,linuxPackages_4_4.zfsUnstable)
- linuxPackages_4_9.zfs (linuxPackages_4_9.zfsStable ,linuxPackages_4_9.zfsUnstable)
- linuxPackages_5_10.zfs (linuxPackages_5_10.zfsStable ,linuxPackages_5_10.zfsUnstable ,linuxPackages_latest.zfs ,linuxPackages_latest.zfsStable ,linuxPackages_latest.zfsUnstable)
- linuxPackages_5_9.zfs (linuxPackages_5_9.zfsStable ,linuxPackages_5_9.zfsUnstable)
- linuxPackages_hardened.zfs (linuxPackages_hardened.zfsStable ,linuxPackages_hardened.zfsUnstable)
- linuxPackages_latest-libre.zfs (linuxPackages_latest-libre.zfsStable ,linuxPackages_latest-libre.zfsUnstable)
- linuxPackages_latest_hardened.zfs (linuxPackages_latest_hardened.zfsStable ,linuxPackages_latest_hardened.zfsUnstable)
- linuxPackages_latest_xen_dom0.zfs (linuxPackages_latest_xen_dom0.zfsStable ,linuxPackages_latest_xen_dom0.zfsUnstable)
- linuxPackages_latest_xen_dom0_hardened.zfs (linuxPackages_latest_xen_dom0_hardened.zfsStable ,linuxPackages_latest_xen_dom0_hardened.zfsUnstable)
- linuxPackages_lqx.zfs (linuxPackages_lqx.zfsStable ,linuxPackages_lqx.zfsUnstable)
- linuxPackages_testing_bcachefs.zfs (linuxPackages_testing_bcachefs.zfsStable ,linuxPackages_testing_bcachefs.zfsUnstable)
- linuxPackages_xen_dom0.zfs (linuxPackages_xen_dom0.zfsStable ,linuxPackages_xen_dom0.zfsUnstable)
- linuxPackages_xen_dom0_hardened.zfs (linuxPackages_xen_dom0_hardened.zfsStable ,linuxPackages_xen_dom0_hardened.zfsUnstable)
- linuxPackages_zen.zfs (linuxPackages_zen.zfsStable ,linuxPackages_zen.zfsUnstable)
- minikube
- minishift
- nixops
- nixopsUnstable
- nixops_1_6_1
- os-prober
- perl530Packages.SysVirt
- perl532Packages.SysVirt
- python37Packages.guestfs
- python37Packages.libvirt
- python38Packages.guestfs
- python38Packages.libvirt
- python39Packages.guestfs
- python39Packages.libvirt
- rubyPackages.ruby-libvirt (rubyPackages_2_6.ruby-libvirt)
- rubyPackages_2_5.ruby-libvirt
- rubyPackages_2_7.ruby-libvirt
- sanoid
- smartmontools
- terraform-full
- terraform-providers.libvirt
- tlp
- vagrant
- virt-manager
- virt-manager-qt
- virt-top
- virt-viewer
- virtlyst
- zfs (zfsStable ,zfsUnstable)
- zfstools

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

libvirt:

A substituteInPlace with an unused --replace got detected:
```
substituteStream(): WARNING: pattern 'ON_BOOT=start' doesn't match anything in file '/nix/store/pw61hmq46092jibra4bs4q0w36ik9b70-libvirt-6.8.0/libexec/libvirt-guests.sh'
substituteStream(): WARNING: pattern 'ON_SHUTDOWN=suspend' doesn't match anything in file '/nix/store/pw61hmq46092jibra4bs4q0w36ik9b70-libvirt-6.8.0/libexec/libvirt-guests.sh'
```
Please check the offending substituteInPlace for typos or changes in source.

os-prober:

A substituteInPlace with an unused --replace got detected:
```
substituteStream(): WARNING: pattern '/usr/lib/linux-boot-probes/' doesn't match anything in file '/nix/store/82jaanwmfnzk7ysinw06v7sacnzh0b2b-os-prober-1.77/bin/os-prober'
substituteStream(): WARNING: pattern '/usr/lib/os-prober/' doesn't match anything in file '/nix/store/82jaanwmfnzk7ysinw06v7sacnzh0b2b-os-prober-1.77/bin/os-prober'
substituteStream(): WARNING: pattern '/usr/lib/os-probes/' doesn't match anything in file '/nix/store/82jaanwmfnzk7ysinw06v7sacnzh0b2b-os-prober-1.77/bin/linux-boot-prober'
substituteStream(): WARNING: pattern '/usr/lib/os-prober/' doesn't match anything in file '/nix/store/82jaanwmfnzk7ysinw06v7sacnzh0b2b-os-prober-1.77/bin/linux-boot-prober'
substituteStream(): WARNING: pattern '/usr/share/os-prober/' doesn't match anything in file '/nix/store/82jaanwmfnzk7ysinw06v7sacnzh0b2b-os-prober-1.77/share/common.sh'
substituteStream(): WARNING: pattern '/usr/lib/os-probes/' doesn't match anything in file '/nix/store/82jaanwmfnzk7ysinw06v7sacnzh0b2b-os-prober-1.77/share/common.sh'
substituteStream(): WARNING: pattern '/usr/lib/linux-boot-probes/' doesn't match anything in file '/nix/store/82jaanwmfnzk7ysinw06v7sacnzh0b2b-os-prober-1.77/share/common.sh'
substituteStream(): WARNING: pattern '/usr/lib/os-probes/' doesn't match anything in file '/nix/store/82jaanwmfnzk7ysinw06v7sacnzh0b2b-os-prober-1.77/lib/os-probes/mounted/30utility'
substituteStream(): WARNING: pattern '/usr/lib/linux-boot-probes/' doesn't match anything in file '/nix/store/82jaanwmfnzk7ysinw06v7sacnzh0b2b-os-prober-1.77/lib/os-probes/mounted/30utility'
substituteStream(): WARNING: pattern '/usr/lib/os-prober/' doesn't match anything in file '/nix/store/82jaanwmfnzk7ysinw06v7sacnzh0b2b-os-prober-1.77/lib/os-probes/mounted/30utility'
substituteStream(): WARNING: pattern '/usr/lib/linux-boot-probes/' doesn't match anything in file '/nix/store/82jaanwmfnzk7ysinw06v7sacnzh0b2b-os-prober-1.77/lib/os-probes/mounted/05efi'
substituteStream(): WARNING: pattern '/usr/lib/os-prober/' doesn't match anything in file '/nix/store/82jaanwmfnzk7ysinw06v7sacnzh0b2b-os-prober-1.77/lib/os-probes/mounted/05efi'
substituteStream(): WARNING: pattern '/usr/lib/os-probes/' doesn't match anything in file '/nix/store/82jaanwmfnzk7ysinw06v7sacnzh0b2b-os-prober-1.77/lib/os-probes/mounted/80minix'
substituteStream(): WARNING: pattern '/usr/lib/linux-boot-probes/' doesn't match anything in file '/nix/store/82jaanwmfnzk7ysinw06v7sacnzh0b2b-os-prober-1.77/lib/os-probes/mounted/80minix'
substituteStream(): WARNING: pattern '/usr/lib/os-prober/' doesn't match anything in file '/nix/store/82jaanwmfnzk7ysinw06v7sacnzh0b2b-os-prober-1.77/lib/os-probes/mounted/80minix'
substituteStream(): WARNING: pattern '/usr/lib/os-probes/' doesn't match anything in file '/nix/store/82jaanwmfnzk7ysinw06v7sacnzh0b2b-os-prober-1.77/lib/os-probes/mounted/90linux-distro'
substituteStream(): WARNING: pattern '/usr/lib/linux-boot-probes/' doesn't match anything in file '/nix/store/82jaanwmfnzk7ysinw06v7sacnzh0b2b-os-prober-1.77/lib/os-probes/mounted/90linux-distro'
substituteStream(): WARNING: pattern '/usr/lib/os-prober/' doesn't match anything in file '/nix/store/82jaanwmfnzk7ysinw06v7sacnzh0b2b-os-prober-1.77/lib/os-probes/mounted/90linux-distro'
substituteStream(): WARNING: pattern '/usr/lib/os-probes/' doesn't match anything in file '/nix/store/82jaanwmfnzk7ysinw06v7sacnzh0b2b-os-prober-1.77/lib/os-probes/mounted/20macosx'
substituteStream(): WARNING: pattern '/usr/lib/linux-boot-probes/' doesn't match anything in file '/nix/store/82jaanwmfnzk7ysinw06v7sacnzh0b2b-os-prober-1.77/lib/os-probes/mounted/20macosx'
substituteStream(): WARNING: pattern '/usr/lib/os-prober/' doesn't match anything in file '/nix/store/82jaanwmfnzk7ysinw06v7sacnzh0b2b-os-prober-1.77/lib/os-probes/mounted/20macosx'
substituteStream(): WARNING: pattern '/usr/lib/os-probes/' doesn't match anything in file '/nix/store/82jaanwmfnzk7ysinw06v7sacnzh0b2b-os-prober-1.77/lib/os-probes/mounted/70hurd'
substituteStream(): WARNING: pattern '/usr/lib/linux-boot-probes/' doesn't match anything in file '/nix/store/82jaanwmfnzk7ysinw06v7sacnzh0b2b-os-prober-1.77/lib/os-probes/mounted/70hurd'
substituteStream(): WARNING: pattern '/usr/lib/os-prober/' doesn't match anything in file '/nix/store/82jaanwmfnzk7ysinw06v7sacnzh0b2b-os-prober-1.77/lib/os-probes/mounted/70hurd'
substituteStream(): WARNING: pattern '/usr/lib/os-probes/' doesn't match anything in file '/nix/store/82jaanwmfnzk7ysinw06v7sacnzh0b2b-os-prober-1.77/lib/os-probes/mounted/90solaris'
substituteStream(): WARNING: pattern '/usr/lib/linux-boot-probes/' doesn't match anything in file '/nix/store/82jaanwmfnzk7ysinw06v7sacnzh0b2b-os-prober-1.77/lib/os-probes/mounted/90solaris'
substituteStream(): WARNING: pattern '/usr/lib/os-prober/' doesn't match anything in file '/nix/store/82jaanwmfnzk7ysinw06v7sacnzh0b2b-os-prober-1.77/lib/os-probes/mounted/90solaris'
substituteStream(): WARNING: pattern '/usr/lib/os-probes/' doesn't match anything in file '/nix/store/82jaanwmfnzk7ysinw06v7sacnzh0b2b-os-prober-1.77/lib/os-probes/mounted/83haiku'
substituteStream(): WARNING: pattern '/usr/lib/linux-boot-probes/' doesn't match anything in file '/nix/store/82jaanwmfnzk7ysinw06v7sacnzh0b2b-os-prober-1.77/lib/os-probes/mounted/83haiku'
substituteStream(): WARNING: pattern '/usr/lib/os-prober/' doesn't match anything in file '/nix/store/82jaanwmfnzk7ysinw06v7sacnzh0b2b-os-prober-1.77/lib/os-probes/mounted/83haiku'
substituteStream(): WARNING: pattern '/usr/lib/os-probes/' doesn't match anything in file '/nix/store/82jaanwmfnzk7ysinw06v7sacnzh0b2b-os-prober-1.77/lib/os-probes/mounted/10qnx'
substituteStream(): WARNING: pattern '/usr/lib/linux-boot-probes/' doesn't match anything in file '/nix/store/82jaanwmfnzk7ysinw06v7sacnzh0b2b-os-prober-1.77/lib/os-probes/mounted/10qnx'
substituteStream(): WARNING: pattern '/usr/lib/os-prober/' doesn't match anything in file '/nix/store/82jaanwmfnzk7ysinw06v7sacnzh0b2b-os-prober-1.77/lib/os-probes/mounted/10qnx'
substituteStream(): WARNING: pattern '/usr/lib/os-probes/' doesn't match anything in file '/nix/store/82jaanwmfnzk7ysinw06v7sacnzh0b2b-os-prober-1.77/lib/os-probes/mounted/20microsoft'
substituteStream(): WARNING: pattern '/usr/lib/linux-boot-probes/' doesn't match anything in file '/nix/store/82jaanwmfnzk7ysinw06v7sacnzh0b2b-os-prober-1.77/lib/os-probes/mounted/20microsoft'
substituteStream(): WARNING: pattern '/usr/lib/os-prober/' doesn't match anything in file '/nix/store/82jaanwmfnzk7ysinw06v7sacnzh0b2b-os-prober-1.77/lib/os-probes/mounted/20microsoft'
substituteStream(): WARNING: pattern '/usr/lib/os-probes/' doesn't match anything in file '/nix/store/82jaanwmfnzk7ysinw06v7sacnzh0b2b-os-prober-1.77/lib/os-probes/mounted/10freedos'
substituteStream(): WARNING: pattern '/usr/lib/linux-boot-probes/' doesn't match anything in file '/nix/store/82jaanwmfnzk7ysinw06v7sacnzh0b2b-os-prober-1.77/lib/os-probes/mounted/10freedos'
substituteStream(): WARNING: pattern '/usr/lib/os-prober/' doesn't match anything in file '/nix/store/82jaanwmfnzk7ysinw06v7sacnzh0b2b-os-prober-1.77/lib/os-probes/mounted/10freedos'
substituteStream(): WARNING: pattern '/usr/lib/os-probes/' doesn't match anything in file '/nix/store/82jaanwmfnzk7ysinw06v7sacnzh0b2b-os-prober-1.77/lib/os-probes/mounted/40lsb'
substituteStream(): WARNING: pattern '/usr/lib/linux-boot-probes/' doesn't match anything in file '/nix/store/82jaanwmfnzk7ysinw06v7sacnzh0b2b-os-prober-1.77/lib/os-probes/mounted/40lsb'
substituteStream(): WARNING: pattern '/usr/lib/os-prober/' doesn't match anything in file '/nix/store/82jaanwmfnzk7ysinw06v7sacnzh0b2b-os-prober-1.77/lib/os-probes/mounted/40lsb'
substituteStream(): WARNING: pattern '/usr/lib/os-probes/' doesn't match anything in file '/nix/store/82jaanwmfnzk7ysinw06v7sacnzh0b2b-os-prober-1.77/lib/os-probes/mounted/efi/10elilo'
substituteStream(): WARNING: pattern '/usr/lib/linux-boot-probes/' doesn't match anything in file '/nix/store/82jaanwmfnzk7ysinw06v7sacnzh0b2b-os-prober-1.77/lib/os-probes/mounted/efi/10elilo'
substituteStream(): WARNING: pattern '/usr/lib/os-prober/' doesn't match anything in file '/nix/store/82jaanwmfnzk7ysinw06v7sacnzh0b2b-os-prober-1.77/lib/os-probes/mounted/efi/10elilo'
substituteStream(): WARNING: pattern '/usr/lib/os-probes/' doesn't match anything in file '/nix/store/82jaanwmfnzk7ysinw06v7sacnzh0b2b-os-prober-1.77/lib/os-probes/mounted/efi/20microsoft'
substituteStream(): WARNING: pattern '/usr/lib/linux-boot-probes/' doesn't match anything in file '/nix/store/82jaanwmfnzk7ysinw06v7sacnzh0b2b-os-prober-1.77/lib/os-probes/mounted/efi/20microsoft'
substituteStream(): WARNING: pattern '/usr/lib/os-prober/' doesn't match anything in file '/nix/store/82jaanwmfnzk7ysinw06v7sacnzh0b2b-os-prober-1.77/lib/os-probes/mounted/efi/20microsoft'
substituteStream(): WARNING: pattern '/usr/lib/linux-boot-probes/' doesn't match anything in file '/nix/store/82jaanwmfnzk7ysinw06v7sacnzh0b2b-os-prober-1.77/lib/os-probes/50mounted-tests'
substituteStream(): WARNING: pattern '/usr/lib/os-prober/' doesn't match anything in file '/nix/store/82jaanwmfnzk7ysinw06v7sacnzh0b2b-os-prober-1.77/lib/os-probes/50mounted-tests'
substituteStream(): WARNING: pattern '/usr/share/os-prober/' doesn't match anything in file '/nix/store/82jaanwmfnzk7ysinw06v7sacnzh0b2b-os-prober-1.77/lib/os-probes/init/10filesystems'
substituteStream(): WARNING: pattern '/usr/lib/os-probes/' doesn't match anything in file '/nix/store/82jaanwmfnzk7ysinw06v7sacnzh0b2b-os-prober-1.77/lib/os-probes/init/10filesystems'
substituteStream(): WARNING: pattern '/usr/lib/linux-boot-probes/' doesn't match anything in file '/nix/store/82jaanwmfnzk7ysinw06v7sacnzh0b2b-os-prober-1.77/lib/os-probes/init/10filesystems'
substituteStream(): WARNING: pattern '/usr/lib/os-prober/' doesn't match anything in file '/nix/store/82jaanwmfnzk7ysinw06v7sacnzh0b2b-os-prober-1.77/lib/os-probes/init/10filesystems'
substituteStream(): WARNING: pattern '/usr/lib/os-probes/' doesn't match anything in file '/nix/store/82jaanwmfnzk7ysinw06v7sacnzh0b2b-os-prober-1.77/lib/linux-boot-probes/mounted/50lilo'
substituteStream(): WARNING: pattern '/usr/lib/linux-boot-probes/' doesn't match anything in file '/nix/store/82jaanwmfnzk7ysinw06v7sacnzh0b2b-os-prober-1.77/lib/linux-boot-probes/mounted/50lilo'
substituteStream(): WARNING: pattern '/usr/lib/os-prober/' doesn't match anything in file '/nix/store/82jaanwmfnzk7ysinw06v7sacnzh0b2b-os-prober-1.77/lib/linux-boot-probes/mounted/50lilo'
substituteStream(): WARNING: pattern '/usr/lib/os-probes/' doesn't match anything in file '/nix/store/82jaanwmfnzk7ysinw06v7sacnzh0b2b-os-prober-1.77/lib/linux-boot-probes/mounted/40grub'
substituteStream(): WARNING: pattern '/usr/lib/linux-boot-probes/' doesn't match anything in file '/nix/store/82jaanwmfnzk7ysinw06v7sacnzh0b2b-os-prober-1.77/lib/linux-boot-probes/mounted/40grub'
substituteStream(): WARNING: pattern '/usr/lib/os-prober/' doesn't match anything in file '/nix/store/82jaanwmfnzk7ysinw06v7sacnzh0b2b-os-prober-1.77/lib/linux-boot-probes/mounted/40grub'
substituteStream(): WARNING: pattern '/usr/lib/os-probes/' doesn't match anything in file '/nix/store/82jaanwmfnzk7ysinw06v7sacnzh0b2b-os-prober-1.77/lib/linux-boot-probes/mounted/40grub2'
substituteStream(): WARNING: pattern '/usr/lib/linux-boot-probes/' doesn't match anything in file '/nix/store/82jaanwmfnzk7ysinw06v7sacnzh0b2b-os-prober-1.77/lib/linux-boot-probes/mounted/40grub2'
substituteStream(): WARNING: pattern '/usr/lib/os-prober/' doesn't match anything in file '/nix/store/82jaanwmfnzk7ysinw06v7sacnzh0b2b-os-prober-1.77/lib/linux-boot-probes/mounted/40grub2'
substituteStream(): WARNING: pattern '/usr/lib/os-probes/' doesn't match anything in file '/nix/store/82jaanwmfnzk7ysinw06v7sacnzh0b2b-os-prober-1.77/lib/linux-boot-probes/mounted/90fallback'
substituteStream(): WARNING: pattern '/usr/lib/linux-boot-probes/' doesn't match anything in file '/nix/store/82jaanwmfnzk7ysinw06v7sacnzh0b2b-os-prober-1.77/lib/linux-boot-probes/mounted/90fallback'
substituteStream(): WARNING: pattern '/usr/lib/os-prober/' doesn't match anything in file '/nix/store/82jaanwmfnzk7ysinw06v7sacnzh0b2b-os-prober-1.77/lib/linux-boot-probes/mounted/90fallback'
substituteStream(): WARNING: pattern '/usr/lib/os-probes/' doesn't match anything in file '/nix/store/82jaanwmfnzk7ysinw06v7sacnzh0b2b-os-prober-1.77/lib/linux-boot-probes/50mounted-tests'
substituteStream(): WARNING: pattern '/usr/lib/os-prober/' doesn't match anything in file '/nix/store/82jaanwmfnzk7ysinw06v7sacnzh0b2b-os-prober-1.77/lib/linux-boot-probes/50mounted-tests'
```
Please check the offending substituteInPlace for typos or changes in source.

zfs:

A substituteInPlace with an unused --replace got detected:
```
substituteStream(): WARNING: pattern 'zfs-import-cache.service' doesn't match anything in file '/nix/store/apwydbgrahjgxq378xrqmi7lx36s0pkm-zfs-user-2.0.1/etc/systemd/system/zfs-import.target'
substituteStream(): WARNING: pattern 'zfs-import-cache.service' doesn't match anything in file '/nix/store/apwydbgrahjgxq378xrqmi7lx36s0pkm-zfs-user-2.0.1/etc/systemd/system/zfs-mount.service'
substituteStream(): WARNING: pattern 'zfs-import-cache.service' doesn't match anything in file '/nix/store/apwydbgrahjgxq378xrqmi7lx36s0pkm-zfs-user-2.0.1/etc/systemd/system/zfs-share.service'
substituteStream(): WARNING: pattern 'zfs-import-cache.service' doesn't match anything in file '/nix/store/apwydbgrahjgxq378xrqmi7lx36s0pkm-zfs-user-2.0.1/etc/systemd/system/zfs-volume-wait.service'
substituteStream(): WARNING: pattern 'zfs-import-cache.service' doesn't match anything in file '/nix/store/apwydbgrahjgxq378xrqmi7lx36s0pkm-zfs-user-2.0.1/etc/systemd/system/zfs-volumes.target'
substituteStream(): WARNING: pattern 'zfs-import-cache.service' doesn't match anything in file '/nix/store/apwydbgrahjgxq378xrqmi7lx36s0pkm-zfs-user-2.0.1/etc/systemd/system/zfs-zed.service'
substituteStream(): WARNING: pattern 'zfs-import-cache.service' doesn't match anything in file '/nix/store/apwydbgrahjgxq378xrqmi7lx36s0pkm-zfs-user-2.0.1/etc/systemd/system/zfs.target'
```
Please check the offending substituteInPlace for typos or changes in source.
