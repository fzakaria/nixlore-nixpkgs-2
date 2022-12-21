From: "ners" <ners@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nix-monitored: init + nixos module
Date: Wed, 21 Dec 2022 14:41:40 +0000
Message-ID: <207108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207108
X-GitHub-Login: ners
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

# Democratising pretty Nix output

![](https://github.com/maralorn/nix-output-monitor/raw/main/example-screenshot.png)

## Dramatis personae

*Nix*
A beloved package manager and build system used by many. But beneath its veneer of elegance hides a dated user interface . . .

*Nix Output Monitor*
A companion to Nix, hailing from https://github.com/maralorn/nix-output-monitor. Not many people know of it, but those who do are happier for it. Its reclusive nature makes it difficult to call upon.

*nix-monitored*
Our hero, saviour of UX. A transparent wrapper around Nix, it reunites it with its great friend, Nix Output Monitor.

*NixOS*
An operating system *extraordinaire*. Only with its power we are able to conduct this play.

*Darwin*
A neighbouring operating system where Nix is also at home. There too may Nix Output Monitor be found; and like in NixOS, nix-darwin allows a modular approach, so long as the package nix-monitored is upstreamed.

## Description

This PR introduces a new Nix package, `nix-monitored`, which executes Nix together with Nix Output Monitor.

It is a wrapper around Nix, designed as a drop-in replacement that can be used in NixOS' `nix.package`.

This is so that users can enjoy better UX with the same commands they're already used to and without having to invoke any new programs.

## Motivation

Everyone I know wants to have nom's pretty output, but no one I know remembers to put `|& nom` after every command. Further, this PR integrates nom with direnv and nixos-rebuild, which is difficult to do without overriding the Nix package.

## Shouldn't this be a shell script / `wrapProgram` / etc.?

The reasons it is C++ rather than a shell wrapper are:
 - It runs on every Nix invocation, so overhead should be minimal.
 - Building C++ is trivial with `stdenv`.
 - Nix itself is C++, so it should be easier to maintain.
 - Bash is notoriously terrible with string / parameter manipulation. The first version of this wrapper was Bash, and I kept running into weird string splitting errors, despite using `"$@"`.

## Does it work?

I've been using this implementation in my configs for some months now with no issues. In particular I use it with:
 - nix commands on the CLI
 - nix-direnv
 - nixos-rebuild

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] x86_64-darwin
  - [x] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [x] (Module addition) Added a release notes entry if adding a new NixOS module
  - [x] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/207108
base-commit: f8e4d6d5a6e53ac645f0a091834f73f9e9d30c9c
