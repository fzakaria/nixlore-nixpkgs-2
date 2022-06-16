From: "WhyNotHugo" <WhyNotHugo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installing vim plugins results in vim not reading the default configuration file
Date: Thu, 16 Jun 2022 08:49:03 +0000
Message-ID: <177375.c1157402061@nixpkgs.nixlore.dev>
In-Reply-To: <177375@nixpkgs.nixlore.dev>
References: <177375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177375#issuecomment-1157402061
X-GitHub-Login: WhyNotHugo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> so I think a customRc is generated when adding plugins because of the set packdir / set rtp config. Now we could move these plugins to a XDG_DATA_DIRS path and thus removing the need to add these set packdir ... lines.

They can be placed in `$XDG_DATA_DIRS` but they can also be placed inside inside of the actual `/runtime` directory inside the derivation. Any of both should work.

Keep in mind that either have a `start` and `opt` directory too.

> I would like to change the way to set plugins from:
> 
>    packages.plugins = with pkgs.vimPlugins; {
>      start = [
>        nvim-cmp
>      ];
>      opt = [ ];
> 
> to
> 
>    packages.plugins = with pkgs.vimPlugins; [
>      { plugin =  nvim-cmp; config = ''" viml config"; }
>      { plugin =  diffview-nvim; config = '--lua config"; type = "lua";  opt=true;}
>      ];
> 

I'm not a fan of this approach of "adding snippets of configuration as strings in the nix definition". Why is this better than a regular lua (or vimscript) file? What's the benefit in reinventing how configuration done? Keep in mind that this is another barrier for entry for new users, and, most important: makes sharing a configuration file far harder. My current lua file can be read and understood by anyone, regardless of whether they use nix or not. A config in this style is not so much.

That said, there's no need to for these snippets to be dropped into `config.vim`; they could be dropped into `sysinit.vim`. See `:h sysinit.vim`. It's intended for including configuration that's defined by the system administrator, so it would make sense for nix-defined configuration to be dropped in there. The end result would be that neovim never ignores the user's configuration file, but you can also add snippets of configuration via nix too.

>  I believe the best is to improve the doc with a wrapRc = false; example and explain how it works

Your suggestion is "let's improve the docs on how people can do additional work so that they can restore the default neovim behaviour of loading a configuration file". My suggestion is "let's load the default configuration file by default". The latter definitely has the principle of least surprise, and aligns with upstream a lot better.

I don't think new users should have to struggle with figuring out why neovim installed via nix ignores all configuration. Documenting complexity doesn't reduce complexity: you now have an equally complex system and additional docs that need to be well understood. Documenting surprising behaviour doesn't make it less confusing TBH.

An example would still be useful if the current status quo remains. It's still unclear how `wrapRc` would be applied to this example:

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
}
```
