From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ajour: 1.0.0 -> 1.1.0
Date: Fri, 23 Apr 2021 23:55:46 +0000
Message-ID: <120477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120477
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

https://github.com/ajour/ajour/releases/tag/1.0.1
https://github.com/ajour/ajour/releases/tag/1.1.0

I tried enabling the tests, they run them in their CI, but adding `--workspace` to `checkFlags` makes `cargo test` error out.

https://github.com/ajour/ajour/blob/master/.github/workflows/continuous-integration.yml#L59-L66
```
Executing cargoCheckHook
++ cargo test -j 12 --release --target x86_64-unknown-linux-gnu --frozen -- --test-threads=12 --workspace
   Compiling ajour v1.1.0 (/build/source)
    Finished release [optimized] target(s) in 2.01s
     Running target/x86_64-unknown-linux-gnu/release/deps/ajour-202ba8ff35a33fea
error: Unrecognized option: 'workspace'
```
Looking for guidance.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/120477
base-commit: c298ef8855f6ad629da5e09aab36ee673473316c
