From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] dog-dns: init at unstable-2021-10-07
Date: Thu, 13 Jan 2022 23:25:40 +0000
Message-ID: <154954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154954
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


###### Motivation for this change
Basically a DNS lookup tool like `dig(1)`, but with a nicer, colorful
CLI interface[1].

I decided against using the latest stable release v0.1.0[2] and go for
`master` instead as it contains some useful fixes such as support for
underscores - useful for e.g. `_domainkey`-TXT records[3] - or
parser-issues for TCP responses[4].

Please note that I named it `pkgs.dog-dns` on purpose as it'd otherwise
collide with `pkgs.dog`, a `cat(1)` replacement[5], even though it seems
somewhat unmaintained. For that reason I decided to keep calling the
executable inside the package `dog`.

[1] https://dns.lookup.dog/ / https://github.com/ogham/dog
[2] https://github.com/ogham/dog/releases/tag/v0.1.0
[3] https://github.com/ogham/dog/commit/8bccd7536f0dfd4d3949175a8c652d833124be6c
[4] https://github.com/ogham/dog/commit/0094d7b6f6713c2e2293ce18c6cf1c611767a47b
[5] https://lwn.net/Articles/421072/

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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/154954
base-commit: 6ce94c08bcaca5a15040e2a7d14554a11b34189c
