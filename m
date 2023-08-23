From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] quark-goldleaf: init at 1.0.0
Date: Wed, 23 Aug 2023 18:04:28 +0000
Message-ID: <251015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251015
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

This PR adds 1 package: `quark-goldleaf`
and 1 nixos module: `programs.quark-goldleaf`

This package is used for sending files between a PC and the Nintendo Switch

The actual program's name is `Quark`, however as there is already a package called `quark`.
I called this one `quark-goldleaf`, as this program was made for communicating with Goldleaf.

Link to Goldleaf's repo: https://github.com/XorTroll/Goldleaf/

The PR also adds a `udev` rule which allows the Nintendo Switch to be detected by Quark.

I found that if you disconnect and then reconnect the Nintendo Switch, only by using `MODE="0666"` will it work without rebooting the PC.

---

I saw that there have been some problems regarding deterministic builds with other maven packages.

After some research, I found that reproducible builds were first added in `maven-assembly-plugin:3.2.0` ([link](https://github.com/apache/maven-assembly-plugin/commit/d5e01847897324ba5fa2f7bfa9e025ef2f1444ed))
Also, had to set the `project.build.outputTimestamp`.
It seems like this did the job, as doing `nix build .#quark-goldleaf --rebuild` didn't complain anymore.

---

I overrode the `maven`'s `jdk` to include the nix-provided `javafx`, so that I could remove the mentions of `javafx` from `pom.xml`. This way the maven deps hash doesn't differ between platforms.

## Things done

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
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/251015
base-commit: 211f1033b7933b0dc56a66e194073882f6850ccc
