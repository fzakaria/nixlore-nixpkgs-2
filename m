From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.nvim-treesitter.grammarToPlugin: init
Date: Thu, 13 Apr 2023 15:42:55 +0000
Message-ID: <225952.rc1165721841@nixpkgs.nixlore.dev>
In-Reply-To: <225952.rc1165174852@nixpkgs.nixlore.dev>
References: <225952@nixpkgs.nixlore.dev> <225952.rc1165174852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225952#discussion_r1165721841
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix b/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix
> @@ -27,6 +27,25 @@ let
> [...]
> +        (lib.removePrefix "tree-sitter-")
> +        (lib.replaceStrings [ "-" ] [ "_" ])
> +      ];
> +    in
> +
> +    runCommand "nvim-treesitter-${name}-grammar" { } ''
> +      mkdir -p $out/parser
> +      ln -s ${grammar}/parser $out/parser/${name}.so

I asked on the nvim-treesitter channel and they answered `.so` is a valid extension on darwin, which looks true:  
https://stackoverflow.com/questions/2339679/what-are-the-differences-between-so-and-dylib-on-macos
it doesn't use .so on windows though but we can ignore that platform I guess. Forget about this advice :)
