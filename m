From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linuxPackages.system76, system76-acpi, system76-io: init at 1.0.x
Date: Fri, 04 Sep 2020 13:04:42 +0000
Message-ID: <96514.c687131551@nixpkgs.nixlore.dev>
In-Reply-To: <96514@nixpkgs.nixlore.dev>
References: <96514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96514#issuecomment-687131551
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to `nix-review` some older kernels don't built with this kernel module:

```
6 packages marked as broken and skipped:
linuxPackages_hardkernel_4_14.system76 linuxPackages_hardkernel_4_14.system76-acpi linuxPackages_hardkernel_4_14.system76-io linuxPackages_hardkernel_latest.system76 linuxPa
ckages_hardkernel_latest.system76-acpi linuxPackages_hardkernel_latest.system76-io

4 packages failed to build:
linuxPackages_4_4.system76 linuxPackages_4_4.system76-acpi linuxPackages_4_9.system76 linuxPackages_4_9.system76-acpi

47 packages built:
linuxPackages-libre.system76 linuxPackages-libre.system76-acpi linuxPackages-libre.system76-io linuxPackages.system76 linuxPackages.system76-acpi linuxPackages.system76-io l
inuxPackages_4_14.system76 linuxPackages_4_14.system76-acpi linuxPackages_4_14.system76-io linuxPackages_4_19.system76 linuxPackages_4_19.system76-acpi linuxPackages_4_19.sy
stem76-io linuxPackages_4_4.system76-io linuxPackages_4_9.system76-io linuxPackages_5_7.system76 linuxPackages_5_7.system76-acpi linuxPackages_5_7.system76-io linuxPackages_
5_8.system76 linuxPackages_5_8.system76-acpi linuxPackages_5_8.system76-io linuxPackages_hardened.system76 linuxPackages_hardened.system76-acpi linuxPackages_hardened.system
76-io linuxPackages_latest-libre.system76 linuxPackages_latest-libre.system76-acpi linuxPackages_latest-libre.system76-io linuxPackages_latest_hardened.system76 linuxPackage
s_latest_hardened.system76-acpi linuxPackages_latest_hardened.system76-io linuxPackages_latest_xen_dom0.system76 linuxPackages_latest_xen_dom0.system76-acpi linuxPackages_la
test_xen_dom0.system76-io linuxPackages_latest_xen_dom0_hardened.system76 linuxPackages_latest_xen_dom0_hardened.system76-acpi linuxPackages_latest_xen_dom0_hardened.system7
6-io linuxPackages_testing_bcachefs.system76 linuxPackages_testing_bcachefs.system76-acpi linuxPackages_testing_bcachefs.system76-io linuxPackages_xen_dom0.system76 linuxPac
kages_xen_dom0.system76-acpi linuxPackages_xen_dom0.system76-io linuxPackages_xen_dom0_hardened.system76 linuxPackages_xen_dom0_hardened.system76-acpi linuxPackages_xen_dom0
_hardened.system76-io linuxPackages_zen.system76 linuxPackages_zen.system76-acpi linuxPackages_zen.system76-io
```

I would add something like to each affected package

```
broken = versionOlder kernel.version "4.9" || stdenv.isAarch64;
```

(assuming that this driver does not make sense on aarch64 anyway).
