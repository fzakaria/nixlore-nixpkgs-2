From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.markdown-preview-nvim: fix node dependencies
Date: Wed, 29 Sep 2021 09:07:17 +0000
Message-ID: <139827.rc718308769@nixpkgs.nixlore.dev>
In-Reply-To: <139827.patch.2d1cfc588248@nixpkgs.nixlore.dev>
References: <139827@nixpkgs.nixlore.dev> <139827.patch.2d1cfc588248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139827#discussion_r718308769
X-GitHub-Login: SuperSandro2000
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

Lets move that to some FHS directory and not create /app.
