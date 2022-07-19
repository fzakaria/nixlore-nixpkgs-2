From: "soupglasses" <soupglasses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/minecraft-server: let server shutdown cleanly
Date: Tue, 19 Jul 2022 23:26:05 +0000
Message-ID: <182149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182149
X-GitHub-Login: soupglasses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Due to the nature of how minecraft servers run, they do not shut down correctly with any shutdown signal, there are a few like `SIGTERM` that trigger a proper shutdown, but this uses a different shutdown logic compared to the `stop` command. Peculiarities of this shutdown type is that mods may not be shut down correctly and that all output after the `SIGTERM` signal is non-existent, so any errors at shutdown will not be logged.

Many solve this issue by wrapping their services in tmux or similar software, but this is highly inelegant as it requires systemd to be put into `forking` and systemd can no longer manage the process as clearly. While options such as `GuessMainPID` can help this, it is by no means a clean solution.

This PR implements a systemd socket together with a shutdown script that will send a `stop` command to the minecraft-server's standard input, and watch the service properly shut down. This is the most compatible way to shut down a minecraft server, and does not depend on any modifications of servers to be put in place for a proper shutdown sequence. It also takes in no new dependencies and uses only systemd native options for this, which is a bonus on simplicity.

A bonus, is that while the server is running, you can run `echo "command" > /run/minecraft-server.stdin` and run commands on the server without logging in or enabling rcon. Which can be great for admins and setting up backup solutions with for example running save-off and save-all on the server.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [x] Tested, as applicable:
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
GitHub: https://github.com/NixOS/nixpkgs/pull/182149
base-commit: e3a3abe560a143dde4b77176575d02ff32ffebcb
