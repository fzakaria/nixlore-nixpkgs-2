From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: 5.1.0 -> 5.2.0
Date: Thu, 17 Dec 2020 17:16:17 +0000
Message-ID: <106988.c747577678@nixpkgs.nixlore.dev>
In-Reply-To: <106988@nixpkgs.nixlore.dev>
References: <106988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106988#issuecomment-747577678
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can confirm the libpixman issue. This is causing build errors for some downstream packages from ``qemu`` when reviewing. This might be another patchelf-related issue, see https://github.com/NixOS/nixpkgs/pull/106830. Current list using ``nix-review``:

```
2 packages marked as broken and skipped:
linuxPackages_hardkernel_4_14.virtualbox linuxPackages_hardkernel_latest.virtualbox

2 packages blacklisted:
tests.nixos-functions.nixos-test tests.nixos-functions.nixosTest-test

9 packages failed to build:
libguestfs linuxPackages_5_10.virtualbox linuxPackages_latest-libre.virtualbox linuxPackages_latest_xen_dom0.virtualbox multibootusb python37Packages.guestfs python38Packages.guestfs python39Packages.guestfs vagrant

34 packages built:
alpine-make-vm-image aqemu cloud-init cloud-utils cot linuxPackages-libre.virtualbox linuxPackages.virtualbox linuxPackages_4_14.virtualbox linuxPackages_4_19.virtualbox linuxPackages_4_4.virtualbox linuxPackages_4_9.virtualbox linuxPackages_5_9.virtualbox linuxPackages_hardened.virtualbox linuxPackages_latest_hardened.virtualbox linuxPackages_latest_xen_dom0_hardened.virtualbox linuxPackages_testing_bcachefs.virtualbox linuxPackages_xen_dom0.virtualbox linuxPackages_xen_dom0_hardened.virtualbox linuxPackages_zen.virtualbox open-watcom-bin out-of-tree python37Packages.cot python39Packages.cot qemu qemu-utils qemu_kvm qemu_test qemu_xen qemu_xen-light qtemu virtualbox virtualboxHardened virtualboxHeadless virtualboxWithExtpack
```

EDIT: actually, it's probably not related. Think I need to add ``autoPatchelfHook`` to ``nativeBuildInputs``.
