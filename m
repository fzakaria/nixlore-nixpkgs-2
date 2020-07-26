From: "DieGoldeneEnte" <DieGoldeneEnte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pythonPackages.recommonmark: mark broken
Date: Sun, 26 Jul 2020 13:24:48 +0000
Message-ID: <93916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93916
X-GitHub-Login: DieGoldeneEnte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# recommonmark marked broken (rest of this text is outdated)

###### Motivation for this change
Adds sphinx2, because recommonmark doesn't support sphinx 3 (this fixes #93117).
To add sphinx2 the file `pkgs/development/python-modules/sphinx/2.nix` has been renamed to 1.nix, since it contains sphinx 1.8.5 (which still uses python2).

`altair` is also setup to use sphinx2, otherwise it fails because of multiple sphinx versions.

The second commit updates sphinx2 from 2.3.1 to 2.4.4.

All packages that failed to build did so for unrelated reason.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/93916
base-commit: bb2c199c19d192894bb8d9eef92d2db2890b260d
