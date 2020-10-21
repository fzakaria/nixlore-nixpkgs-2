From: "aquarial" <aquarial@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] redshift-plasma-applet: update patchPhase to fix manual updates
Date: Wed, 21 Oct 2020 18:35:30 +0000
Message-ID: <101271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101271
X-GitHub-Login: aquarial
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Need to patch every `redshift` to `${redshift }/bin/redshift` so
Nix can use the right binary. Current patch misses one.
```
$ man redshift
 -P     Reset existing gamma ramps before applying new color effect.
```
Add `-P` flag to redshiftOneTimeCommand because it doesn't
work on NixOS if it's not there (?). I'm not sure how it works
on Ubuntu like it is.

I tested this with a local override, and it works on NixOS+KDE

###### Motivation for this change

Issue https://github.com/NixOS/nixpkgs/issues/83250 has been a large blocker from me using NixOS more. I finally dove into fix it.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/101271
base-commit: 278d8641c8da8cea2fa506e7a887d887ba38b14c
