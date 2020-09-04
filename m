From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vimPlugins: Refactor coc-* plugins and fix coc-go
Date: Fri, 04 Sep 2020 08:49:27 +0000
Message-ID: <96993.rc483480565@nixpkgs.nixlore.dev>
In-Reply-To: <96993.patch.c82f8991c0b3@nixpkgs.nixlore.dev>
References: <96993@nixpkgs.nixlore.dev> <96993.patch.c82f8991c0b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96993#discussion_r483480565
X-GitHub-Login: timokau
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

Would it make sense to inherit `meta` (description and license) as well?
