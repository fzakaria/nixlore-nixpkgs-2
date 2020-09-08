From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] rust-analyzer: 2020-08-24 -> 2020-09-14 and some clean-up
Date: Tue, 08 Sep 2020 12:39:35 +0000
Message-ID: <97444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97444
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Bump version and do some clean-up.

- `unstable-2020-09-07` requires rustc 1.46.0 to compile but we still have 1.45.2 in master. Patches are introduced for a temporary fix.
- Feature `jemalloc` is removed now, and a new features `mimalloc` is introduced.
- Remove fake rustup in check phase, since we currently test only sub-crate `rust-analyzer`, which doesn't need it anymore.
- Install check works now. Enable it by default.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

r? @danieldk

---
GitHub: https://github.com/NixOS/nixpkgs/pull/97444
base-commit: 5f19b74d135449aebb43c8fe4ca2847b7ea37ef8
