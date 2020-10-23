From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] wrap neovim but without its configuration file
Date: Fri, 23 Oct 2020 18:40:27 +0000
Message-ID: <101265.rc511074852@nixpkgs.nixlore.dev>
In-Reply-To: <101265.rc509619746@nixpkgs.nixlore.dev>
References: <101265@nixpkgs.nixlore.dev> <101265.rc509619746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101265#discussion_r511074852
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

removed. There may be an issue with people that rely on the generated manifest since currently we wrap it, generate the manifest then rewrap it: have you written that part (IIRC) ? I know how to fix it but I am kinda curious if anyone is relying on this.
