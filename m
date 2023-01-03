From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/9] fmt: fmt_7 -> fmt_9
Date: Tue, 03 Jan 2023 03:02:41 +0000
Message-ID: <208834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208834
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

This is a follow-up on an old PR, https://github.com/NixOS/nixpkgs/pull/187482#issuecomment-1231525676
> What about adding `fmt_9` and then at some point do `fmt = fmt_9`?

This PR targets staging because it affects several dozen packages, including some that take a long time to compile (e.g. ceph).

Steps in this PR:

* ```
  5759cd4f74f fmt: fmt_7 -> fmt_9
  9561d3a8618 treewide: pin to fmt_7
  ```
  Change the default fmt to fmt_9. Pin every use of the default fmt to fmt_7. This should result in no net changes, confirmed by:

  Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

    2 packages built:

- fmt
- fmt_7

* `8e7101ea94a treewide: unpin fmt_7, use latest fmt where possible`

  Where possible, un-pin fmt_7 and use the default fmt (fmt_9) for all those pkgs.

* ```
  2987542fb39 dolphin-emu-primehack: pin fmt_7 -> fmt_8
  12cf059c07e osm2pgsql: pin fmt_7 -> fmt_8
  0f0519f2dc0 kompute: pin fmt_7 -> fmt_8
  aebbde39a2a openimageio2: pin fmt_7 -> fmt_8
  056e6d08b4d ceph: pin fmt_7 -> fmt_8
  ```
  Bump individual pkgs to use their latest supported fmt (fmt_8).
* `596ab0c6702 fmt_7: remove unused pkg`

  Cleanup fmt_7, which is nowhere used anymore.

  Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

    16 packages marked as broken and skipped:

- jami-client-qt
- python310Packages.qiskit
- python310Packages.qiskit-aer
- python310Packages.qiskit-finance
- python310Packages.qiskit-ibmq-provider
- python310Packages.qiskit-ignis
- python310Packages.qiskit-nature
- python310Packages.qiskit-optimization
- python39Packages.qiskit
- python39Packages.qiskit-aer
- python39Packages.qiskit-finance
- python39Packages.qiskit-ibmq-provider
- python39Packages.qiskit-ignis
- python39Packages.qiskit-nature
- python39Packages.qiskit-optimization
- ring-daemon

    58 packages built:

- adlplug
- bencode
- blender
- blender-hip
- ceph
- ceph-client
- ceph-csi
- d-seams
- devilutionx
- dolphin-emu-primehack
- easyrpg-player
- ericw-tools
- fcitx5
- fcitx5-chewing
- fcitx5-chinese-addons
- fcitx5-configtool
- fcitx5-gtk
- fcitx5-hangul
- fcitx5-lua
- fcitx5-m17n
- fcitx5-mozc
- fcitx5-rime
- fcitx5-table-extra
- fcitx5-table-other
- fcitx5-unikey
- fcitx5-with-addons
- fmt
- jami-client
- jami-daemon
- kmsxx
- kompute
- libceph
- libime
- libsForQt5.fcitx5-qt
- litecoin
- litecoind
- mkvtoolnix
- mkvtoolnix-cli
- mpd
- mpd-small
- mpvScripts.convert
- openimageio2
- opnplug
- osl
- osm2pgsql
- pcsx2
- python310Packages.bpycv
- python39Packages.kmsxx (python310Packages.kmsxx)
- python310Packages.vowpalwabbit
- python39Packages.bpycv
- python39Packages.vowpalwabbit
- qemu_full
- samba4Full
- torrenttools
- trenchbroom
- wdt
- zeroad
- zeroadPackages.zeroad-unwrapped

###### Things done

- Built on platform(s)
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [X] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/208834
base-commit: bafbd14ce9722e6c7f3cd0a7e1de4520892386c2
