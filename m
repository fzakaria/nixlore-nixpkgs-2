From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] macvim: add configuration similar to vim_configurable and neovim
Date: Fri, 24 Jul 2020 01:09:32 +0000
Message-ID: <93733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93733
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
I wanted to stop managing my own plugins as much as possible, I'd rather have Nix just keep them up to date. It also bothered me that vim and neovim supports Nix configuration but MacVim didn't.

To that end, this PR adds configuration to MacVim similar to vim_configurable and neovim. In MacVim's case, it looks like
```nix
macvim.configure {
  customRC = ''
    # Your configuration here
  '';
  packages.myVimPackage = with pkgs.vimPlugins; {
    start = [ youcompleteme fugitive ];
    opt = [ phpCompletion elm-vim ];
  };
}
```
The resulting derivation just wraps the original MacVim rather than rebuilding it.

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [X] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

I didn't update documentation on Vim in the manual because I think MacVim is a rather esoteric package for people to be using and documentation on it doesn't apply to most Nix users.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/93733
base-commit: 046c6a7038998507134981c8a294bb70861484bf
