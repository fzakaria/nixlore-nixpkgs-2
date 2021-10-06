From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/11] nixos/qemu-vm: Allow building a Nix store image instead of relying on 9p + more
Date: Wed, 06 Oct 2021 18:51:01 +0000
Message-ID: <140792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140792
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
The goal of this PR is to speed up some IO heavy tests by building a Nix store disk image instead of using 9p to access the host store.

To this end, the following things are done:
- In `make-disk-image.nix`:
  - Add the `onlyNixStore` argument, which allows building an image containing only the Nix store
  - Reintroduce the `installBootLoader` argument, which seemed to have been accidentally removed
  - Add the `copyChannel` argument, to control whether a default nix channel is copied to the image
  - Add the `additionalPaths` argument to allow additional paths to be copied to the image's nix store
- In `qemu-vm.nix`:
  - Add the `useNixStoreImage` option, which controls whether an image is used rather than 9p
  - Rename the `pathsInNixDB` option to the more general `additionalPaths`, since its purpose is different when building an image
- In `trivial-builders.nix`:
  - Add `writeStringReferencesToFile`, a builder which extracts a string's references to derivations and paths and writes them to a text file, removing the input string itself from the dependency graph
- In `testing-python.nix`:
  - Make sure all derivations referenced by the test script are added to `additionalPaths`, since they need to be explicitly made available when building an image

These changes are then put to use in the `discourse` and `gitlab` tests. With my laptop (AMD Ryzen 7 PRO 2700U) as the reference system, I see the following test run times:

- Discourse
  - No change:
    25 mins, 49 secs

  - Building a Nix store image:
    4 mins, 44 secs

  - Building a Nix store image and bumping the core count to `4`:
    3 mins, 6 secs

- GitLab
  - No change:
    Times out after 28 mins

  - Building a Nix store image:
    7 mins, 48 secs

  - Building a Nix store image and bumping the core count to `4`:
    7 mins, 17 secs

The times include the time it takes to build the image (~40 secs for `discourse` and ~1 min, 20 secs for `gitlab`).

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/#sec-conf-file))
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [x] (Module updates) Added a release notes entry if the change is significant
  - [x] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/140792
base-commit: 7f3494b3436bbedf8bb9cfe157871e8c1d398225
