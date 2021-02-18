From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fetchgit: install git LFS with --local
Date: Thu, 18 Feb 2021 11:26:17 +0000
Message-ID: <113580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113580
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
nix-builders run with GIT_CONFIG_NOSYSTEM (#63774) and `git lfs install` fails. The approach taken in PR #105998 sets `HOME=$TMPDIR` to make it work. However, `git lfs install` [supports](https://github.com/git-lfs/git-lfs/blob/main/docs/man/git-lfs-install.1.ronn) a `--local` flag to set itself up in the local repository's git config. I believe this would be cleaner than the current approach. Furthermore, `nix-prefetch-git` lacks the git-lfs dependence and does not publicly document the command line switch `--fetch-lfs`.

Note: I suspect this PR could cause `git-lfs` files in submodules not be fetched, so it may still need minor refinement.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/113580
base-commit: 86340c737053d97e476b1fc96901058494222a63
