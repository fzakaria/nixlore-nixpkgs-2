From: "rollschild" <rollschild@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: coc-nvim (and other plugins in NeoVim) not working after latest update on unstable
Date: Fri, 17 Sep 2021 01:23:31 +0000
Message-ID: <138084.c921377205@nixpkgs.nixlore.dev>
In-Reply-To: <138084@nixpkgs.nixlore.dev>
References: <138084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138084#issuecomment-921377205
X-GitHub-Login: rollschild
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, thanks for your reply. I use a single `configuration.nix` which is pretty nasty and long, but I will try to post something here.

I did simplify the neovim portion of the `configuration.nix` and try to generate some examples. Interestingly/weirdly, I found out that `coc-nvim` cannot co-exist with any other plugins.

This works - meaning there are actions such as `:CocConfig`, which means at least Coc is working
```
with import <nixpkgs> {};
 
neovim.override {
    configure = {
            # Use the default plugin list shipped with nixpkgs
            plug.plugins = with pkgs.vimPlugins; [
               coc-nvim
            ];
    };
}
```
However, coc-nvim would stop working even if there's only one other plugin (actions like `:CocConfig` not found):
```
with import <nixpkgs> {};
 
neovim.override {
    configure = {
            # Use the default plugin list shipped with nixpkgs
            plug.plugins = with pkgs.vimPlugins; [
               coc-nvim
               gruvbox
            ];
    };
}
```
Plus, when doing `:PlugUpdate` it said no plugins found. I don't know if it's normal though because I never updated plugins this way. I always update everything using the `nixos-rebuild` command. So I suspect that there are issues either with `coc-nvim` or with `vim-plug` itself.

Hopefully this makes some sense. Thanks!
