From: "jnsgruk" <jnsgruk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: catppuccin-nvim plugin no longer works
Date: Tue, 21 Feb 2023 11:05:24 +0000
Message-ID: <217490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217490
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yesterday evening I updated my machine (following `nixos-unstable`). It seems that from [this commit](https://github.com/NixOS/nixpkgs/commit/21443c03856213790cda875e78cdbb6ad022c4fd) onward, the `catppuccin-nvim` package is subtly broken.

When I start `vim` with the latest package, I get this:

```
Error detected while processing /home/jon/.config/nvim/init.lua:
E5113: Error while calling lua chunk: Vim:E739: Cannot create directory /nix/store/rk309h1n534s6r957gqnpbhdm20s52k5-vim-pack-dir/pack/myNeovimPackages/start/catppuccin-nvim/
compiled: read-only file system
stack traceback:
        [C]: in function 'mkdir'
        ...es/start/catppuccin-nvim/lua/catppuccin/lib/compiler.lua:52: in function 'compile'
        ...imPackages/start/catppuccin-nvim/lua/catppuccin/init.lua:79: in function 'compile'
        ...imPackages/start/catppuccin-nvim/lua/catppuccin/init.lua:149: in function 'setup'
        /home/jon/.config/nvim/init.lua:1: in main chunk
Press ENTER or type command to continue
```

Using an overlay, I can roll the package back (I'm sure there is a tidier way, but this worked for now!):

```
vimPlugins = prev.vimPlugins // {
      catppuccin-nvim = prev.vimUtils.buildVimPluginFrom2Nix {
        pname = "catppuccin-nvim";
        version = "2023-02-12";

        src = prev.fetchFromGitHub {
          owner = "catppuccin";
          repo = "nvim";
          rev = "8e6a6df14e309c1de7c0868abf2d79227ab8bbac";
          sha256 = "sha256-7mTLL5KnGPqJcwRy0yGaRjZhJVk+08CvwmMnJScVFjE=";
        };
      };
    };
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. Configure `nvim` to use the `catppuccin-nvim` plugin
2. Start `nvim`

### Notify maintainers

Looking at `git blame` the latest edits are by: @figsoda @wlcx @xanderio

### Metadata

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.12, NixOS, 23.05 (Stoat), 23.05.20230219.a1291d0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.2`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/217490
