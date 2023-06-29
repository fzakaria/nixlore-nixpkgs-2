From: "MoritzBoehme" <MoritzBoehme@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] synology-drive-client: 3.2.1 -> 3.3.0
Date: Thu, 29 Jun 2023 14:04:21 +0000
Message-ID: <240541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240541
X-GitHub-Login: MoritzBoehme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Bump to the newest version. See the release notes [here](https://www.synology.com/en-uk/releaseNote/SynologyDriveClient).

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
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

~~Has anyone made a script or GitHub action to automatically run `nix-shell maintainers/scripts/update.nix --argstr maintainer <maintainer>` and get a notification if something has an update?~~

I think I have a better idea, at least in this case. The real problem is that @r-ryantm does not check this package because the bot only checks repology for updates.
However, this package is found in repology [here](https://repology.org/project/synology-drive-client/versions) while everyone else (AUR, Homebrew) use the name [synology-drive](https://repology.org/project/synology-drive/versions).

I could just check for updates more frequently (which I probably should), but I guess it would also not hurt to just have @r-ryantm check as well.
To achieve this, I propose to switch up the naming of this package once more and make `synology-drive` the new name of this package and to deprecate `synology-drive-client`. Let me know what you think about this (especially @jcouyang).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/240541
base-commit: 864814228ecfa00b4d88c69b729f5659036401e1
