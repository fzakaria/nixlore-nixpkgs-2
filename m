From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] dyalog: init at 18.2.45405
Date: Sun, 20 Aug 2023 18:32:09 +0000
Message-ID: <250397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250397
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

This PR adds 1 main package: `dyalog`,
and 1 auxiliary, non-standalone package: `rscproxy`.

---

Homepage: https://www.dyalog.com
Changelog: https://dyalog.com/dyalog/dyalog-versions/182.htm

---

Dyalog is a proprietary implementation of APL. It has quite a strict [License Agreement](https://www.dyalog.com/uploads/documents/Developer_Software_Licence.pdf).
(here's the [Terms of Service](https://www.dyalog.com/uploads/documents/Terms_and_Conditions.pdf) also)
Though the 18.2 release has loosened up the default license.

I have reached out to Dyalog and it seems that if I put the package behind a license warning they will be OK with this.

---

There is an existing derivation outside of nixpkgs: [link](https://github.com/markus1189/dyalog-nixos/)
This is a reworked version of that.

---

I have added some optional flags
- `dotnetSupport` for `.NET` interop
- `htmlRendererSupport` for displaying GUIs with [CEF](https://en.wikipedia.org/wiki/Chromium_Embedded_Framework)
- `rSupport` for `R` interop
- `sqaplSupport` for accessing databases through `odbc` (I couldn't really test this)
- `zeroFootprintRideSupport` for being able to launch a web IDE with a command line flag
- `enableDocs` for whether to keep the contents of the `help` directory and place in `$doc`

These are all disabled by default, because compared to the actual program, they use up much more space, or are a really niche use case.

---

When testing, use `)Off` to exit the program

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
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/250397
base-commit: d76e8633bfe92a60e59aa1b4074c65f0bee436a9
