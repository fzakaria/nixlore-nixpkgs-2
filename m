From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installing vim plugins results in vim not reading the default configuration file
Date: Mon, 13 Jun 2022 16:33:02 +0000
Message-ID: <177375.c1154138733@nixpkgs.nixlore.dev>
In-Reply-To: <177375@nixpkgs.nixlore.dev>
References: <177375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177375#issuecomment-1154138733
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can see how some people want to have a pure configured neovim and some others want to have a neovim with plugins but not necessarily with a specific config. In this case maybe we should go according to the principle of least surprise, where
```nix
pkgs.neovim.override {
  configure = {
    packages.plugins = with pkgs.vimPlugins; {
      start = [
        nvim-cmp
      ];
      opt = [ ];
    };
  };
}
```
is neovim with plugins but no specific init.vim so loads init.vim, and
 ```nix
pkgs.neovim.override {
  configure = {
    customRc = " # some conf ";
    packages.plugins = with pkgs.vimPlugins; {
      start = [
        nvim-cmp
      ];
      opt = [ ];
    };
  };
}
```
is neovim that uses the specified config, and thus no other.

> wrapRc is exposed at https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/editors/neovim/wrapper.nix so it's possible. home-manager even shows https://github.com/nix-community/home-manager/blob/70824bb5c790b820b189f62f643f795b1d2ade2e/modules/programs/neovim.nix#L417 how to use it. I guess we should document it though.

It's weird how the wrapper takes distinct arguments from `packages` and `customRc` as the documentation https://nixos.org/manual/nixpkgs/stable/#managing-plugins-with-vim-packages says.
