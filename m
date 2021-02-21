From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] nixos/rngd: Remove module entirely, leave an explanation
Date: Sun, 21 Feb 2021 00:32:02 +0000
Message-ID: <113850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113850
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

@shlevy's [request] on #96092:

> Perhaps we should remove rngd altogether, but this is the only hardware that rngd helps for anyway.
> If someone explicitly enables it presumably they want it for their devices?

TL;DR of the relevant discussions:

- rngd was auto-enabled for devices that the kernel handles on its own anyhow.
- The rngd module had no affordances to work with devices that the kernel doesn't automatically recognise as hardware RNGs, o it couldn't do anything useful for any user.
- We disabled it by default, but the module is still hanging around; it's both technical debt and might mislead users.

[request]: https://github.com/NixOS/nixpkgs/pull/96092#issuecomment-678826635


###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] No NixOS test(s) for this module exist ~~if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))~~
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] ~~Tested execution of all binary files~~ N/A
- [x] ~~Determined the impact on package closure size~~  N/A
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
- [x] Removed uses of `rngd` in modules `hyperv-guest` and `swap`.
- [x] Ensured that relevant documentation is up to date
- [ ] Rebuilding/checking the manual.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/113850
base-commit: fcaa370980fe6433713b85f44da0ac9f7de18c35
