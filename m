From: "junjihashimoto" <junjihashimoto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] python3Packages.pytorch-bin: 1.9.1 -> 1.10.0
Date: Fri, 29 Oct 2021 02:01:39 +0000
Message-ID: <143525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143525
X-GitHub-Login: junjihashimoto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This is an update due to a major release of pytorch.
https://github.com/pytorch/pytorch/releases/tag/v1.10.0

Both torchvision and torchaudio are updated in this pr to depend on a specific pytorch-version.
If we update separately, the dependency will be broken.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/#sec-conf-file))
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

## Tests
```shell
$ nix repl
Welcome to Nix version 2.4pre20210908_3c56f62. Type :? for help.

nix-repl> :lf .
warning: Git tree '/home/hashimoto/git/nixpkgs' is dirty
Added 13 variables.

nix-repl> pkgs = outputs.legacyPackages.x86_64-linux

nix-repl> :b pkgs.python3.withPackages (p: with p; [pytorch-bin torchvision-bin torchaudio-bin])

this derivation produced the following outputs:
  out -> /nix/store/gpw4vfswmff4b7n8yczjhclkrvc4x9ih-python3-3.9.6-env

nix-repl> :b pkgs.libtorch-bin.tests.cmake

this derivation produced the following outputs:
  out -> /nix/store/ijsf96zmia0xpa2l85nsgh0cl9cw63yc-libtorch-test-1.10.0

```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/143525
base-commit: 3e4b2acec52b15f1d074bbcfd883ee647e7c8068
