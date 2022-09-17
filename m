From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] rizin: 0.4.0 -> 0.4.1
Date: Sat, 17 Sep 2022 00:18:06 +0000
Message-ID: <191582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191582
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

https://nvd.nist.gov/vuln/detail/CVE-2022-36039
https://nvd.nist.gov/vuln/detail/CVE-2022-36040
https://nvd.nist.gov/vuln/detail/CVE-2022-36041
https://nvd.nist.gov/vuln/detail/CVE-2022-36042
https://nvd.nist.gov/vuln/detail/CVE-2022-36043
https://nvd.nist.gov/vuln/detail/CVE-2022-36044

Bump needed new build-time dependency `pyyaml` for use with meson. Added `python3` passthru to meson so I could be sure I was getting `pyyaml` from the right python (cc @jtojnar @AndersonTorres). The previous `python3.withPackages` construct here seemed to be completely ignored by meson so I removed it. Slight surprised nobody in nixpkgs has come across the need to inject extra python dependencies into meson before. `meson.override { python3 = python3.withPackages ... }` also doesn't have the desired effect.

Enabled for darwin while I was at it.

Quite confident I can apply the patches to 22.05 so no auto-backport.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [x] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.11 Release Notes (or backporting 22.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2211-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/191582
base-commit: d9a1414346059619d9e13ab93e749bbb82e5252a
