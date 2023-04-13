From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.nvim-treesitter.grammarToPlugin: init
Date: Thu, 13 Apr 2023 08:20:20 +0000
Message-ID: <225952.rc1165174852@nixpkgs.nixlore.dev>
In-Reply-To: <225952.patch.9601701f69d3@nixpkgs.nixlore.dev>
References: <225952@nixpkgs.nixlore.dev> <225952.patch.9601701f69d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225952#discussion_r1165174852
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

the .so will work on linux only. wouldn't something like `${stdenv.hostPlatform.extensions.sharedLibrary}` be better ?
