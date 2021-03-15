From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] vimPlugins.fzfWrapper: place the fzf binary in the plugin's bin dir
Date: Mon, 15 Mar 2021 16:17:51 +0000
Message-ID: <116437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116437
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Backporting #115818 to fix the purity of the fzf-vim plugin.
```
$ nix-shell -I nixpkgs=. --pure -p 'with import <nixpkgs> {}; neovim.override { configure.packages.fzf.start = with vimPlugins; [fzf-vim]; }' --run 'nvim +Files'
fzf executable not found. Download binary? (y/n)
```
cherry picked from commit 34cf38fca446c67002bcdb72444ebfc4afee5526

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

cc @teto @jonringer

---
GitHub: https://github.com/NixOS/nixpkgs/pull/116437
base-commit: ebb0aefe503a4103cec9aad475b5f4371c827198
