From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/10] aws-sdk-cpp: 1.8.130 -> 1.9.119, init new dependency packages
Date: Fri, 08 Oct 2021 20:05:06 +0000
Message-ID: <141014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141014
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The aws-sdk-cpp 1.9 release significantly refactored the project structure, bringing in aws-crt-cpp which itself consumes many new aws-c-* packages via submodules. We're not the only distro that's getting tripped up by this - take a look at the spread in https://repology.org/project/aws-sdk-cpp/versions, and some of the conversation involving other repo packagers in https://github.com/aws/aws-sdk-cpp/issues/1648.

This PR:
* adds any missing aws-c-* libs
* builds aws-crt-cpp using these libs as full-fledged packages rather than vendored submodules
* builds aws-sdk-cpp 1.9.x using the new aws-crt-cpp dependency

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [x] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/#sec-conf-file))
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/141014
base-commit: fe2a837b19b5e6400f10d22b76dd193f2bbe6cae
