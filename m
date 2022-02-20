From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] desktopToDarwinBundle: fix squircle icons
Date: Sun, 20 Feb 2022 04:47:21 +0000
Message-ID: <161003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161003
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

I’m working on a deriviation for Final Fantasy XIV. It’s running under Wine, and having an app launcher would be really handy. Fortunately, @hexagonal-sun is awesome, and #131891 does exactly what I want. Unfortunately, macOS 12 (and possibly 11, but I haven’t tested it) automatically makes the icon into a squircle, which makes it look kind of bad. See below.

https://user-images.githubusercontent.com/7413633/154828684-6570115b-fe99-4ed9-b37f-e61e3fc8c93d.png

The right icon is the app’s normal icon, and the left one is the squirclified icon. Since element-desktop seems to be the only other thing using this right now (though I couldn’t get it to produce an app bundle when I built it with `nix build`), I’m not sure what the intended behavior is.

I am assuming that automatically turning icons into squircles is not the intended behavior, so I have tried to keep the changes minimal by just turning the icons into a single icns file and using `CFBundleIconName` instead of `CFBundleIconNames`. There’s a `UIPrerenderedIcon` key that sounds like it should do what I want, but it’s only supported on iOS.

If my assumption is wrong, I’d be happy to rework this accordingly (though I’d still need a way to override with the upstream icon).

For reference the derivation I’m working on is available [here](https://github.com/reckenrode/nixpkgs/blob/ffxiv/pkgs/games/ffxiv/default.nix).

###### Things done

The comparison icon was generated with the changes before (left) and after (right).

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.05 Release Notes (or backporting 21.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2205-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/161003
base-commit: 80d84b063bcb7af7d06ea71fc12d88c2e19b7653
