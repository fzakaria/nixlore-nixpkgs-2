From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/neovim: add runtime file to etc/xdg/nvim
Date: Tue, 28 Mar 2023 14:02:59 +0000
Message-ID: <221832.rc1150676059@nixpkgs.nixlore.dev>
In-Reply-To: <221832.rc1141358813@nixpkgs.nixlore.dev>
References: <221832@nixpkgs.nixlore.dev> <221832.rc1141358813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221832#discussion_r1150676059
X-GitHub-Login: linsui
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

> I put 99% of my configuration into a [plugin](https://github.com/ivanbrennan/nixbox/tree/88edbaf5d4587e493b803911171ede9891e94ac4/overlays/vim/ncore-plugin)

This sounds a little strange and doesn't work for me. I use lazy.nvim which takes over the plugin loading and I need to config lazy.nvim when it's loaded. I can add my config to rtp manully but that's also strange.
