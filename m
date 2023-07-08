From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] k3s_1_26: 1.26.4+k3s1 -> 1.26.6+k3s1
Date: Sat, 08 Jul 2023 14:50:56 +0000
Message-ID: <242293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242293
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

This is a backport of the following PRs for the release-23.05 branch:

[ k3s: init 1.27.1+k3s1; add 'builder' abstraction to allow 1.26 + 1.27 to share code #232963 ](https://github.com/NixOS/nixpkgs/pull/232963)
[k3s_1_27: 1.27.1+k3s1 -> 1.27.2+k3s1 #239204](https://github.com/NixOS/nixpkgs/pull/239204) (partial backport, only for the builder/packaging changes relevant to 1.26)
[k3s: Fix override #239466](https://github.com/NixOS/nixpkgs/pull/239466)
[k3s_1_26: 1.26.4+k3s1 -> 1.26.5+k3s1 #239030](https://github.com/NixOS/nixpkgs/pull/239030)
[k3s_1_26: 1.26.5+k3s1 -> 1.26.6+k3s1 #242272](https://github.com/NixOS/nixpkgs/pull/242272)

The majority of these changes are in support of being able to backport the 1.26 update. The version update is the important one, the rest just keep the release branch close enough to unstable that future 1.26 updates will backport more easily.

This fixes [CVE-2023-2728](https://nvd.nist.gov/vuln/detail/CVE-2023-2728) on the release branch.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
      Tested both k3s nixos tests (`'.#k3s_1_26.tests.multi-node'`, `'.#k3s_1_26.tests.single-node'`).
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/242293
base-commit: 3dce5e9104d5a1658b8edc0900c916f6b0853648
