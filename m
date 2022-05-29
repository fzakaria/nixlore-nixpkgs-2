From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] lib/systems: rename examples.nix to all.nix, include alias
Date: Sun, 29 May 2022 19:28:52 +0000
Message-ID: <175341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175341
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Background

When I had to figure out how `lib/systems` worked in order to enable bootstrapping on mips64el and powerpc64le, by far the most confusing thing was that nixpkgs' official list of platforms (i.e. those identifiers which can be used in `pkgsCross.<platform>`) is kept in a file called `examples.nix`.  When most people, including myself, see a codebase with files or directories named `examples/` they assume it contains *examples* which are for tutorial purposes only, and are not used by the deployed codebase.

This commit attempts to save future nixpkgs contributors the confusion I encountered.

###### Description of changes

This commit renames `lib/systems/examples.nix` to `lib/systems/all.nix`, since what it contains is *a list of all systems (or platforms) that nixpkgs currently knows about*.  This commit also includes an alias in `lib/systems/examples.nix`, so it is not a breaking change.

###### Future Changes

If this commit is merged I will submit separate PRs to update all the references to `lib.systems.examples` in nixpkgs so they point to `lib.systems.all` instead.

At some point in the future I would like to gradually migrate towards removing the alias, in steps:

1. merge this commit
2. replace the examples.nix alias with a trace
3. replace the trace with a throw
4. drop examples.nix entirely

...with no more than one step taken in each twice-per-year release.

###### Things done

- Built on platform(s)
  - [X] x86_64-linux
  - [ ] aarch64-linux
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/175341
base-commit: 757046a257a8569de866aaf39a7e615551c7cfab
