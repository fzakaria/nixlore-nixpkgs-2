From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mir: init at 2.11.0
Date: Tue, 17 Jan 2023 06:57:50 +0000
Message-ID: <211193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211193
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Based on / obsoletes / closes https://github.com/NixOS/nixpkgs/pull/207534

- Mir 2.11.0 (whether that'll work with Lomiri remains to be seen, as discussed in https://github.com/NixOS/nixpkgs/pull/207534#discussion_r1058383185)
  - Pulls in an upstream PR I made which fixes some path concatenation problems
  - Docs build, and have impure build date details patched out
  - Tests enabled and passing on my x86_64-linux & aarch64-linux systems
    - I had to disable 3 tests. I don't understand why they fail inside the build environment but work when run interactively. Possibly something worth looking into.
  - Marked the example `mir-shell` Wayland session so login managers can pick it up
    - It's just a basic example, needs `vanilla-dmz` with https://github.com/NixOS/nixpkgs/pull/208487 on `XCURSOR_PATH` or changing the default icon theme to an installed one, might be useful enough for some testing/debugging though
- Moving `eglexternalplatform` out of `egl-wayland` doesn't seem necessary for building Mir (at least 2.x) while bloating the rebuild count, so it's not being done in this PR

The example shell can be tested under a running X11/Wayland session via `miral-app -kiosk -terminal <term>`, with `<term>` being a terminal that works on Wayland. (kiosk mode is the only option that's semi-functional without requiring some configuration & additional packages)
![Bildschirmfoto_2023-01-16_22-22-49](https://user-images.githubusercontent.com/23431373/212767868-028fe512-818e-4143-b496-74e64320c942.png)

@onny, letting you know that I've left you as co-author of the commit & co-maintainer of the package.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [x] aarch64-linux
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
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/211193
base-commit: 768a982bfc9d29a6bd3beb963ed4b054451ce3d0
