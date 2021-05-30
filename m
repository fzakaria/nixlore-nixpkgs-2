From: "berbiche" <berbiche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] neovim: always generate rplugin.vim
Date: Sun, 30 May 2021 19:45:33 +0000
Message-ID: <124990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124990
X-GitHub-Login: berbiche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

`NVIM_SYSTEM_RPLUGIN_MANIFEST` would point to a file that did not exist if it failed to be created.

This patch creates an empty `rplugin.nvim` if it fails to be created.

Additional context on Home Manager:
<https://github.com/nix-community/home-manager/issues/1789>
```
Error detected while processing function <SNR>17_LoadRemotePlugins:
line    3:
E484: Can't open file /nix/store/r8iw2m8dy18r4gi7xpzxx21j2l243b6m-neovim-0.4.4/rplugin.vim
```
cc: @teto

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Added a release notes entry if the change is major or breaking
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/124990
base-commit: 0882e24b7148e54eca9722c39021590bff47c8c0
