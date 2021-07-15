From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-treesitter: document plugins
Date: Thu, 15 Jul 2021 18:52:29 +0000
Message-ID: <130206.rc670725386@nixpkgs.nixlore.dev>
In-Reply-To: <130206.patch.f620722174e7@nixpkgs.nixlore.dev>
References: <130206@nixpkgs.nixlore.dev> <130206.patch.f620722174e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130206#discussion_r670725386
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/vim.section.md b/doc/languages-frameworks/vim.section.md
> @@ -154,6 +154,43 @@ in
> [...]
> +the required tree-sitter grammars at run time with `:TSInstall`. This works
> +poorly on NixOS.  Instead, to install the `nvim-treesitter` plugins with a set
> +of precompiled grammars, you can use `nvim-treesitter.withPlugins` function:
> +
> +```nix
> +{ pkgs, ... }:
> +{
> +  environment.systemPackages = [

I would just write `(pkgs.neovim.override { ... })` here, instead of the full configuration: all those closing parenthesis make this looks more complicated than it really is.
