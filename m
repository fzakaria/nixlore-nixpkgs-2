From: "jecaro" <jecaro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installing vim plugins results in vim not reading the default configuration file
Date: Tue, 26 Jul 2022 07:07:14 +0000
Message-ID: <177375.c1195091884@nixpkgs.nixlore.dev>
In-Reply-To: <177375@nixpkgs.nixlore.dev>
References: <177375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177375#issuecomment-1195091884
X-GitHub-Login: jecaro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran into this issue as well. I wanted to have a neovim installation with a few plugins from nixpkgs. It was a surprise to find out that my config file wasn't used anymore. 

Looking for a workaround

> wrapRc is exposed at https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/editors/neovim/wrapper.nix so it's possible. home-manager even shows https://github.com/nix-community/home-manager/blob/70824bb5c790b820b189f62f643f795b1d2ade2e/modules/programs/neovim.nix#L417 how to use it. I guess we should document it though.

I've been through the code but I couldn't figure out how to use that `wrapRc` parameter in that simple case:

```
pkgs.neovim.override {
  configure = {
    packages.plugins = with pkgs.vimPlugins; {
      start = [
        nvim-cmp
      ];
      opt = [ ];
    };
  };
```

The other idea

> It's possible to escape this by sourcing the user init.vim from the generated /nix/store/...-init.vim.

I'll go that way with

```
pkgs.neovim.override {
  configure = {
    customRC = ''
      source ~/.config/nvim/init.vim
    ''
    packages.plugins = with pkgs.vimPlugins; {
      start = [
        nvim-cmp
      ];
      opt = [ ];
    };
  };
```

Really, there should be an easy and documented way to do this. If the right way to have neovim plugins and still have one own config file is to use that `wrapRc` parameter, that would be very helpful to have that code snippet somewhere visible.
