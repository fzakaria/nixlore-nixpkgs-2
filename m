From: "viniciusmuller" <viniciusmuller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: plenary-nvim doesn't build
Date: Sun, 15 Aug 2021 16:03:41 +0000
Message-ID: <134231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/134231
X-GitHub-Login: viniciusmuller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Plenary.nvim doesn't build, thus also breaking most of the neovim lua plugins which depends on it.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Go to the nixpkgs repository
2. Run `nix build ".#vimPlugins.plenary-nvim"

### Expected behavior
plenary.nvim should build.

### Additional context
Error:
```
~/p/nixpkgs ❯❯❯ nix build ".#vimPlugins.plenary-nvim"                                                                                                                                                               
error: builder for '/nix/store/axl3dqaqhwfc6gjqnh44rvwmpwj35j53-lua5.1-plenary.nvim-scm-1.drv' failed with exit code 1;
       last 10 log lines:
       > unpacking source archive /nix/store/jbwlgm4fnb5kalgfhccqx60688lp86my-plenary.nvim-adf9d62
       > source root is plenary.nvim-adf9d62
       > patching sources
       > configuring
       > building
       > installing
       >
       > cp: cannot stat 'lua/plenary/popup.lua': No such file or directory
       >
       > Error: Build error: Failed installing lua/plenary/popup.lua in /nix/store/dqa8ip5nc0g7z2dxccqf0ksfx035w1yz-lua5.1-plenary.nvim-scm-1/plenary.nvim-scm-1-rocks/plenary.nvim/scm-1/lua/plenary/popup.lua: Failed copying lua/plenary/popup.lua to /nix/store/dqa8ip5nc0g7z2dxccqf0ksfx035w1yz-lua5.1-plenary.nvim-scm-1/plenary.nvim-scm-1-rocks/plenary.nvim/scm-1/lua/plenary/popup.lua
       For full logs, run 'nix log /nix/store/axl3dqaqhwfc6gjqnh44rvwmpwj35j53-lua5.1-plenary.nvim-scm-1.drv'.
```
### Notify maintainers

@teto

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.52, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210802_47e96bb`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/134231
