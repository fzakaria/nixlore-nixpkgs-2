From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] monoid: 2016-07-21 -> 2018-06-03, use python3
Date: Sun, 04 Oct 2020 14:28:04 +0000
Message-ID: <99561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99561
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


###### Motivation for this change

`monoid` is broken, as fontforge doesn't supply python2 bindings anymore.

Also address https://github.com/NixOS/nixpkgs/issues/98475.

###### Things done

Bumped version, applied https://github.com/larsenwork/monoid/pull/233, use `python3Packages.fontforge`.

This needs to be backported to `nixos-20.09`. For `nixos-20.03` see https://github.com/NixOS/nixpkgs/pull/99558.

- [X] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

Also pinging @romildo as the maintainer of the package.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/99561
base-commit: 263690c110127e5557bc7f1d112f43494f0f0942
