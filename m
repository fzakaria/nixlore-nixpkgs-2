From: "ivanbrennan" <ivanbrennan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/neovim: add runtime file to etc/xdg/nvim
Date: Sun, 19 Mar 2023 13:15:50 +0000
Message-ID: <221832.rc1141358813@nixpkgs.nixlore.dev>
In-Reply-To: <221832.patch.b7207a43972d@nixpkgs.nixlore.dev>
References: <221832@nixpkgs.nixlore.dev> <221832.patch.b7207a43972d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221832#discussion_r1141358813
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

What's an example scenario in your config that requires this re-ordering? On the face of it, this seems like a reasonable change, but I've done a fair amount of vim/neovim configuring and don't recall this being an issue. I wonder if your use-case could be solved by using the "after" directories instead?
