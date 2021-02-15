From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] buildRustPackage: factor out cargoCheckHook and cargoInstallHook
Date: Mon, 15 Feb 2021 11:33:31 +0000
Message-ID: <113193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113193
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Converts the last parts of `buildRustPackage` to hooks. There is two APIs changes:

1. `cargoParallelTestThreads` suggests that this attribute sets the number of threads used during tests, while it is actually a boolean option (use 1 thread or NIX_BUILD_CORES threads). In the hook, this is replaced by a more canonical name `dontUseCargoParallelTests`.
2. `preBuild`/`postBuild` are run outside `pushd`/`popd` in `buildPhase`, to make it possible to hookify the binary/library collection.

Wrt. (2) I went over all derivations that use `buildRustPackage` and `preBuild`/`postBuild`. I could only find a problematic `preBuild` in `wasmer`, which is fixed in this PR.

I also checked `cargoBuildFlags` in all derivations that use them and fixed feature quotations in `diesel-cli` and  `wasmer`.

Related issues:

* #83614
* #112438

Follow-up to:

* #112500
* #112804

CC @FRidh @Mic92

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/113193
base-commit: 41b30ed9a69ebfe4720d4365712697025dc1791d
