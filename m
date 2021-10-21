From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] stdenv.mkDerivation: default meta.mainProgram to pname
Date: Thu, 21 Oct 2021 14:16:40 +0000
Message-ID: <142474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142474
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

A lot of packages in have version numbers that doesn't start with numbers, mostly `"unstable-<date>"`, which makes `nix run` fail to find the executable since it parses the executable name as `"<pname>-unstable"`

There is a rfc trying to solve this issue (https://github.com/NixOS/rfcs/pull/107), but the existing unstable version numbers probably won't be all changed long after the rfc gets through

This pull request defaults `meta.mainProgram` to `pname` in `stdenv.mkDerivation` which should solve the issue for most of these packages. If it gets merged, I will make a follow up removing unnecessary `mainProgram`s  in packages with unstable version numbers

Before:
```console
$ nix run .#ion
error: unable to execute '/nix/store/r2cw08kck7wznxc1bhs4phjn0xa7713k-ion-unstable-2021-05-10/bin/ion-unstable': No such file or directory
```
After:
```console
$ nix run .#ion
figsoda:~/.nixpkgs#
```
###### Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/#sec-conf-file))
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/142474
base-commit: a9efc15c162d747295cb97964512cbc7fd2593e7
