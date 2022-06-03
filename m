From: "khrj" <khrj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] insomnia: 2022.1.1 -> 2022.3.0, use appimage instead of deb
Date: Fri, 03 Jun 2022 14:47:45 +0000
Message-ID: <176125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176125
X-GitHub-Login: khrj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

The current version of Insomnia in nixpkgs has been broken for a while now, erroring with:
```
20:14:02.974 › Running version 2022.1.1
20:14:02.989 › [electron client protocol] FAILED to set default protocol 'insomnia://'
20:14:03.001 › [electron client protocol] the current executable is not the default protocol for 'insomnia://'
20:14:03.261 › [electron client protocol] the default application set for 'insomnia://' is 'insomnia.desktop
'
20:14:03.456 › [fix] Running database repairs
20:14:03.603 › [db] Initialized DB at /home/khushraj/.config/Insomnia/insomnia.$TYPE.db
20:14:03.604 › [db] Init responses DB
20:14:03.608 › [localstorage] Initialized at /home/khushraj/.config/Insomnia/localStorage
20:14:03.665 › [main] Loading file:///nix/store/5ygcs0ymbfa7djfdqya3c1d580ashaz0-insomnia-2022.1.1/share/insomnia/resources/app.asar/renderer.html
20:14:04.187 › [updater] Updater not running platform=linux dev=false
[237351:0603/201404.336728:FATAL:gpu_data_manager_impl_private.cc(415)] GPU process isn't usable. Goodbye.
fish: Job 1, 'insomnia' terminated by signal SIGTRAP (Trace or breakpoint trap)
```
and when upgraded to a newer version, remains broken.

- This PR replaces the derivation that uses the .deb version of insomnia with one that uses the .AppImage version of it, which fixes the issue and also makes the derivation much simpler.
- It also bumps insomnia from 2022.1.1 to 2022.3.0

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
- [22.11 Release Notes (or backporting 22.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2211-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/176125
base-commit: 276b4cc6a31c4f3a9c8242bdaf466d4489b41ff6
