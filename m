From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.markdown-preview-nvim: fix node dependencies
Date: Wed, 29 Sep 2021 09:21:33 +0000
Message-ID: <139827.rc718320716@nixpkgs.nixlore.dev>
In-Reply-To: <139827.rc718308769@nixpkgs.nixlore.dev>
References: <139827@nixpkgs.nixlore.dev> <139827.rc718308769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139827#discussion_r718320716
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/overrides.nix b/pkgs/misc/vim-plugins/overrides.nix
> @@ -382,6 +383,30 @@ self: super: {
> [...]
> +      (substituteAll {
> +        src = ./markdown-preview-nvim/fix-node-paths.patch;
> +        node = "${nodejs}/bin/node";
> +      })
> +    ];
> +    postInstall = ''
> +      # The node package name is `*-vim` not `*-nvim`.
> +      ln -s ${nodeDep}/lib/node_modules/markdown-preview-vim/node_modules $out/app

You should build it first and see what's the current behavior.
All vimPlugins follows vim's package hierarchy, with special meaning directories like `autoload`, `plugin` and etc directly under `$out`. The FHS prefix is removed in https://github.com/NixOS/nixpkgs/commit/56f823dd5c596ef6374f99a22ca63168ff6f6fb9

`app` is a directory from upstream containing a node package. This `ln` creates `$out/app/node_modules`
