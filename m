From: "kekrby" <kekrby@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/modules/programs/dconf: redesign profiles
Date: Wed, 31 Aug 2022 11:12:17 +0000
Message-ID: <189099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189099
X-GitHub-Login: kekrby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

This PR is a redesign of the NixOS dconf module and provides a way to solve the issues noted in https://github.com/NixOS/nixpkgs/issues/54150.

If merged, it presents an alternative to `extraGSettingsOverrides` that is more reliable as the user can disable overriding options with `enableUserDb = false;`. Users can store their configurations both as dconf keyfiles or as Nix expressions.

This is how the module can be used:
```nix
{
  # With keyfiles
  programs.dconf.profiles.user.databases = lib.singleton (pkgs.dconf-utils.mkDconfDb ./files/dconf);

  # With a Nix expression
  programs.dconf.profiles.user.databases = with lib.dconf; lib.singleton {
    org.gnome.shell = {
      disable-user-extensions = true;
      favorite-apps = [ "firefox.desktop" "thunderbird.desktop" ];
      welcome-dialog-last-shown-version = "999";
    };

    org.gnome.desktop.input-sources = {
      sources = [
        (mkTuple [ "xkb" "en" ])
      ];
      xkb-options = [ "terminate:ctrl_alt_bksp" ];
    };
  };
}
```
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
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.11 Release Notes (or backporting 22.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2211-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [x] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [x] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/189099
base-commit: 0ab419f97ad748a3150183d3e0706e949924de7a
