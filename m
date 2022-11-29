From: "kubukoz" <kubukoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] scala-cli: 0.1.16 -> 0.1.17, set argv0
Date: Tue, 29 Nov 2022 20:00:55 +0000
Message-ID: <203653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203653
X-GitHub-Login: kubukoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

https://github.com/VirtusLab/scala-cli/releases/tag/v0.1.17

Also sets `argv[0]`, so that the generated `.bsp/scala-cli.json` config in your workspace will take care to use the right Java version. For example:
```json
{
  "name": "scala-cli",
  "argv": [
    "/nix/store/i7ay9wa7m18cvljx1yc0lm77r3xdfb33-scala-cli-0.1.17/bin/scala-cli",
    "bsp",
    "--json-options",
    "/Users/kubukoz/projects/demos/.scala-build/ide-options-v2.json",
    "/Users/kubukoz/projects/demos"
  ],
  "version": "0.1.17",
  "bspVersion": "2.1.0-M3",
  "languages": [
    "scala",
    "java"
  ]
}
```
Before this change, the argv would start with `/nix/store/fa01w8l9jcp90ak08i3dfvvfgda5kf88-scala-cli-0.1.16/bin/.scala-cli-wrapped`, so it might end up without the desired Java version (and, in case of arm64, it might actually use Coursier to fetch and run an x86 JVM, which would be terrible for performance).

###### Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- [x] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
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
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/203653
base-commit: 19a6b85e8f8daca80e38418e96247cc499e2640e
