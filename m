From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] wrap neovim but without its configuration file
Date: Tue, 27 Oct 2020 10:27:23 +0000
Message-ID: <101265.rc512573231@nixpkgs.nixlore.dev>
In-Reply-To: <101265.rc509619746@nixpkgs.nixlore.dev>
References: <101265@nixpkgs.nixlore.dev> <101265.rc509619746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101265#discussion_r512573231
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/wrapper.nix b/pkgs/applications/editors/neovim/wrapper.nix
> @@ -13,115 +13,28 @@ neovim:
> [...]
>    symlinkJoin {
>        name = "neovim-${stdenv.lib.getVersion neovim}";
>        # Remove the symlinks created by symlinkJoin which we need to perform
>        # extra actions upon
>        postBuild = ''
> -        rm $out/bin/nvim
> -        makeWrapper ${lib.escapeShellArgs initialMakeWrapperArgs} ${extraMakeWrapperArgs}
> +        # rm $out/bin/nvim

I noticed it broke one plugin I use (https://github.com/brooth/far.vim) so I will fix the code instead.
