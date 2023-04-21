From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] doxygen: enable sqlite3 output
Date: Fri, 21 Apr 2023 19:18:25 +0000
Message-ID: <227485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227485
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Doxygen doesn't have a maintainer at the moment, so I'm just pinging the last few people to bump/improve it to see what you think about a few things.

1. For partly selfish reasons, I want to compile support for doxygen's "experimental" sqlite3 output by default. It's a great way to build tools on top of what doxygen parses out of a codebase. I think it wouldn't take much for it to get promoted to full support if it had a few more users leaning on it.

2. While testing it recently I realized the master branch won't compile on Intel-based macs any more. Updating it to use apple_sdk_11_0 early to get out in front of that.

3. I'd like to publish its "examples" as an output. They are the closest thing to a ~reference corpus for it and only weigh a few dozen KiB. They are a place to start if you need to build styles/templates/tooling around Doxygen and don't already have a marked-up documentation corpus to test on.

I'm not sure how much of a worry closure-size impact is here since Nix already uses sqlite, but here's how `nix-tree` suggests that adding sqlite would affect doxygen's closure size:
- On Linux it's presently about 65.16 MiB; adding sqlite adds about 1.53 MiB.
- On macOS:
  - it's presently about 25.85 MiB; adding sqlite adds about 72.88 MiB, ballooning it to 98.82 MiB
  - however, it looks like updating to apple_sdk_11_0 would cause most of this increase anyways and it's still 98.82 MiB after building it with both sqlite and apple_sdk_11_0

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [x] x86_64-darwin
  - [ ] aarch64-darwin
- [x] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/227485
base-commit: 1fd0032ce62e6730458751d6c06c0ec99ae67169
