From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rpm: 4.16.1.2 -> 4.16.1.3
Date: Sat, 27 Mar 2021 15:09:07 +0000
Message-ID: <117798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117798
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Fixes CVE-2021-3421, CVE-2021-20271 and CVE-2021-20266.
Release notes: https://rpm.org/wiki/Releases/4.16.1.3.html

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

I got two failures while attempting to build all the dependents but none of them are related to this change.
Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- gnunet-gtk

  2 packages failed to build:

- aliza
- lattice-diamond

  48 packages built:

- bluejeans-gui
- clair
- clmagma
- createrepo_c
- dell-530cdn
- diffoscope
- doodle
- drawio
- dsseries
- dtrx
- ec2-utils
- epkowa
- epm
- epson-201106w
- epson-workforce-635-nx625-series
- epson_201207w
- flatpak-builder
- gnunet
- gutenprintBin
- hpmyroom
- hydra-unstable
- intel-ocl
- libdnf
- libextractor
- libmodulemd
- libsolv
- megacli
- microdnf
- mkl
- nice-dcv-client
- nix-template-rpm
- perl530Packages.RPM2
- perl532Packages.RPM2
- postscript-lexmark
- python38Packages.libmodulemd
- python38Packages.mkl-service
- python38Packages.osc
- rpm (python38Packages.rpm)
- python39Packages.libmodulemd
- python39Packages.mkl-service
- python39Packages.osc
- python39Packages.rpm
- rpm-ostree
- rpmextract
- scaleft
- snowsql
- vk-messenger
- yandex-disk

---
GitHub: https://github.com/NixOS/nixpkgs/pull/117798
base-commit: d404ecd99587d8dd5db4ac27e6af4c2c3e404121
