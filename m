From: "andyrichardson" <andyrichardson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] tmuxPlugins.onedark-theme: fix entrypoint
Date: Mon, 28 Dec 2020 17:01:17 +0000
Message-ID: <107817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107817
X-GitHub-Login: andyrichardson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Currently, the resulting target file `/nix/store/zrv5g7p1sy3b59dasxb9sqmr8c9v5lly-tmuxplugin-onedark-theme-unstable-2020-06-07/share/tmux-plugins/onedark-theme.tmux` doesn't exist.

This is because the tmux file name is incorrect.

Current: `onedark-theme.tmux`

Actual: [`tmux-onedark-theme.tmux`](https://github.com/odedlaz/tmux-onedark-theme/blob/master/tmux-onedark-theme.tmux)

CC @sherubthakur @SuperSandro2000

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
GitHub: https://github.com/NixOS/nixpkgs/pull/107817
base-commit: 4b210ca92afaba35a2f17bbd1db534f33ffa1d9f
