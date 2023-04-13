From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.nvim-treesitter.grammarToPlugin: init
Date: Thu, 13 Apr 2023 08:19:08 +0000
Message-ID: <225952.rc1165173418@nixpkgs.nixlore.dev>
In-Reply-To: <225952.patch.9601701f69d3@nixpkgs.nixlore.dev>
References: <225952@nixpkgs.nixlore.dev> <225952.patch.9601701f69d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225952#discussion_r1165173418
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix b/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix
> @@ -27,6 +27,25 @@ let
> [...]
> +
> +        # grammars from tree-sitter.builtGrammars
> +        (lib.removePrefix "tree-sitter-")
> +        (lib.replaceStrings [ "-" ] [ "_" ])
> +      ];
> +    in
> +
> +    runCommand "nvim-treesitter-${name}-grammar" { } ''

I would prefer `runCommand "nvim-treesitter-grammar-${name}" { } ''` but if that breaks some coherency later on let's forget about it
