From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] nixos/borgbackup: Add a persistentTimer option.
Date: Mon, 03 Jan 2022 15:27:55 +0000
Message-ID: <153346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153346
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Persistent starts the backup service on power on if it was missed while
the system was powered down, for example.

###### Motivation for this change
There have been multiple tries to get the persistent option for borgbackup (#75056, #99196, #123434). Here I am trying again to get a combination of all PRs into one, that will get accepted.
This is my first nixos-option i am providing, so read carefully.

I decided to default to `false`, because that is the current state. Not sure if enabling would break something.
But i am fine in changing this, because most of the users would change it to `true`.

Other then that there is one improvement left to be done: when using WiFi the network is not yet connected and the backup would always fail. Maybe we could improve it by checking if the `repo` contains an `@` or `:` symbol. If this is the case then we add:
```
wants = [ "network-online.target" ];
after = [ "network-online.target" ];
```
In the [wiki](https://nixos.wiki/wiki/Borg_backup) they do a ping to google, which i am not a big fan of.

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
- [22.05 Release Notes (or backporting 21.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2205-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

ping @dotlambda, @Ma27, @danbst, @ngiger, @Mic92

---
GitHub: https://github.com/NixOS/nixpkgs/pull/153346
base-commit: bed1dbe52f5ddfa5e4e91f312da5a7af4cf5f3fd
