From: "amanjeev" <amanjeev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `ex` dependency missing from `Vim` package makes `foo2zjs` installation fail
Date: Sat, 22 Apr 2023 18:01:09 +0000
Message-ID: <227660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/227660
X-GitHub-Login: amanjeev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###  foo2zjs depends on `ex`, which it used to get from `Vim`

But [Vim patch 1441](https://github.com/NixOS/nixpkgs/pull/224962) may have lost the dependency `ex`.  So now, foo2zjs fails.  the vim package provides the ex binary, which at the time vanished without a trace.

### Steps To Reproduce

Steps to reproduce the behavior:
1. Add `pkgs.foo2zjs` to your nix configuration. I am using Flakes.
2. Run `sudo nixos-rebuild switch --flake .#<machine-flake>

Or

1. Checkout `nixpkgs` repo
2. From root of the repo run `nix-build -A foo2zjs`

### Expected behavior

The expectation is to have the rebuild work fine but recently, the foo2zjs package fails.

### Screenshots

Error I see is
```console
error: builder for '/nix/store/fsi8hcwlqv5x64k5wwsxh7prqbdqgmim-foo2zjs-20210116.drv' failed with exit code 2;
       last 10 log lines:
       > install flags: SHELL=/nix/store/zlf0f88vj30sc7567b80l52d19pbdmy2-bash-5.2-p15/bin/bash PREFIX=\$\(out\) APPL=\$\(out\)/share/applications PIXMAPS=\$\(out\)/share/pixmaps UDEVBIN=\$\(out\)/bin UDEVDIR=\$\(out\)/etc/udev/rules.d UDEVD=/nix/store/28njqxn2gywvz45pfgwim5b2g1dqdymv-systemd-253.2/sbin/udevd LIBUDEVDIR=\$\(out\)/lib/udev/rules.d USBDIR=\$\(out\)/etc/hotplug/usb FOODB=\$\(out\)/share/foomatic/db/source MODEL=\$\(out\)/share/cups/model install-hotplug install
       > #
       > # Hotplug Installation Dependencies...
       > #
       >       ***
       >       *** Error: ex is not installed!
       >       ***
       >       *** Install vim package(s) for your OS
       >       ***
       > make: *** [Makefile:1011: install-hotplug-test] Error 1
       For full logs, run 'nix log /nix/store/fsi8hcwlqv5x64k5wwsxh7prqbdqgmim-foo2zjs-20210116.drv'.
error: 1 dependencies of derivation '/nix/store/2vdkdw7qqrq9glkl2frx8ss27l0gikw3-cups-progs.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ir0cqmqka3k7l1523cry20jk9sak1l3q-cups-progs.drv' failed to build
error: 1 dependencies of derivation '/nix/store/29iafq89vmxqfmx94h8nfb3gwxf1y3gx-etc-environment.drv' failed to build
error: 1 dependencies of derivation '/nix/store/x0yll8k819nssf09bmay1976yxdpf8r9-set-environment.drv' failed to build
error: 1 dependencies of derivation '/nix/store/k3dl67f3h3n8r517qhmx95digq0cf36c-unit-script-cups-pre-start.drv' failed to build
error: 1 dependencies of derivation '/nix/store/li9wjwpcjjf0qccqpinc36vfmcbvx89f-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ik93w6513p7mg4v4a9952nblh5sb15ip-nixos-system-irony-23.05.20230419.645bc49.drv' failed to build
```
### Additional context

Vim packages, especially `ex` are installed.

Package: https://github.com/NixOS/nixpkgs/blob/nixos-22.11/pkgs/misc/drivers/foo2zjs/default.nix

### Notify maintainers

### Metadata

Result of `nix-shell -p nix-info --run "nix-info -m"` :
```console
at 13:11:17  ❤  nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/l20acklwzc2ppm9qpx7p5xldqwv98a19-nix-info
copying path '/nix/store/l20acklwzc2ppm9qpx7p5xldqwv98a19-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.2.9, NixOS, 23.05 (Stoat), 23.05.20230418.555daa9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.0`
 - channels(root): `"nixos-22.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/227660
