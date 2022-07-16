From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libphonenumber: 8.12.37 -> 8.12.51
Date: Sat, 16 Jul 2022 02:40:54 +0000
Message-ID: <181676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181676
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

`libphonenumber` is using Abseil now, but annoyingly they force a source fetch of Abseil's master tree using CMake's `FetchContent` (their "Live at HEAD" motto), so we cannot avoid patching the CMake files now to use our `abseil-cpp` package.

Since the installed headers include Abseil, ICU, Probotuf and Boost headers, I've added `abseil-cpp`, `icu` and `protobuf` to `propagatedBuildInputs` (I am not sure about adding `boost`, since it's too big of a dependency).

Now that they are propagated, I've removed those inputs from derivations using `libphonenumber` that were including them just because `libphonenumber` uses them, at least the obvious ones (see the diff), but there are a few that I didn't know what to do:

- pkgs/applications/networking/instant-messengers/chatty/default.nix (protobuf)
- pkgs/desktops/plasma-5/plasma-mobile/default.nix (protobuf)
- pkgs/desktops/gnome/core/evolution-data-server/default.nix (protobuf, icu, boost)

Also, this needs someone doing a nixpkgs-review on Linux, since I don't have a Linux box.

###### Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [X] x86_64-darwin
  - [ ] aarch64-darwin
- [X] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [X] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [X] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.11 Release Notes (or backporting 22.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2211-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/181676
base-commit: 11c4f0209ce1d156003d871c2ab62e60add51a32
