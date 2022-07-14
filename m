From: "necauqua" <necauqua@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] starsector: fix jvm compatibility, startup crashes and sound, add passthru.updateScript
Date: Thu, 14 Jul 2022 01:37:57 +0000
Message-ID: <181422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181422
X-GitHub-Login: necauqua
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes
- Fixed paths for game files (saves, screenshots, mods and logs) to point to `$XDG_DATA_HOME/starsector` with a default value for XDG_DATA_HOME
- Replace `alsa-lib` with `openal` fixing sound - game crashes unless you disable sound in the launcher without this
- Add a few VM options - a couple to fix the game crashing on new openjdk8 versions - they use an outdated obfuscator which produces invalid field/method names leading to bytecode verification failing and crashing the VM. A couple of other options are said by someone knowledgeable (I honestly can't find a citation now lol, maybe will link later) on their forum to noticeably improve the game stability on Java 8. And it was done by replacing a deprecated Solaris-only(!) VM option they had in their script.
- Add a passthru.updateScript - basically identical to the one Discord has so should be fine even though it's scraping
- Also run the aforementioned script successfully to update the version

This is kind of clashes with https://github.com/NixOS/nixpkgs/pull/162738, but it's minimal and they can rebase later if they still want to improve packaging - they did not respond for >1 week so I'm making this PR

I played the game for an hour, with saving/loading working fine (something that has to be additionally fixed if you want jdk11/jdk17).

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
- [22.11 Release Notes (or backporting 22.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2211-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/181422
base-commit: 8d28fdd57af396b622beeaf22450996e7c824bcd
