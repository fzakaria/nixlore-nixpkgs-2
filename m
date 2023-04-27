From: "SpriteOvO" <SpriteOvO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `programs.neovim.configure.customRC` doesn't work in 22.11
Date: Thu, 27 Apr 2023 04:30:29 +0000
Message-ID: <228450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228450
X-GitHub-Login: SpriteOvO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:

1. `/etc/nixos/configuration.nix`

   ```nix
   { config, pkgs, ... }:
   
   {
     imports = [
       ./hardware-configuration.nix
     ];
   
     # stripped unrelated content
   
     environment.systemPackages = with pkgs; [
       neovim
     ];
   
     programs.neovim = {
       enable = true;
       defaultEditor = true;
       configure = {
         customRC = ''
           set nocompatible            " disable compatibility to old-time vi
           set showmatch               " show matching
           set ignorecase              " case insensitive
           set mouse=v                 " middle-click paste with
           set hlsearch                " highlight search
           set incsearch               " incremental search
           set tabstop=4               " number of columns occupied by a tab
           set softtabstop=4           " see multiple spaces as tabstops so <BS> does the right thing
           set expandtab               " converts tabs to white space
           set shiftwidth=4            " width for autoindents
           set autoindent              " indent a new line the same amount as the line just typed
           set number                  " add line numbers
           set wildmode=longest,list   " get bash-like tab completions
           set cc=80                   " set an 80 column border for good coding style
           filetype plugin indent on   " allow auto-indenting depending on file type
           syntax on                   " syntax highlighting
           set mouse=a                 " enable mouse click
           set clipboard=unnamedplus   " using system clipboard
           filetype plugin on
           set cursorline              " highlight current cursorline
           set ttyfast                 " Speed up scrolling in Vim
         '';
       };
     };
   
     # stripped unrelated content
   
     system.stateVersion = "22.11";
   }
   ```
3. `nixos-rebuild switch` (I'm using `root` user)
4. `nvim document`, `customRC` isn't applied, e.g. the line number isn't displayed.

### Notify maintainers

@manveru @rvolosatovs

### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.108, NixOS, 22.11 (Raccoon), 22.11.3935.60c0f762658`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(root): `"nixos-22.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/228450
