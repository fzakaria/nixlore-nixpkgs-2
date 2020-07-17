From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] spacevim: init at v1.5.0
Date: Fri, 17 Jul 2020 18:39:32 +0000
Message-ID: <93365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93365
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Spacevim is a fully loaded vim/neovim installation in the spirit
of https://www.spacemacs.org/

It's configured with a TOML file rather than vimscript and includes
a wide array of configuration found at https://spacevim.org/.

I tested this by running:
```bash
 nix-build --no-out-link -E 'with import <nixpkgs> {}; callPackage ./pkgs/applications/editors/spacevim {}'

/nix/store/nbxjak1cll8m1rm90cbkld5qpahx3gb2-spacevim/bin/spacevim
```
###### Motivation for this change

I hate configuring my vim & neovim files with plugins or vimrc files.
I like a very curated & hyper opinionated experience which is what spacevim brings to the table.

It's extremely sensible & has a lot of "layers" for almost anything.
I decided to rename the binary "spacevim" so that it doesn't conflict with other installations of vim.

I will say that at the moment this is one of my first few derivations & it's not _fully_ nix compliant.
I would appreciate help to get it over the finish line.

1. SpaceVim downloads any missing plugins via the specific TOML file to ~/.cache/vimfiles
    I would like to make use of _vimPlugins_ instead

2. It would be better to have users customize the spacevim installation via a nix attrset that gets converted to TOML.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [X] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [X] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/93365
base-commit: 14a7df6cf1de78a560ad03098882ec8e63886d8e
