From: "linyinfeng" <linyinfeng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] {ibus,fcitx5}-rime: support user provided RIME data packages
Date: Fri, 03 Mar 2023 08:05:48 +0000
Message-ID: <219315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219315
X-GitHub-Login: linyinfeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Provide a generic option `i18n.inputMethod.rime.packages` to specify rime data packages used by fcitx5-rime and ibus-rime.

With this PR, third-party rime data packages like [iDvel/rime-ice](https://github.com/iDvel/rime-ice) can be easily packaged and used with ibus-rime and fcitx5-rime.
Also, the `rime-data` package can be refactored to be fine-grained. Currently, nixpkgs only provide a single rime data package called `rime-data`, which contains all official rime data (maintained by the [RIME GitHub organization](https://github.com/rime)). While the Arch Linux community repository provides fine-grained packages like `rime-luna-pinyin`, `rime-double-pinyin`, and `rime-cangjie` etc.

Changes:

1. Add a new option `i18n.inputMethod.rime.packages`. The option itself does not do anything. But It will be used by the fctix5 module and the ibus module to install rime data.
3. Add a new option `i18n.inputMethod.rime.enableDefaultRimeData` for compatibility and out-of-box experience. This option replaces `i18n.inputMethod.fcitx5.enableRimeData`.
4. Update the fcitx5 module to use the new option. Provide `NIX_RIME_DATA_DIR` environment variable in the wrapper instead of adding it to `environment.variables`. The new method should be more robust.
5. Patch ibus-rime to support the `NIX_RIME_DATA_DIR` environment variable (like #167032). And update the ibus module as the fcitx5 module.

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
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/219315
base-commit: c5887df7427943196622f68eac628620293a5230
