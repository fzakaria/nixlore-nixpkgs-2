From: "johanot" <johanot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] kubernetes: 1.23.12 -> 1.25.3
Date: Sat, 15 Oct 2022 22:35:16 +0000
Message-ID: <196211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196211
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Bumped kubernetes to 1.25 before freeze of 22.11.

It's still the responsibility of the kubelet module to build CNI-config and link CNI-packages, even though the CNI-related cmdline flags have been removed from the kubelet. We should outfactor CNI from the kubelet module some day.

cc @zowoq @saschagrunert @srhb

###### Things done
```
> nix-build . -A nixosTests.kubernetes
/nix/store/vajl65chvzyczwi14ibgyqd5z6mza0mm-vm-test-run-kubernetes-dns-multinode
/nix/store/wwi7skg4j9n6pzj91c0c3m9vgb59fpz1-vm-test-run-kubernetes-dns-singlenode
/nix/store/r8x699x2bzmm1aj8k9wlp4fh84pdb7hh-vm-test-run-kubernetes-rbac-multinode
/nix/store/hb4qwvgm9y6mqrhyqllq0s3pjpb09nz6-vm-test-run-kubernetes-rbac-singlenode
```
- Built on platform(s)
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [X] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [X] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.11 Release Notes (or backporting 22.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2211-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/196211
base-commit: 5715dc03043ad92a0708f2295f418691563e62c4
