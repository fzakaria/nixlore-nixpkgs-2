From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] llvmPackages_{10,11}.compiler-rt: restrict build to current arch
Date: Fri, 19 Mar 2021 11:48:56 +0000
Message-ID: <116833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116833
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Fix `llvmPackages_10.compiler-rt` and `llvmPackages_11.compiler-rt` on `staging-next`.

These packages were broken by #114817 (see https://github.com/NixOS/nixpkgs/pull/114817#issuecomment-802709527).

While I'm here, use `darwinArch` for all compiler-rts, which is a no-op on `x86_64-darwin`.

I assert this change is correct in that nixpkgs only targets a single architecture at once, so building for extra platforms is unnecessary work. The alternative is to remove the `-arch` argument from the cc/bintools wrappers (revert fc0456bed1372ccff51fc6fd578e5d2a09d64534, b26e0bac8dab068e54b0c8ee1bf8fd5fe5683b39 and 8feb949ab540130063d1c57db7244024887c4ed9).

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [x] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/116833
base-commit: 70ed6f5feefba378f910856edfca6bcee4a1ca83
