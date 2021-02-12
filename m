From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] pkgsCross.musl32: fix a few basic package
Date: Fri, 12 Feb 2021 20:30:12 +0000
Message-ID: <112939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112939
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A rebase of https://github.com/NixOS/nixpkgs/pull/89471 on current staging, fixing some patches.

Fixes https://github.com/NixOS/nixpkgs/issues/88554 for gcc6 7 8.

cc @wfranzini @matthewbauer  @nagisa @NixOS/exotic-platform-maintainers

Tested by building
```
nix-build . -A pkgsCross.musl32.libsodium -A pkgsCross.musl32.libgcrypt -A pkgsCross.musl32.openssl -A pkgsCross.musl32.audit -A pkgsCross.musl64.openssl -A pkgsCross.musl32.gcc7 -A gcc7
```
###### Motivation for this change

I occasionally use `pkgsCross.musl32`.

Note: I don't fully understand the stackprotector patches, I only rebased them without much thought.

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
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/112939
base-commit: 0667f269fc138184d930d606b2a1dc4e9e6187f7
