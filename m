From: "mpasternacki" <mpasternacki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] linuxPackages.it87: unstable-2022-02-26 -> unstable-2023-01-28, refactor
Date: Tue, 31 Jan 2023 13:32:36 +0000
Message-ID: <213773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213773
X-GitHub-Login: mpasternacki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

- Update to current commit
- Install to `updates/...` instead of `kernel/...` to avoid filename conflicts and make modprobe prefer it over in-tree it87.ko.xz
- Compress module
- Update homepage to point at the actual source of the module
- Make it build with 4.x kernel (comment out the `fallthrough;` no-op)

Package was originally installing uncompressed `kernel/drivers/hwmon/it87.ko` next to the in-tree `kernel/drivers/hwmon/it87.ko.xz`. The `modprobe` command was preferring the in-tree module and it was necessary to use plain `insmod` to load it. I'm not sure if it there was a way to add it to `boot.kernelModules`.

As per `depmod.d(5)`, `depmod`'s default search order is `"updates built-in"` (`updates/` directory has preference over built-in modules). Installing the module in `updates/drivers/hwmon/` makes `depmod`/`modprobe` prefer it over the in-tree one. It also makes it possible to compress the module with `xz` (compressing in `kernel/` resulted in file conflict errors when building the kernel-modules bundle).

Tests with `nixpkgs-review` showed that the module doesn't build with kernel 4.x because of undefined `fallthrough;` no-op function. Commenting it out for older kernels makes it build.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [x] i686-linux
  - [ ] aarch64-linux (N/A)
  - [ ] x86_64-darwin (N/A)
  - [ ] aarch64-darwin (N/A)
- [x] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

Tagging maintainers: @roelvandijk @Lucus16

---
GitHub: https://github.com/NixOS/nixpkgs/pull/213773
base-commit: e15d68cb218353dd4f172b48061560bed819af3a
