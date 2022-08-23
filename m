From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Heroic Game Launcher repackaging
Date: Tue, 23 Aug 2022 05:57:00 +0000
Message-ID: <187960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187960
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes
Repackage the latest stable release of Heroic Games Launcher (HGL) from source instead of the prebuilt AppImage.  This allows us to use dependencies from nixpkgs where available instead of bundled binaries from upstream for everything.

HGL is now also wrapped in a FHS user env using `buildFHSUserEnvBubblewrap`, following the example set by `lutris` and `lutris-unwrapped`.

Add myself as a maintainer for this package (the FHS-wrapped `heroic` package inherits the `meta` attribute` from the `heroic-unwrapped` package).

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
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.11 Release Notes (or backporting 22.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2211-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

Supersedes #187631 #179608.
Fixes #171077, fixes #177882

I have tested this package with a few native and Windows games.  Native games require enabling the "Use Steam Linux Runtime" option to run at all, but they then run without issue.  Windows games were tested with the third-party [Wine-GE](https://github.com/GloriousEggroll/wine-ge-custom) builds, as that is what I had been using with Lutris (before a recent regression in Lutris) to get Windows games to run reliably on my system.

@WolfangAukang, I apologise for the doubling up of work here, but I had been working on this before you created your PR.  I believe the changes in this PR more fully address the issues in the PRs and tickets mentioned above.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/187960
base-commit: c98bcc5fbee88cb4f599f9e7db496fcb5c9c3198
