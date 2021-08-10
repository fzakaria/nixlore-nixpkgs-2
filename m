From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/73] glibc: 2.33-108 -> 2.34-115
Date: Tue, 10 Aug 2021 21:38:47 +0000
Message-ID: <133431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133431
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Announcement: https://sourceware.org/pipermail/libc-alpha/2021-August/129718.html

Hydra jobset: https://hydra.nixos.org/jobset/nixpkgs/glibc-2.34

__Note__ for reviewers: this update is slightly more nasty than the previous ones, especially the following commits should be reviewed closely:
* https://github.com/NixOS/nixpkgs/pull/133431/commits/97acaf6d65e869abf7dc9e6825aef4c0e7b98432 (`glibc: 2.33-108 -> 2.34-115`)
* https://github.com/NixOS/nixpkgs/pull/133431/commits/da905d4cf918e28f924bab99c6f2a4012d55410d (`nixos/stage-1: fix modprobe in initial ramdisk on systems w/glibc-2.34`)
* https://github.com/NixOS/nixpkgs/pull/133431/commits/748faeb623035c1360eeb6dc4b05abf5defd721c (`glibc: don't hide symbol __nss_files_fopen`

__Todos:__

* [x] Await current jobset (https://hydra.nixos.org/eval/1741006)
* [x] @Ma27 will try to rebuild their workstation with this PR to check if anything notable broke
* [x] Get reviews :)

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/133431
base-commit: 3137554900c74f52aa9d3894558b4494bb6d61b4
