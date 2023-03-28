From: "ivanbrennan" <ivanbrennan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/neovim: add runtime file to etc/xdg/nvim
Date: Tue, 28 Mar 2023 13:41:44 +0000
Message-ID: <221832.rc1150634137@nixpkgs.nixlore.dev>
In-Reply-To: <221832.rc1141358813@nixpkgs.nixlore.dev>
References: <221832@nixpkgs.nixlore.dev> <221832.rc1141358813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221832#discussion_r1150634137
X-GitHub-Login: ivanbrennan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/neovim.nix b/nixos/modules/programs/neovim.nix
> @@ -169,9 +169,9 @@ in {
> [...]
>        configure = cfg.configure // {
>  
> -        customRC = (cfg.configure.customRC or "") + ''
> -          set runtimepath^=${runtime}/etc
> -        '';
> +        customRC = ''
> +          set runtimepath^=${runtime}
> +        '' + (cfg.configure.customRC or "");

I'm hesitant to weigh on on this change because I've taken a different approach in my config, but I don't know whether one approach is preferred over the other.

I put 99% of my configuration into a [plugin](https://github.com/ivanbrennan/nixbox/tree/88edbaf5d4587e493b803911171ede9891e94ac4/overlays/vim/ncore-plugin) (with [nix derivation](https://github.com/ivanbrennan/nixbox/blob/88edbaf5d4587e493b803911171ede9891e94ac4/overlays/vim/plugins.nix#L19-L22)), and configure my neovim package to [include that plugin](https://github.com/ivanbrennan/nixbox/blob/88edbaf5d4587e493b803911171ede9891e94ac4/overlays/vim/default.nix#L59). There are a few (very few) pieces of config that need to be sourced before plugins are loaded, so I put those into my [init.vim](https://github.com/ivanbrennan/nixbox/blob/88edbaf5d4587e493b803911171ede9891e94ac4/overlays/vim/init.vim).
