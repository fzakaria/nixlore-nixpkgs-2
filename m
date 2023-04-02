From: "aorith" <aorith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installing vim plugins results in vim not reading the default configuration file
Date: Sun, 02 Apr 2023 08:56:13 +0000
Message-ID: <177375.c1493270269@nixpkgs.nixlore.dev>
In-Reply-To: <177375@nixpkgs.nixlore.dev>
References: <177375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177375#issuecomment-1493270269
X-GitHub-Login: aorith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm using this to build neovim in a flake avoiding `wrapRc`:

```nix
{
  pkgs,
  nvimCfg,
  neovimPackage ? pkgs.neovim-unwrapped,
}: let
  # https://github.com/NixOS/nixpkgs/blob/b4d8662c4a479b7641d28fe866b018adf8d8f2e1/pkgs/applications/editors/neovim/utils.nix
  neovimConfig = pkgs.neovimUtils.makeNeovimConfig {
    withPython3 = true;
    withRuby = true;
    withNodeJs = true;
    extraPython3Packages = _: [];
    extraLuaPackages = _: [];

    plugins = nvimCfg.vimPlugins;
    customRC = "";
  };

  wrappedNeovim = pkgs.wrapNeovimUnstable neovimPackage (neovimConfig
    // {
      wrapRc = false;
    });
in
  pkgs.writeShellApplication {
    name = "nvim";
    runtimeInputs = nvimCfg.runtimePkgs;
    text = ''
      XDG_CONFIG_HOME="${nvimCfg.nvimHome.outPath}" "${wrappedNeovim}/bin/nvim" "$@"
    '';
  }
```

As of today it works fine, `neovimConfig.wrapperArgs` adds all the command line flags required for the `rtp` paths, etc. Tree-sitter with all grammars loads fine.

`XDG_CONFIG_HOME` points to the result of a derivation that creates what would be the user's home directory but in the nix store, I can create an standard neovim config there with the usual folders: `after`, `lua` ... or use `require` lua calls, also, when needed, use `pkgs.substituteAll` to fix binary paths in the config.

I expect some issues if there is any plugin that makes use of `XDG_CONFIG_HOME`, but I haven't found any yet.

Neovim should have a flag to override this.
Somehow related: https://github.com/neovim/neovim/pull/22128
