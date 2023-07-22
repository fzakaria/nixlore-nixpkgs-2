From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/12] nixos/system/boot/bootloaders: init
Date: Sat, 22 Jul 2023 20:41:16 +0000
Message-ID: <244907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244907
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

This is a NixOS module to enable "multiple bootloaders" at the same time.

They all will be installed one by one in the reverse order as they are specified to let users append new bootloaders from multiple locations.

The motivation is to build newer usecases for boot stories in NixOS.

TODO:

- [x] Assert there must be at least one bootloader enabled **or** container boot is enabled.
- [x] Add documentation on how to add a new bootloader in NixOS.
- [x] Ensure no "false positives" deprecation notices appears due to poking the structure.
- [x] Ensure containers works:
```
$ nix-build -A nixosTests.containers
/nix/store/56p2i90p8wsnr28mspdbr4zp1jryvr65-vm-test-run-containers-bridge
/nix/store/y3yzsjrr1351hy4vasb1hza26421c8k9-vm-test-run-containers-ephemeral
/nix/store/d0kp2qdsjm9jl294qr6mh54ckzj7jndy-vm-test-run-containers-extra_veth
/nix/store/903z3nak787mlg1flrd3v27ascslplry-vm-test-run-containers-hosts
/nix/store/gw3nbz5880wxgxr3wdrrh95346xb3bpa-vm-test-run-containers-imperative
/nix/store/0vw7g6xh7a8m9ds9dngwz5izwdnwj80x-vm-test-run-containers-ipv4-ipv6
/nix/store/xzp9qf6lf4cl7wz5rjblj5w9b6r3icr1-vm-test-run-containers-macvlans
/nix/store/zphqr2ly1zb9n47d6lcccyy19f2qhn2v-vm-test-run-containers-names
/nix/store/5ybbm516hc3jf0x3z7ssamr9lypa6hvf-vm-test-run-nested
/nix/store/1z01ilf1wp6hfz0zzvk9ydmzq71l225g-vm-test-run-containers-physical_interfaces
/nix/store/x67p97z5mlq72zp4k49s8b1b3bqsk659-vm-test-run-containers-portforward
/nix/store/mjaqxsxjdq4mahnb2jra5si17dckycrm-vm-test-run-containers-reloadable
/nix/store/sbr46a7wvbklpd4s7n2q5zf60z3karfi-vm-test-run-containers-restart_networking
/nix/store/4m7n16wapc4gi8cirn5a2hskz5jnq7ql-vm-test-run-containers-tmpfs
/nix/store/7ia8nsh5cydydgd99pbmkadk241hm6k7-vm-test-run-containers-unified-hierarchy
```
- [x] Validate no regression in NixOS testing.

For a further PR:
- [ ] More asserts!
- [ ] Deprecate `boot.loader.efi` into `boot.efi`

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/244907
base-commit: ff46dbb7af17310bd270bd32820448920b9c20e0
