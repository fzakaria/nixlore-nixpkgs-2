From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/etebase-server: replace customIni with more flexible settings
Date: Fri, 26 Mar 2021 16:52:22 +0000
Message-ID: <113918.rc602447819@nixpkgs.nixlore.dev>
In-Reply-To: <113918.patch.290fcdfea8ca@nixpkgs.nixlore.dev>
References: <113918@nixpkgs.nixlore.dev> <113918.patch.290fcdfea8ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113918#discussion_r602447819
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/etebase-server.nix b/nixos/modules/services/misc/etebase-server.nix
> @@ -105,30 +114,27 @@ in
>          };
>        };
>  
> -      customIni = mkOption {
> -        type = with types; nullOr str;
> -        default = null;
> +      extraConfig = mkOption {

It's better to call this `settings` over `extraConfig` in line with <https://github.com/NixOS/rfcs/pull/42>. We are slowly migrating towards that style of module if possible.
