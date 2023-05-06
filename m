From: "lelgenio" <lelgenio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] steam: fix missing gsettings-schemas dependency
Date: Sat, 06 May 2023 18:22:12 +0000
Message-ID: <230375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230375
X-GitHub-Login: lelgenio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

The latest steam beta release broke because it's fhsenv is missing `gsettings-desktop-schemas`.

Gsettings tries to locate schemas in this order (Simplified):

1. Under `GSETTINGS_SCHEMA_DIR` (This variable is normally not set)
2. Relative to `XDG_DATA_DIRS` (This variable is normally set)
3. Relative to `/usr/share` (The default value of `XDG_DATA_DIRS`, which is currently no searched)

If it searched `/usr/share` it would succeed, but since `XDG_DATA_DIRS` is set and does not contain `/usr/share` it does not.

I originally planned to simply append to `GSETTINGS_SCHEMA_DIR` like this:
```sh
for d in /usr/share/gsettings-schemas/*; do
  export GSETTINGS_SCHEMA_DIR=$GSETTINGS_SCHEMA_DIR:"$d/glib-2.0/schemas/"
done
```
However it seemed like a more general solution to set the default values of `XDG_DATA_DIRS` as a fallback.

`/usr/local/share` is also added to be more consistent with spec, but that path currently cannot be created.

Fixes https://github.com/NixOS/nixpkgs/issues/230246
Related https://github.com/NixOS/nixpkgs/pull/173811
Related https://github.com/NixOS/nixpkgs/pull/161739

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
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/230375
base-commit: 6669ad1efdee8ca4de47fc1b8f88e89991b9196c
