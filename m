From: "agbrooks" <agbrooks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] dockerTools.buildImage: Fix incorrect layer unpack order before executing runAsRoot script
Date: Sat, 18 Dec 2021 02:37:45 +0000
Message-ID: <151150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151150
X-GitHub-Login: agbrooks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

When `dockerTools.buildImage` is provided both a multi-layer `fromImage` and a `runAsRoot` script, it incorrectly unpacks the layers specified in the parent image's `manifest.json` in reverse order before the `runAsRoot` script is executed in a VM.

This is particularly problematic when the `fromImage` and one of its ancestors' layers both contain the same path with different contents: the ancestor's "version" of that file incorrectly overwrites its descendants' in the VM where the `runAsRoot` script executes (it should be the other way around).

The [image used](https://github.com/NixOS/nixpkgs/blob/ddda5f28e1f85e0f056996dbf2d2d7fa3718da0f/pkgs/build-support/docker/examples.nix#L227-L263) for our [existing layer ordering test](https://github.com/NixOS/nixpkgs/blob/ddda5f28e1f85e0f056996dbf2d2d7fa3718da0f/nixos/tests/docker-tools.nix#L208-L216) doesn't catch this problem (the test image only uses `extraCommands`, and therefore can't test whether the layers get unpacked in the correct order in the VM when executing the `runAsRoot` script). I've added an additional test that is able to detect this problem and confirms that this fix is able to address it.

###### Things done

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
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.05 Release Notes (or backporting 21.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2205-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/151150
base-commit: f020f2bf2f0c03093e9644cf7b5cbdc8e6377967
