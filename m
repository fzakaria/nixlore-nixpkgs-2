From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] sonic-pi: use supercollider with sc3-plugins
Date: Fri, 22 Apr 2022 20:27:37 +0000
Message-ID: <169851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169851
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Some synths in Sonic Pi, such as the `:piano` synth, require sc3-plugins to be loaded in SuperCollider. This PR uses the recently merged plugin support (#147011) to have SuperCollider automatically load sc3-plugins, as Sonic Pi expects. I additionally made a drive-by change to remove the `supercollider` package override, since the package is already using `fftwSinglePrec` anyways without it

See https://github.com/sonic-pi-net/sonic-pi/blob/v3.3.1/FAQ.md#linux-there-is-no-sound-with-use_synth-piano for info about sc3-plugins requirement

Also, I've been keeping up with the development of the imminent 4.0 release of Sonic Pi and have been working toward making it friendlier for Linux packaging. Relatedly, I've been keeping a Nix package up to date with recent working dev commits that I planned to PR to nixpkgs once 4.0 is stable (see [here](https://github.com/lilyinstarlight/foosteros/blob/main/pkgs/sonic-pi-beta/default.nix)). I'm happy to add myself to the maintainer list if you'd like, since I'm involved on the Sonic Pi core team and have been working on Nix packaging for Sonic Pi

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.05 Release Notes (or backporting 21.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2205-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

###### nixpkgs-review

Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- sonic-pi

---
GitHub: https://github.com/NixOS/nixpkgs/pull/169851
base-commit: 1161e52b7c36fb908fd1eb26f141278b544cddb5
