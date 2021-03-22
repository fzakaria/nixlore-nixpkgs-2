From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixUnstable: add util-linuxMinimal to nativeBuildInputs; skip flakey test
Date: Mon, 22 Mar 2021 22:54:06 +0000
Message-ID: <117295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117295
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes an issue in tests where they can fail with `../common.sh: line 92:
unshare: command not found`.

###### Motivation for this change

Similar to https://github.com/NixOS/nixpkgs/pull/114602, but is more in-line with what happens upstream: uses `util-linuxMinimal` rather than `util-linux`, and places it in `buildInputs` rather than `nativeBuildInputs`.

EDIT: Upstream is trending towards moving it into nativeBuildInputs, and we want to see if this unblocks channels, so I moved it to nativeBuildInputs.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/117295
base-commit: 489ca6979e7be9bd09ae12fc895628e13ba046f2
