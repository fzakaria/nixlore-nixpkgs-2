From: "TheBrainScrambler" <TheBrainScrambler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 000/100] serioussam: init at 1.10.6b
Date: Mon, 14 Aug 2023 16:37:32 +0000
Message-ID: <249156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249156
X-GitHub-Login: TheBrainScrambler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Open source game engine version developed by Croteam for Serious Sam Classic.
(This runs Serious Sam: The First Encounter and Serious San: The Second Encounter. Those are proprietary FPS games. The engine is libre but the assets are not)

### Old stuff no longer relevant
I'm making this as a draft because I need help on it. I am hit by this odd bug https://github.com/tx00100xt/SeriousSamClassic/issues/17. However I still don't know if it is caused by the nix derivation or by my computer. So I need someone else who builds this package and runs it to see if your graphics are also messed up like mine.

Note that this is also kind of half-assed, I didn't give an explanation for the assets and didn't fully try The Second Encounter, I only tried Serious Sam: The First Encounter. The Second Encounter isn't even correctly patched and certainly doesn't run. So only test The First Encounter.

Instructions:
- Get this nix code the way you like and build it, nixpkgs-review might be the easiest way
- Somehow copy everything from https://github.com/tx00100xt/SeriousSamClassic/tree/main/SamTFE in `~/.local/share/Serious-Engine/serioussam`. See https://github.com/tx00100xt/SeriousSamClassic/issues/17#issuecomment-1676404784
- Copy assets into `~/.local/share/Serious-Engine/serioussam`. See https://github.com/tx00100xt/SeriousSamClassic/#running-the-game for the list of files required.
- Run result/bin/serioussam
- Now a window should have appeared. Wait until you hear music and press Left Click on your mouse. You should now see a demo where someone says "Here comes trouble". Report to me if the demo looks normally or if it is messed up like [this](https://user-images.githubusercontent.com/34945377/260311882-1d8494c0-d002-49f3-bd88-76843b398ae8.png)

## Things done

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
- [X] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/249156
base-commit: 216b111fb87091632d077898df647d1438fc2edb
