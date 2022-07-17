From: "Technius" <Technius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cairo: upstream fix for macOS Big Sur (or newer) quartz crash
Date: Sun, 17 Jul 2022 08:25:56 +0000
Message-ID: <181815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181815
X-GitHub-Login: Technius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

This adds a patch for two commits from cairo upstream, fixing a crash on macOS Big Sur or
newer that occurs with the Quartz backend. The patch file containing the two
commits was copied from MacPorts.

For the original issue, see:
https://gitlab.freedesktop.org/cairo/cairo/-/issues/420

###### Things done

I manually tested this fix on a GTK 3 application I am trying to patch to get to run on aarch64-darwin (the application in question is `xournalpp`). I can confirm that the cairo patch fixes the crash that occurs on xournalpp.

Here is the flake I used to test with:
Run `nix develop -c xournalpp`
```nix
{
  inputs.flake-utils.url = "github:numtide/flake-utils/v1.0.0";

  outputs = { self, nixpkgs, flake-utils, xournalpp_src }: (
    {
      overlays = {
        default = final: prev: {
          cairo = prev.cairo.overrideAttrs (attrs: {
            patches = attrs.patches ++ [ ./patch-cairo-quartz-surfaces.diff ];
          });
          xournalpp = prev.xournalpp.overrideAttrs (attrs: {
            meta = {};
	    nativeBuildInputs = attrs.nativeBuildInputs ++ [ final.ninja ];
            cmakeFlags = (attrs.cmakeFlags or []) ++ ["-DCMAKE_DISABLE_FIND_PACKAGE_X11=on"];
          }); 
        };
      };
    } //
    (flake-utils.lib.eachDefaultSystem (system:
    let pkgs = import nixpkgs {
      inherit system;
      overlays = [ self.overlays.default ];
    };
    in
    {
      packages = flake-utils.lib.flattenTree {
        xournalpp = pkgs.xournalpp;
        cairo = pkgs.cairo;
        default = pkgs.xournalpp;
      };
      devShells = flake-utils.lib.flattenTree {
        default = pkgs.mkShell {
          nativeBuildInputs = with pkgs; [
            xournalpp hicolor-icon-theme gnome.adwaita-icon-theme
          ];
        };
      };
    }))
  );
}
```
- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.11 Release Notes (or backporting 22.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2211-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/181815
base-commit: ff8e90326fb0a0308d7c4560b871e2236a686507
