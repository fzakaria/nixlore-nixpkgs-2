From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/neovim: add runtime file to etc/xdg/nvim
Date: Sun, 19 Mar 2023 13:22:32 +0000
Message-ID: <221832.rc1141360308@nixpkgs.nixlore.dev>
In-Reply-To: <221832.rc1141358813@nixpkgs.nixlore.dev>
References: <221832@nixpkgs.nixlore.dev> <221832.rc1141358813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221832#discussion_r1141360308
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

I'm not sure. I'm new to neovim. I put my config files in `runtime.lua.source = ./lua;` and load them in the init file. If the runtimpath is set after `lua require("config")` it can't find my config files.
