From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] maestral: 0.6.4 -> 1.1.0
Date: Sat, 23 May 2020 17:23:30 +0000
Message-ID: <88698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88698
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Maestral has seen a new major version released. In this release the GUI is split off into different packages (the GUI didn't work for me at all in the current nixpkgs version if I enabled the `withGUI` flag). So, I've moved the maestral base package to pythonPackages since it's imported as a library by the GUI versions. The cli-maestral is still available via `toPythonApplication`.

Since the program spawns a daemon it seems to need additions to the `PYTHONPATH` to work (but there is probably a better way I don't know about).

I don't have access to a Mac, so the new `maestral-cocoa` package is not packaged. It should be trivial to include in the same way. The package set attribute is the neutral `maestral-gui` to hide `maestal-qt` and `maestral-cocoa`.

This PR will also fix #87315.

I'm using this branch in my system configuration and it Works For Me (TM).

The commits will be cleaned up before I remove the WIP part.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/88698
base-commit: 838822a2e52d8b217711b7e573c5e347139f02e7
