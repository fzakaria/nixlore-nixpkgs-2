From: "hellerbarde" <hellerbarde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] fira: remove Fira Mono
Date: Thu, 23 Mar 2023 12:18:48 +0000
Message-ID: <222714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222714
X-GitHub-Login: hellerbarde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(This is my first pull request here and I'm mildly overwhelmed with the things I should do below. If someone wants to help, I'd appreciate it. I'm not even sure how I go about testing the change on my own system. )

###### Description of changes

Change the build commands to only copy FiraSans*.otf. Fira Mono is covered by a different derivation "fira-mono"

I ran into an error when I tried to install "fira" and "fira-mono", so I investigated it and the reason is that the mozilla/Fira repository contains a sneaky 3 extra `FiraMono*.otf` files. They are being packaged by both [fira-mono](https://github.com/NixOS/nixpkgs/blob/nixpkgs-unstable/pkgs/data/fonts/fira-mono/default.nix) and [fira](https://github.com/NixOS/nixpkgs/blob/nixpkgs-unstable/pkgs/data/fonts/fira/default.nix)

###### Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/222714
base-commit: 8fc572be5540dc27d0c529d4146663f0119e461e
