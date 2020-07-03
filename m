From: "dfordivam" <dfordivam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] GHC / Haskell packages, wasm cross compilation support
Date: Fri, 03 Jul 2020 11:57:06 +0000
Message-ID: <92168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92168
X-GitHub-Login: dfordivam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
These are needed to building GHC and Haskell packages for wasm target, and are being used by WebGHC.

Except the `STRIP_CMD = :`, all other changes are under the `isWasm` target flag, so should not impact any other target's compilation.

These are fairly small changes, so I clubbed them together in one PR.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/92168
base-commit: dfbda2135c3f8f7b158b7621d9745b94c8a56cf8
