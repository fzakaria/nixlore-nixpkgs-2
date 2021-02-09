From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] buildRustPackage: factor out setting up .cargo/config to cargoSetupHook
Date: Tue, 09 Feb 2021 10:47:22 +0000
Message-ID: <112500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112500
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Factor out setting up .cargo/config from `buildRustPackage` to a new `cargoSetupHook`. This makes it possible to reuse this functionality as a hook in derivations that do not use `buildRustPackage`.

As an example, the second commit uses `cargoSetupHook` in the `tokenizers` Python package.

Since I am not very familiar with hooks, I have first attempted to make a hook for setting up `.cargo/config`. I can later also try to make other hooks, such as `cargoBuild`.

CC @FRidh @Mic92

Built some Rust packages to check if there are any regressions.

Related issues:
- https://github.com/NixOS/nixpkgs/issues/83614
- https://github.com/NixOS/nixpkgs/issues/112438
- https://github.com/NixOS/nixpkgs/pull/112402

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
GitHub: https://github.com/NixOS/nixpkgs/pull/112500
base-commit: fd96ee6e9d0357a40fdfcae9419aeeb7c371c6f0
