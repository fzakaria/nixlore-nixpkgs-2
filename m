From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vimPlugins.nvim-treesitter: follow up to #198606
Date: Fri, 04 Nov 2022 13:11:38 +0000
Message-ID: <199081.rc1014004784@nixpkgs.nixlore.dev>
In-Reply-To: <199081.patch.56e160ee612b@nixpkgs.nixlore.dev>
References: <199081@nixpkgs.nixlore.dev> <199081.patch.56e160ee612b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199081#discussion_r1014004784
X-GitHub-Login: SuperSandro2000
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

This is generating aliases with - right? Maybe add a really short comment.
