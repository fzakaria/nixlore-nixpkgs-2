From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_neovimUtils.grammarToPlugin:_install_tree-sitte?= =?utf-8?q?r_grammars_for_neovim_=E2=80=A6?=
Date: Sat, 10 Jun 2023 17:49:22 +0000
Message-ID: <234993.rc1225489699@nixpkgs.nixlore.dev>
In-Reply-To: <234993.patch.888ff23dfb10@nixpkgs.nixlore.dev>
References: <234993@nixpkgs.nixlore.dev> <234993.patch.888ff23dfb10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234993#discussion_r1225489699
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/utils.nix b/pkgs/applications/editors/neovim/utils.nix
> @@ -193,11 +194,37 @@ let
> [...]
> +
> +        # grammars from tree-sitter.builtGrammars
> +        (lib.removePrefix "tree-sitter-")
> +        (lib.replaceStrings [ "-" ] [ "_" ])
> +      ];
> +    in
> +
> +    runCommand "nvim-treesitter-grammar-${name}"

maybe I should change the name to suffix it with "plugin". I also should call `toVimPlugin` on it
