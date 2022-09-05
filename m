From: "polarmutex" <polarmutex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: neovim wrapper fails to build for some plugins
Date: Mon, 05 Sep 2022 04:35:38 +0000
Message-ID: <189804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189804
X-GitHub-Login: polarmutex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. build wrapped neovim with neogit plugin in the plugin list

### Build log
error: builder for '/nix/store/db9r5s33ir4zjbk8a9x84qkl0l15k285-neovim-master.drv' failed with exit code 1;
       last 8 log lines:
       > Generating remote plugin manifest
       > gitsigns: git not in path. Aborting setup
       > Error detected while processing BufEnter Autocommands for "*":
       > E495: no autocommand file name to substitute for "<afile>"
       > E495: no autocommand file name to substitute for "<afile>"
       > E495: no autocommand file name to substitute for "<afile>"
       > remote/host: generated rplugin manifest: /nix/store/3wswxv8p7pyzxkrhifvm94lgz6xp095d-neovim-master/rplugin.vim
       > Generating rplugin.vim failed!
       For full logs, run 'nix log /nix/store/db9r5s33ir4zjbk8a9x84qkl0l15k285-neovim-master.drv'.

rplugin.vim generation failed for an auto command in the plugin neogit.

not sure where to begin to fix this (it might need fixing in neovim but the changes looks good to me)
happy to look into fixing , but might need some pointers on where to look

### Additional context
neovim commit that breaks this plugin generation: neovim/neovim@64d147b
my neovim repo used to build: https://github.com/polarmutex/neovim-flake
### Notify maintainers
@teto

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
- system: `"x86_64-linux"`
 - host os: `Linux 5.18.19, NixOS, 22.11 (Raccoon), 22.11.20220901.2da64a8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/189804
