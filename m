From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] mrustc: init at 0.9
Date: Sat, 20 Feb 2021 19:23:14 +0000
Message-ID: <113817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113817
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is rebased from the excellent work done by @ProgVal in https://github.com/NixOS/nixpkgs/pull/85542, with the hopes that we can merge the underlying mrustc expressions and iterate on them while we sort out the bootstrapping logic.

Functional changes:
* Needs compiler-rt patch for glibc ≥ 2.31

Cleanups:
* Add pre/post hooks for all steps
* Reuse src from main mrustc derivation
* Use strictDeps
* Override make variables with makeflags rather than patches + env vars

The mrustc-bootstrap builds rustc and cargo using mrustc. This is the main
motivator for mrustc and is very finicky so it's important that we
build this regularly and keep it green.

@ProgVal says:
> The initial build of Rust 1.29 (by mrustc) requires 2.5GB in /build
  and 15GB of RAM and takes about 30 minutes on a modern x86 machine.

Can I tell hydra that this build will need a lot of RAM?
Compilation might take several hours on less beefy machines;
I hope Hydra doesn't timeout on this.

###### Motivation for this change

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/113817
base-commit: 96f048e3d07c92f86ba85c17438ca7ba963f090f
