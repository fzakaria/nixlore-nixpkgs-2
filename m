From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vimPluginsUpdater: add missing nix-prefetch-git dependency
Date: Fri, 06 Oct 2023 21:46:20 +0000
Message-ID: <259005.rc1349343541@nixpkgs.nixlore.dev>
In-Reply-To: <259005.patch.2e582dbc8afc@nixpkgs.nixlore.dev>
References: <259005@nixpkgs.nixlore.dev> <259005.patch.2e582dbc8afc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259005#discussion_r1349343541
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/updater.nix b/pkgs/applications/editors/vim/plugins/updater.nix
> @@ -38,7 +40,11 @@ buildPythonApplication {
>      cp ${../../../../../maintainers/scripts/pluginupdate.py} $out/lib/pluginupdate.py
>  
>      # wrap python scripts
> -    makeWrapperArgs+=( --prefix PATH : "${lib.makeBinPath [ nix my_neovim ]}" --prefix PYTHONPATH : "$out/lib" )
> +    makeWrapperArgs+=(
> +      --prefix PATH : "${lib.makeBinPath [ nix nurl nix-prefetch-git my_neovim ]}" \
> +      --prefix PYTHONPATH : "$out/lib" \
> +      --prefix NVIM_TREESITTER : "${vimPlugins.nvim-treesitter}" \

I think you can remove this line as the nixpkgs path should be retreived from the parser
```
        common.add_argument(
            "--nixpkgs",
            type=str,
            default=os.getcwd(),
            help="Adjust log level",
        )
```
