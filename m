From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Neovim fails to open file with spaceVim
Date: Wed, 28 Jun 2023 18:49:01 +0000
Message-ID: <240392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/240392
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The team of SpaceVim says that:
> It seems a bug of neovim package in nixos, I can not fix it, there is no file name in v:argv, btw, it use --embed which mean, neovim is running in backgroud, and a gui/tui ui is used. you need to build a native nvim yourself.

Refering to https://github.com/SpaceVim/SpaceVim/issues/4882#issue-1778012305

### Steps To Reproduce
Steps to reproduce the behavior:
1. Use NixOS.
2. run `sudo nixos-rebuild switch --upgrade`
3. run `nix-shell '<nixpkgs>' -A neovim
4. run `nix-shell '<nixpkgs>' -A gnumake
5. install SpaceVim
6. Apply patch https://github.com/SpaceVim/SpaceVim/issues/4845#issuecomment-1516608105
7. run `nvim some_file`

### Expected behavior
For SpaceVim is covered here https://github.com/SpaceVim/SpaceVim/issues/4882#issue-1778012305
For what SpaceVim Expects, check with SpaceVim developer.

### Additional context
Trying to solve an error with SpaceVim. I checked and is no directly with neovim, because the file opens correctly without SpaceVim.

### Notify maintainers
@teto
@linsui
@ivanbrennan
@pacien
@pennae
@thiagokokada
@ck3d
@ncfavier
@dasj

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.35, NixOS, 23.05 (Stoat), 23.05.1353.35130d4b4f0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"nixos-23.05"`
 - channels(user): `"home-manager-23.05.tar.gz, release-23.05.tar.gz-23.05.tar.gz"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/240392
