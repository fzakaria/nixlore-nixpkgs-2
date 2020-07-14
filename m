From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] rust: Fix build flags
Date: Tue, 14 Jul 2020 15:46:57 +0000
Message-ID: <93128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93128
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

:warning: **Caution:** I only tested this against a few packages. Before merging this, we should ensure to not cause even further regressions.

This PR fixes a bug originally described in #91191: if a package has a special `cargoBuildFlags`-declaration, the binaries in `$out` aren't built with those since the artifacts in `target/release` get modified during `checkPhase` which doesn't use `cargoBuildFlags`.

This change copies the artifacts after `buildPhase` into a temporary location, so that the proper binaries get installed into `$out` and `cargo test` can resume the build-process in the `checkPhase`.

cc #91689
Closes #93119
Closes #91191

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
GitHub: https://github.com/NixOS/nixpkgs/pull/93128
base-commit: 821dba740e7240d9df3a56072700cdc6b0f2471f
