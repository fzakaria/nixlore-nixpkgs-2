From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] palemoon: 29.1.1 -> 29.2.0
Date: Tue, 27 Apr 2021 20:08:15 +0000
Message-ID: <120930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120930
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
New version release today, includes security-relevant fixes. (Needs backport)

> - Security issues addressed: CVE-2021-29946 DiD and CVE-2021-23994 DiD .
> - Unified XUL Platform Mozilla Security Patch Summary: 2 DiD, 14 not applicable

Removed some unused dependencies (`[ bzip2 hunspell file libjpeg wget ]`. I'm sure there's more still - maybe `which`, although it'll print alot of `which: command not found` messages during configuration), `nixpkgs-fmt`ed it & did some more cleaning up of the expression.

I removed SDK-related paths and the stdenv override from top-packages, so this partly addresses #117369. The compiler version restrictions from https://developer.palemoon.org/build/linux/ still apply but forcing the compiler like this gave me problems with GL driver loading so I'll just try to keep an eye on the stdenv's GCC version instead.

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
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/120930
base-commit: 3b6d4169602189838ebf938daf49d86506f62e04
