From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.nvim-treesitter.grammarToPlugin: init
Date: Thu, 13 Apr 2023 13:47:09 +0000
Message-ID: <225952.rc1165548982@nixpkgs.nixlore.dev>
In-Reply-To: <225952.rc1165174852@nixpkgs.nixlore.dev>
References: <225952@nixpkgs.nixlore.dev> <225952.rc1165174852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225952#discussion_r1165548982
X-GitHub-Login: figsoda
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

I think nvim-treesitter just [uses](https://github.com/nvim-treesitter/nvim-treesitter/blob/ba6c55b203748ec099127914d34554a575e051c0/lua/nvim-treesitter/install.lua#L151) `.so` on all platforms, do you know if neovim does the same?
