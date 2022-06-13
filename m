From: "WhyNotHugo" <WhyNotHugo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installing vim plugins results in vim not reading the default configuration file
Date: Mon, 13 Jun 2022 12:07:33 +0000
Message-ID: <177375.c1153833852@nixpkgs.nixlore.dev>
In-Reply-To: <177375@nixpkgs.nixlore.dev>
References: <177375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177375#issuecomment-1153833852
X-GitHub-Login: WhyNotHugo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the meantime, I've figured out an alternative way to install plugins in which `wrapRc` _is not_ tampered as a side-effect:

```nix
{
  description = "Hugo's neovim setup";

  inputs.flake-utils.url = "github:numtide/flake-utils";

  outputs = { self, nixpkgs, flake-utils }:
    flake-utils.lib.eachDefaultSystem
      (system:
        let
          pkgs = import nixpkgs { inherit system; };
          # Add all these things to path when this flake runs:
          paths = pkgs.lib.makeBinPath [
            pkgs.neovim

            pkgs.clang
            pkgs.docker-ls
            pkgs.gopls
            # ...
          ];

          # List of plugins
          pluginList = with pkgs.vimPlugins; [
            nvim-cmp
            cmp-buffer
            cmp-emoji
            # ...
            which-key-nvim
          ];

          # Build a derivation which contains all plugins.
          # This path is later added to $XDG_DATA_DIRS so neovim loads them all.
          plugins = with pkgs.vimPlugins; (
            pkgs.stdenv.mkDerivation
              {
                name = "hugos-neovim-plugins";
                buildCommand = ''
                  mkdir -p $out/nvim/site/pack/plugins/start/
                  ${pkgs.lib.concatMapStringsSep "\n" (path: "ln -s ${path} $out/nvim/site/pack/plugins/start/")  pluginList }
                '';
              }
          );
        in
        {
          # The default package exposed by this flake is just a tiny
          # wrapper around neovim:
          defaultPackage = pkgs.writeShellScriptBin "v" ''
            export PATH=${paths}:$PATH
            export XDG_DATA_DIRS=${plugins.outPath}:$XDG_DATA_DIRS
            nvim "$@"
          '';
        }
      );
}
```

The plugins merely need to be placed in a `XXX/nvim/site/pack/plugins/start/`, and then `XXX` needs to be added to `XDG_DATA_DIRS`.

There is no need to override the configuration file at all.
