From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: 0.8.4 -> 0.8.5
Date: Mon, 19 Oct 2020 18:17:52 +0000
Message-ID: <99965.r512038020@nixpkgs.nixlore.dev>
In-Reply-To: <99965@nixpkgs.nixlore.dev>
References: <99965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99965#pullrequestreview-512038020
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failures are broken on target branch
```
builder for '/nix/store/g0pwdpndk41kqmqjwnq1i9df1skib0yb-ceph-15.2.5.drv' failed with exit code 2; last 10 log lines:
  [ 86%] Building C object lib/CMakeFiles/libzstd_static.dir/build/ceph-15.2.5/src/zstd/lib/deprecated/zbuff_decompress.c.o
  [ 89%] Building C object lib/CMakeFiles/libzstd_static.dir/build/ceph-15.2.5/src/zstd/lib/decompress/huf_decompress.c.o
  [ 93%] Building C object lib/CMakeFiles/libzstd_static.dir/build/ceph-15.2.5/src/zstd/lib/compress/zstd_ldm.c.o
  [ 96%] Building C object lib/CMakeFiles/libzstd_static.dir/build/ceph-15.2.5/src/zstd/lib/compress/zstd_lazy.c.o
  [100%] Linking C static library libzstd.a
  [100%] Built target libzstd_static
  [  8%] Performing install step for 'zstd_ext'
  [  8%] Completed 'zstd_ext'
  [  8%] Built target zstd_ext
  make: *** [Makefile:160: all] Error 2
cannot build derivation '/nix/store/qqh7g7yhsp5psm37akxbzkxmb6ck4g5a-ceph-client-15.2.5.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/0x435nwkvjngpz8z2x9vs2yphkw7iwy9-samba-4.12.6.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/q5vi6p1i83md834zrrfidgvq8sw1iv9q-env.drv': 3 dependencies couldn't be built
[28 built (1 failed)]
error: build of '/nix/store/q5vi6p1i83md834zrrfidgvq8sw1iv9q-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/99965
7 packages marked as broken and skipped:
bareos linuxPackages_5_7.zfs linuxPackages_5_7.zfsStable linuxPackages_hardkernel_4_14.zfs linuxPackages_hardkernel_4_14.zfsStable linuxPackages_hardkernel_latest.zfs linuxPackages_hardkernel_latest.zfsStable

1 package blacklisted:
tests.nixos-functions.nixosTest-test

4 packages failed to build:
ceph ceph-client libceph sambaFull

66 packages built:
collectd collectd-data docker-machine-kvm docker-machine-kvm2 easysnap gnome3.gnome-boxes grub2 grub2_efi grub2_pvgrub_image grub2_xen haskellPackages.libvirt-hs haskellPackages.libzfs libguestfs libguestfs-with-appliance libvirt libvirt-glib libvirt_5_9_0 libvmi linuxPackages-libre.zfs linuxPackages.zfs linuxPackages_4_14.zfs linuxPackages_4_19.zfs linuxPackages_4_4.zfs linuxPackages_4_9.zfs linuxPackages_5_8.zfs linuxPackages_hardened.zfs linuxPackages_latest-libre.zfs linuxPackages_latest.zfs linuxPackages_latest_hardened.zfs linuxPackages_latest_xen_dom0.zfs linuxPackages_latest_xen_dom0_hardened.zfs linuxPackages_testing_bcachefs.zfs linuxPackages_xen_dom0.zfs linuxPackages_xen_dom0_hardened.zfs linuxPackages_zen.zfs minikube minishift nixops nixopsUnstable nixops_1_6_1 os-prober perl530Packages.SysVirt perl532Packages.SysVirt python27Packages.guestfs python27Packages.libvirt python37Packages.guestfs python37Packages.libvirt python38Packages.guestfs python38Packages.libvirt rubyPackages.ruby-libvirt rubyPackages_2_5.ruby-libvirt rubyPackages_2_7.ruby-libvirt sanoid terraform-full terraform-providers.libvirt terraform_0_11-full terragrunt vagrant virt-manager virt-manager-qt virt-top virt-viewer virtlyst zfs zfsUnstable zfstools
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
