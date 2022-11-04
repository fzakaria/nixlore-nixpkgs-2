From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vimPlugins.nvim-treesitter: follow up to #198606
Date: Fri, 04 Nov 2022 13:47:58 +0000
Message-ID: <199081.rc1014042678@nixpkgs.nixlore.dev>
In-Reply-To: <199081.rc1014004784@nixpkgs.nixlore.dev>
References: <199081@nixpkgs.nixlore.dev> <199081.rc1014004784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199081#discussion_r1014042678
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix b/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix
> @@ -3,11 +3,26 @@
> [...]
> +          replaced = lib.replaceStrings [ "_" ] [ "-" ] k;
> +        in
> +        map (lib.flip lib.nameValuePair v)
> +          ([ ("tree-sitter-${k}") ] ++ lib.optionals (k != replaced) [
> +            replaced
> +            "tree-sitter-${replaced}"
> +          ]))
> +      generatedDerivations));

yes, for example, ocaml_interface will ads ocaml-interface, tree-sitter-ocaml-interface and tree-sitter-ocaml_interface
