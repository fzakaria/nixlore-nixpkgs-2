From: "FPtje" <FPtje@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] vivaldi-ffmpeg-codecs 112.0.5615.49 -> 111306
Date: Sun, 16 Jul 2023 10:34:18 +0000
Message-ID: <243786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243786
X-GitHub-Login: FPtje
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Fixes https://github.com/NixOS/nixpkgs/issues/243618
Cross reference: https://forum.vivaldi.net/topic/88884/page-crash-due-to-read-out-of-range-on-nixos

This package had not been updated in a while. The latest version of Vivaldi is incompatible, leading to page crashes.

I realized that this package was based on the `update-ffmpeg` script in Vivaldi's official distributions. That script used to download from launchpad. However, the launchpad package has been turned into an empty shell in favour of the snap package. The `update-ffmpeg` script has been updated accordingly, to download the Snap package.

## Notes

- It might be a good idea for the future to build the chromium-ffmpeg package from source. For now, this fix is the quick solution.
  - A benefit would be that it would be compatible with more platforms than just x86-64_linux
  - A downside would be that this built-from-source version would not be supported by Vivaldi. If e.g. we update chromium-ffmpeg to a _too new_ version, we would get the same page crashes. The situation is a little awkward and might warrant some discussion.
- I added myself as maintainer, as I'm willing to update this package every now and then.
- The version format changes, the new version number (`111306`) corresponds to a Chromium release. See [this post](https://forum.snapcraft.io/t/using-chromium-ffmpeg-in-third-party-browser-snaps/6545) for an explanation
- With the change in version, it's a bit hard to find a specific changelog, but I suppose the most important change is that it now no longer crashes in Vivaldi.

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
- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/243786
base-commit: 664361e485b83c4223ca8eaaa54a89314e3127c0
