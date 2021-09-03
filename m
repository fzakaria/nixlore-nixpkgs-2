From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doc: present how to create a vim-plugin overlay
Date: Fri, 03 Sep 2021 10:06:57 +0000
Message-ID: <126633.rc701770159@nixpkgs.nixlore.dev>
In-Reply-To: <126633.patch.800323c0c069@nixpkgs.nixlore.dev>
References: <126633@nixpkgs.nixlore.dev> <126633.patch.800323c0c069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126633#discussion_r701770159
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/vim.section.md b/doc/languages-frameworks/vim.section.md
> @@ -181,6 +181,22 @@ of precompiled grammars, you can use `nvim-treesitter.withPlugins` function:
> [...]
> +with the content of vim-plugin-names be like:
> +```
> +pwntester/octo.nvim
> +```
> +You can reference the generated vim plugins by:
> +```nix
> +myVimPlugins = pkgs.vimPlugins.extend (
> +  (pkgs.callPackage generated.nix {})

It should be
```nix
    (pkgs.callPackage ./generated.nix {
      buildVimPluginFrom2Nix = pkgs.vimUtils.buildVimPluginFrom2Nix;
    })
```
