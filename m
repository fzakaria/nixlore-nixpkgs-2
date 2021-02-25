From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lib.meta: introduce `availableOn` to check package availability on given platform
Date: Thu, 25 Feb 2021 16:37:48 +0000
Message-ID: <114374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114374
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Currently, a pattern `lib.any (lib.meta.platformMatch stdenv.hostPlatform) <some_pkg>.meta.platforms` is used to check whether a optional feature should be enabled by default. But it is incorrect since it doesn't check `meta.badPlatforms`. This made package like `systemd` on riscv linux have `kexectools` enabled, which doesn't support riscv, leading to an failure. (Related #101651)

This PR replace the pattern with a new function `availableOnPlatform` to check both `meta.{platforms,badPlatforms}`.

This PR does **NOT** cause any rebuilds for currently non-broken packages.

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
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/114374
base-commit: 166520812e9127532a64ed1707f2a978d2edcd9b
