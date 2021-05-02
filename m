From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] iso-image: Fixes for cross-compilation
Date: Sun, 02 May 2021 00:06:19 +0000
Message-ID: <121450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121450
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~Builds on top of #119974.~~

Now open for merging (and more review?)

###### Motivation for this change

Making it easier to build your own "root of trust" for NixOS on a "foreign" architecture. Mainly, here, you could use the UEFI iso as a starting point with a customized kernel if the default mainline-based kernel doesn't cut the mustard on your fancy hardware.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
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

And:

 - Ran on pretty much all SBCs I have laying around
 - Ran on AArch64 and armv7l.

Note that this doesn't make the iso image necessarily usable and good on its own. There are other changes coming soon to add some required or useful modules in stage-1. Main issues you could face on some platforms is USB not being usable in stage-1, meaning that stage-1 cannot look for stage-2.

See also:

 - #121720

---
GitHub: https://github.com/NixOS/nixpkgs/pull/121450
base-commit: 385dc32fa80130b4506f368dddc748b901213cca
