From: "twz123" <twz123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] k0s: init at 1.30.4+k0s.0
Date: Tue, 03 Oct 2023 19:05:35 +0000
Message-ID: <258846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258846
X-GitHub-Login: twz123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

This adds the upstream binary release. The k0s build process is a bit too bespoke and convoluted (relies heavily on Docker) to be replicated here.

Fixes #247158.

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

```console
$ nix-build -A k0s
/nix/store/bsp511n0ij8dy2x051fc3d6gmkjs6126-k0s-1.30.4+k0s.0

$  find /nix/store/bsp511n0ij8dy2x051fc3d6gmkjs6126-k0s-1.30.4+k0s.0 -type f
/nix/store/bsp511n0ij8dy2x051fc3d6gmkjs6126-k0s-1.30.4+k0s.0/bin/k0s
/nix/store/bsp511n0ij8dy2x051fc3d6gmkjs6126-k0s-1.30.4+k0s.0/share/bash-completion/completions/k0s.bash
/nix/store/bsp511n0ij8dy2x051fc3d6gmkjs6126-k0s-1.30.4+k0s.0/share/fish/vendor_completions.d/k0s.fish
/nix/store/bsp511n0ij8dy2x051fc3d6gmkjs6126-k0s-1.30.4+k0s.0/share/zsh/site-functions/_k0s

$ nix-build --attr pkgs.k0s.passthru.tests
this derivation will be built:
  /nix/store/hgib9vgbyjv291nx3lqyzc3i2qsf4gsg-k0s-1.30.4+k0s.0-test-version.drv
building '/nix/store/hgib9vgbyjv291nx3lqyzc3i2qsf4gsg-k0s-1.30.4+k0s.0-test-version.drv'...
v1.30.4+k0s.0
/nix/store/7fqg2kfa4rssdvi30glw78a94bbqc4fx-k0s-1.30.4+k0s.0-test-version

$ nix-build --arg crossSystem '{ config = "aarch64-unknown-linux-gnu"; }' -A k0s
/nix/store/z3jkflzxx3f59vw6i066xq99bfcsnfyq-k0s-aarch64-unknown-linux-gnu-1.30.4+k0s.0

$  find /nix/store/z3jkflzxx3f59vw6i066xq99bfcsnfyq-k0s-aarch64-unknown-linux-gnu-1.30.4+k0s.0 -type f
/nix/store/z3jkflzxx3f59vw6i066xq99bfcsnfyq-k0s-aarch64-unknown-linux-gnu-1.30.4+k0s.0/bin/k0s
/nix/store/z3jkflzxx3f59vw6i066xq99bfcsnfyq-k0s-aarch64-unknown-linux-gnu-1.30.4+k0s.0/share/bash-completion/completions/k0s.bash
/nix/store/z3jkflzxx3f59vw6i066xq99bfcsnfyq-k0s-aarch64-unknown-linux-gnu-1.30.4+k0s.0/share/fish/vendor_completions.d/k0s.fish
/nix/store/z3jkflzxx3f59vw6i066xq99bfcsnfyq-k0s-aarch64-unknown-linux-gnu-1.30.4+k0s.0/share/zsh/site-functions/_k0s

$ file /nix/store/z3jkflzxx3f59vw6i066xq99bfcsnfyq-k0s-aarch64-unknown-linux-gnu-1.30.4+k0s.0/bin/k0s
/nix/store/z3jkflzxx3f59vw6i066xq99bfcsnfyq-k0s-aarch64-unknown-linux-gnu-1.30.4+k0s.0/bin/k0s: ELF 64-bit LSB executable, ARM aarch64, version 1 (SYSV), statically linked, Go BuildID=wXTCmC4Xikze-LVzKwIz/Kj9ZY3j_LIsTtdti16M-/GygUeaCPhscsfDmWc2T8/EbpR-JL9pTvitwFk2shC, BuildID[sha1]=57482c8c8e50c789c19e2f031e12c219fb945628, stripped

$  nix-build --arg crossSystem '{ config = "aarch64-unknown-linux-gnu"; }' --attr pkgs.k0s.passthru.tests
this derivation will be built:
  /nix/store/6f6c2vd0b7kxw4b5jhdf8q4w23dasawr-k0s-aarch64-unknown-linux-gnu-1.30.4+k0s.0-test-version.drv
this path will be fetched (0.02 MiB download, 0.06 MiB unpacked):
  /nix/store/ykw0rzx117mdgx86anzn5zcha6vjgkpb-stdenv-linux
copying path '/nix/store/ykw0rzx117mdgx86anzn5zcha6vjgkpb-stdenv-linux' from 'https://cache.nixos.org'...
building '/nix/store/6f6c2vd0b7kxw4b5jhdf8q4w23dasawr-k0s-aarch64-unknown-linux-gnu-1.30.4+k0s.0-test-version.drv'...
v1.30.4+k0s.0
/nix/store/dx21am9da2qjfc73z5pwbyv5iz80zf9x-k0s-aarch64-unknown-linux-gnu-1.30.4+k0s.0-test-version
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/258846
base-commit: 395c52d142ec1df377acd67db6d4a22950b02a98
