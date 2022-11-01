From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.nvim-treesitter: add tree sitter grammars
Date: Tue, 01 Nov 2022 22:32:54 +0000
Message-ID: <198606.rc1010963278@nixpkgs.nixlore.dev>
In-Reply-To: <198606.rc1010913743@nixpkgs.nixlore.dev>
References: <198606@nixpkgs.nixlore.dev> <198606.rc1010913743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198606#discussion_r1010963278
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/vim.section.md b/doc/languages-frameworks/vim.section.md
> @@ -170,8 +170,8 @@ of precompiled grammars, you can use `nvim-treesitter.withPlugins` function:
>        start = [
>          (nvim-treesitter.withPlugins (
>            plugins: with plugins; [
> -            tree-sitter-nix
> -            tree-sitter-python
> +            nix
> +            python

it was intended for existing configurations to not change, since the naming schemes are different, maybe we can add aliases to append `tree-sitter` and change `_` to `-` but I don't think it's possible to change the behavior of `nvim-treesitter.withPlugins (_: tree-sitter.allGrammars)`, which is what i was using and what i assume a lot of other people are using as well
