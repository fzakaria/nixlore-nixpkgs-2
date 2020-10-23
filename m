From: "aquarial" <aquarial@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] redshift-plasma-applet: add patch for compatibility with redshift 1.12 update
Date: Fri, 23 Oct 2020 14:52:38 +0000
Message-ID: <101471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101471
X-GitHub-Login: aquarial
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No version update. Latest source fixes a very annoying
issue where the widget cannot be turned down lower
https://github.com/NixOS/nixpkgs/issues/83250

Patch every redshift to ${redshift}/bin/redshift and
Patch killall to pkill so it actually kills the right process.

The redshift binary hides behind a python wrapper called
.redshift-wrapp (run `ps e | grep redshift` to find it),
but killall doesn't fix this. Using pkill kills it correctly

Is using `procps` here appropriate?

###### Motivation for this change

This issue: https://github.com/NixOS/nixpkgs/issues/83250

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/101471
base-commit: 3cb412981660d0aa460dda60322578ab1e4daf08
