From: "jbaum98" <jbaum98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vimPlugins: Refactor coc-* plugins and fix coc-go
Date: Fri, 04 Sep 2020 13:52:42 +0000
Message-ID: <96993.rc483629463@nixpkgs.nixlore.dev>
In-Reply-To: <96993.rc483480565@nixpkgs.nixlore.dev>
References: <96993@nixpkgs.nixlore.dev> <96993.rc483480565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96993#discussion_r483629463
X-GitHub-Login: jbaum98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/overrides.nix b/pkgs/misc/vim-plugins/overrides.nix
> @@ -791,4 +595,47 @@ self: super: {
> [...]
> +      "coc-vimtex"
> +      "coc-wxml"
> +      "coc-yaml"
> +      "coc-yank"
> +    ];
> +    nodePackage2VimPackage = name: buildVimPluginFrom2Nix {
> +      pname = name;
> +      inherit (nodePackages.${name}) version;

Oh that's a very good idea.
