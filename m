From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] wrap neovim but without its configuration file
Date: Mon, 26 Oct 2020 20:42:34 +0000
Message-ID: <101265.rc512255307@nixpkgs.nixlore.dev>
In-Reply-To: <101265.rc509619746@nixpkgs.nixlore.dev>
References: <101265@nixpkgs.nixlore.dev> <101265.rc509619746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101265#discussion_r512255307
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

Nope, I am saying this PR may break the manifest generation. I am not very fond of how it currently works to be honest (patching neovim etc) and while it was popular at the start, nowadays with native lua support, it's rarer (maybe deoplete ?). 
My take is to leave it as is and eventually fix it if someone witnesses an issue.
