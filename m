From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/9] {caffe,mxnet,sdrangel,video2midi,waifu2x-converter-cpp}: opencv3 -> opencv4
Date: Thu, 21 Sep 2023 18:01:39 +0000
Message-ID: <256550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256550
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

opencv4WithoutCuda: init at opencv4.version
opencv3WithoutCuda: remove
gmic-qt: remove apparently unused opencv3 dependency
caffeWithCuda: mark broken

## Description of changes

Removing all non-Python/Haskell uses of `opencv3`.

Results of `nixpkgs-review` on x86_64-Linux:
```
17 packages marked as broken and skipped:
caffeWithCuda caffeWithCuda.bin cntk python310Packages.caffe python310Packages.caffe.bin python310Packages.caffeWithCuda python310Packages.caffeWithCuda.bin python310Packages.cntk python310Packages.cntk.dist python310Packages.insightface python310Packages.insightface.dist python311Packages.caffeWithCuda python311Packages.caffeWithCuda.bin python311Packages.cntk python311Packages.cntk.dist python311Packages.insightface python311Packages.insightface.dist

17 packages built:
caffe caffe.bin gimp-with-plugins gimpPlugins.gmic gmic-qt mxnet opencv4WithoutCuda opencv4WithoutCuda.package_tests python310Packages.mxnet python310Packages.mxnet.dist python311Packages.caffe python311Packages.caffe.bin python311Packages.mxnet python311Packages.mxnet.dist sdrangel video2midi waifu2x-converter-cpp
```

## Things done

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
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/256550
base-commit: a68655c5eb93bc593f23a16b64a63edf9d2d9d21
