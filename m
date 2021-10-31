From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] abseil-cpp: remove cxx standard flag
Date: Sun, 31 Oct 2021 10:15:13 +0000
Message-ID: <143967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143967
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This PR removes `-DCMAKE_CXX_STANDARD=17` from abseil-cpp while preserving the ability
to set it with `.override`.

Adding this flag to `abseil-cpp` forces all dependents to also set this flag to `17`,
which isn't always possible.

`or-tools` seems to be the only package that _requires_ `-DCMAKE_CXX_STANDARD=17`, because
it builds using `-std=c++17`.

I've got a [package upgrade PR](https://github.com/NixOS/nixpkgs/pull/143693)
that will not build with `-DCMAKE_CXX_STANDARD=17`, and one more in progress that depends on #143693
(both also depend on gRPC as well).

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/#sec-conf-file))
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/143967
base-commit: 7053541084bf5ce2921ef307e5585d39d7ba8b3f
