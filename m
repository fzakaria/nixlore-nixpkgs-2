From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] plymouth: unstable-2020-12-07 -> unstable-2021-10-18
Date: Wed, 10 Nov 2021 18:50:50 +0000
Message-ID: <145395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145395
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Someone reported at #nixos-brasil Telegram issues with Gnome+Plymouth. It seems that our Plymouth derivation is very old, and this maybe the cause of the issues.

From [Arch Linux Wiki](https://wiki.archlinux.org/title/Plymouth#Installation):

> Plymouth is available from the AUR: the stable package is plymouth and the development version is plymouth-git. Due to the fact that upstream plymouth release only happen on a spotty and highly unregular schedule, it is generally recommended to use plymouth-git, because it is actually less likely to cause problems for most users than the stable package.

Now, this is a really difficult package to test since it doesn't seem to work in the traditional QEMU VM. So what I did is copy the derivation to my personal config, add it as an overlay, set `boot.plymouth.enable` and did a full reboot cycle. Seems to work fine.

However, keep in mind that I was using 21.05 release for this. I couldn't simply use the package from current `master` branch since there is some glibc version validation happening behind the scenes, and combining `plymouth` from `master` with my `release-21.05` didn't allow me to build. So it would be nice someone using `nixpkgs-unstable`/`master` to test this PR before merging.

At the same time, if this does fixes some issues, it would be interesting to merge this before release `21.11`.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/#sec-conf-file))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/145395
base-commit: 738c4cf00c92f39bfbeb8e9699b3767a5a9c966c
