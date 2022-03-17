From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python: remove ncurses flag
Date: Thu, 17 Mar 2022 01:42:45 +0000
Message-ID: <164524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164524
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Nix/NixOS's `python3-config --libs` output includes a `-lncurses` flag, which other distros (e.g. Debian) don't.
It seems it was added as a workaround for `readline` support in a very old commit 9d3b0a2cb7451bb09080965ef40fdaef6bc8cab7 and kept since then.

NixOS 21.11:
```console
$ nix-shell -p python39 --run 'python3.9-config --libs'
 -lpthread -ldl -lcrypt -lncurses -lutil -lm -lm
```

Nix staging, before:
```console
nixpkgs$ nix-build -A python39
nixpkgs$ ./result/bin/python3.9-config --libs
 -ldl -lcrypt -lncurses -lm -lm
```

Nix staging, after:
```console
nixpkgs$ nix-build -A python39
nixpkgs$ ./result/bin/python3.9-config --libs
 -ldl -lcrypt -lm -lm
```

(`-lpthread -lutil` are supposedly removed somewhere on the staging branch)

Closes #158256.

###### Things done

- Built on platform(s)
  - [X] x86_64-linux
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
  ```console
  $ nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"
  52 packages added:
  ...
  37711 packages updated:
  ...
  26 packages removed:
  ```
  Then I cancelled it and only built `python39` and `youtube-dl` (plus whatever is in their closure).

- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.05 Release Notes (or backporting 21.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2205-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/164524
base-commit: 2eac3106dfbf4a60bf8c059ad0fa70224840052a
