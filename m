From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] buildRustPackage: factor out setting up cargoBuildHook, add maturinBuildHook
Date: Thu, 11 Feb 2021 19:01:03 +0000
Message-ID: <112804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112804
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Convert the build phase of `buildRustPackage` into the `cargoBuildHook` hook. Also add a `maturinBuildHook` and convert the derivations that use `maturin` to `buildPythonPackage` + `cargoSetupHook` + `maturinBuildHook`.

Additional comments:

- `buildRustPackage` has an API change: remove the `target` argument of `buildRustPackage`, the target should always be in sync with the C/C++ compiler that is used.
- Gathering of binaries has moved from `buildPhase` to `installPhase`, this simplifies the hook and orders this functionality logically with the installation logic.

Todo:

- [x] Add documentation (will keep this a draft request until this is done).
- [ ] Read the changes once more to see if I missed something.

Related issues:

- #83614
- #112438

CC @FRidh @Mic92 @adisbladis @DavHau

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
GitHub: https://github.com/NixOS/nixpkgs/pull/112804
base-commit: 888306cd9300e666fb54c6938149be0e59e29dcc
