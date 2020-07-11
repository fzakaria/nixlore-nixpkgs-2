From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/stage-1: fix initrd secrets with custom compressor
Date: Sat, 11 Jul 2020 21:41:53 +0000
Message-ID: <92964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92964
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Makes the initrd secrets appender respect the `boot.initrd.compressor` option, as well as making the initrd reproducible (although I didn't verify reproducibility).

For any compressor other than `gzip`, you must use an absolute path. `xz` works for the main initrd because it is available in stdenv, but will need an absolute path to work with initrd secrets.

Using a absolute path will break cross-compiling because the compressor is needed both at build and run time.

I tested this PR with the `initrd-network-ssh` test that uses initrd secrets (needs #91744 to build successfully).

Fixes #90352

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

cc @S-NA @Mic92

---
GitHub: https://github.com/NixOS/nixpkgs/pull/92964
base-commit: 54d7b36a9ed5704067b6345d4102d87c1e0ae1d0
