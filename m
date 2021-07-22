From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql: use postgres 13 for 21.11
Date: Thu, 22 Jul 2021 12:50:19 +0000
Message-ID: <131018.rc674765631@nixpkgs.nixlore.dev>
In-Reply-To: <131018.patch.8f79df1a2b8f@nixpkgs.nixlore.dev>
References: <131018@nixpkgs.nixlore.dev> <131018.patch.8f79df1a2b8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131018#discussion_r674765631
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
> @@ -293,7 +293,8 @@ in
>        # Note: when changing the default, make it conditional on
>        # ‘system.stateVersion’ to maintain compatibility with existing
>        # systems!
> -      mkDefault (if versionAtLeast config.system.stateVersion "20.03" then pkgs.postgresql_11
> +      mkDefault (if versionAtLeast config.system.stateVersion "21.11" then pkgs.postgresql_13
> +            else if versionAtLeast config.system.stateVersion "20.03" then pkgs.postgresql_11

befor 20.03 is deprecated, how about we remove the else if at the bottom as well ?(with 17.09)
