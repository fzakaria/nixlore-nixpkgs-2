From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: (n)vim plugins building does not work on unstable
Date: Tue, 16 Nov 2021 08:37:40 +0000
Message-ID: <145980.c970043122@nixpkgs.nixlore.dev>
In-Reply-To: <145980@nixpkgs.nixlore.dev>
References: <145980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/145980#issuecomment-970043122
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fzf-preview: https://github.com/chengzeyi/fzf-preview.vim

None of my expressions are public, because they're in a git repository with private data. But here it is:

```nix
  "fzf-preview" = buildVimPlugin {
    name = "fzf-preview";
    src = fetchgit {
      url = "https://github.com/chengzeyi/fzf-preview.vim";
      rev = "d2a65fa13e044a6e0c8346df0af8ca17dc9f57db";
      sha256 = "1fw338mgn5y2nn6mhvcrgnw2i4ijga798ljpwbmkmfkvvjsb82ij";
    };
    dependencies = with pkgs; [ fzf vimPlugins.fzf-vim ];
  };
```

I checked that my plugins are named correctly and they are.

The error:

```
builder for '/nix/store/5mi6qxrksizwnrvfnypxlsqj8mjx0llw-vim-pack-dir.drv' failed with exit code 1; last 10 log lines:
  unpacking sources
  unpacking source archive /nix/store/irgk3ry0ynqj8nx3v42ry3pcihcl74rk-vim-plugins
  source root is vim-plugins
  patching sources
  configuring
  no configure script, doing nothing
  building
  no Makefile, doing nothing
  installing
  ln: /nix/store/0z4bqi4y3vckw7arfnfs8wp0yzd2mbd9-vim-pack-dir/pack/nixbundle/start/fzf/.: cannot overwrite directory
```

Indicates that there's something wrong with a fzf plugin, yes. But I do nothing fancy with fzf in my configuration:

```shell
$ rg fzf
basePackages.nix
9:  pkgs.fzf

vim/plugins.nix
107:  "fzf-preview" = buildVimPlugin {
108:    name = "fzf-preview";
110:      url = "https://github.com/chengzeyi/fzf-preview.vim";
114:    dependencies = with pkgs; [ fzf vimPlugins.fzf-vim ];

vim/customization.nix
29:    fzf-preview
```
