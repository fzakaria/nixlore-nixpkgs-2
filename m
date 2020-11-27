From: "malob" <malob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] vimPlugins: fix coc-markdownlint and coc-vimlsp
Date: Fri, 27 Nov 2020 20:13:35 +0000
Message-ID: <105174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105174
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

I use Nix to manage my Neovim installation (including plugins) and configuration. In my Neovim setup I use `coc.vim`, and plugins for that ecosystem. I noticed some `coc.nvim` plugins that I use, `coc-markdownlint` and `coc-vimlsp`, that are available in `nixpkgs` where not recognized by `coc.nvim` when installed through Nix.

###### Things done

These plugins were being added to `nixpkgs` using the `vim-plugins-names`\\`update.py` mechanism, as opposed to other `coc.nvim` plugins (that were recognized when installed through Nix) that are added through `nodePackages` and `override.nix` for Vim plugins.

To resolve the issue of the two plugins in question not being recognized, I transitioned them to using the latter mechanism.

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [x] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/105174
base-commit: ec421ca248c4465a0336c3577d2cec7b614a39f7
