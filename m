From: "NelsonJeppesen" <NelsonJeppesen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] kitty-themes: init at unstable-2022-01-01
Date: Tue, 04 Jan 2022 18:47:36 +0000
Message-ID: <153505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153505
X-GitHub-Login: NelsonJeppesen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Closes https://github.com/NixOS/nixpkgs/issues/153504

Add kitty-themes to the Nix store. Once there, I can use them with `home-manager`. Once merged, I plan to add a themes option to home-managers kitty module

###### Things done
This is very basic; copy all the `*.conf` theme files and manifest to Nix store from GitHub
```
❯ find /nix/store/0r0v51dyd905n7n2drzxhg3xk0jdyjkf-kitty-themes-unstable-2022-02-03 | head -n 5
/nix/store/0r0v51dyd905n7n2drzxhg3xk0jdyjkf-kitty-themes-unstable-2022-02-03
/nix/store/0r0v51dyd905n7n2drzxhg3xk0jdyjkf-kitty-themes-unstable-2022-02-03/themes.json
/nix/store/0r0v51dyd905n7n2drzxhg3xk0jdyjkf-kitty-themes-unstable-2022-02-03/themes
/nix/store/0r0v51dyd905n7n2drzxhg3xk0jdyjkf-kitty-themes-unstable-2022-02-03/themes/1984_dark.conf
/nix/store/0r0v51dyd905n7n2drzxhg3xk0jdyjkf-kitty-themes-unstable-2022-02-03/themes/1984_light.conf
...
```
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
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.05 Release Notes (or backporting 21.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2205-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/153505
base-commit: fbd030fb2d8dc9fedcb45e57cbce5e9e064bfb6c
