From: "gautaz" <gautaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Neovim module: Filetype seems detected by filetype.lua but is not applied
Date: Mon, 08 May 2023 10:12:07 +0000
Message-ID: <230649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230649
X-GitHub-Login: gautaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Bug description

Hello,

This issue is related to https://github.com/neovim/neovim/issues/23522.
The initial analysis of this neovim issue seems to point a `nixpkgs` specific issue.

Here is the description of the original issue:

> I have the following line in my init.lua: `vim.filetype.add({ extension = { nosj = "json" } })`
> So I am expecting neovim to display all files with a .nosj extension as a JSON file.
>
> Currently it does not (at least on my workstation).
> For instance, opening a file named file.nosj and issuing `:echo &filetype` shows nothing (issuing the same command on a file named `file.json` shows `json`).
> 
> But issuing `:lua print(vim.filetype.match({ filename = 'file.nosj' }))` shows `json nil` which is the same result as `:lua print(vim.filetype.match({ filename = 'file.json' }))` so `filetype.lua` seems to detect the extension as expected.

### Steps To Reproduce

Here is the minimal configuration reproducing the issue (issue.lua):

```lua
vim.filetype.add({ extension = { nosj = "json" } })
```

```console
nvim --clean -u issue.lua
:lua print(vim.filetype.match({ filename = 'file.nosj' })) # shows "json nil"
:e file.nosj
:echo &filetype # shows nothing
:e file.json
:echo &filetype # shows "json"
```

### Expected behavior

```console
nvim --clean -u issue.lua
:e file.nosj
:echo &filetype # shows "json"
```

### Screenshots
N/A

### Additional context

See https://github.com/neovim/neovim/issues/23522.

I am willing to debug the issue provided that:
- I am quite new to Nix
- I need directions on how to obtain a Nix derivation using a local repository of Neovim sources.

### Notify maintainers

Identified maintainers:
@rvolosatovs 
@manveru 

Recent contributors:
@Ma27
@doronbehar
@tssm

### Metadata

```console
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.27, NixOS, 23.05 (Stoat), 23.05.20230503.fe591de`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/230649
