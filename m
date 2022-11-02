From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncthing: disallow relative paths
Date: Wed, 02 Nov 2022 13:23:45 +0000
Message-ID: <199077.rc1011758848@nixpkgs.nixlore.dev>
In-Reply-To: <199077.rc1011391494@nixpkgs.nixlore.dev>
References: <199077@nixpkgs.nixlore.dev> <199077.rc1011391494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199077#discussion_r1011758848
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/syncthing.nix b/nixos/modules/services/networking/syncthing.nix
> @@ -213,7 +213,7 @@ in {
>  
>              path = mkOption {
>                type = types.str;
> -              default = name;
> +              default = "~/${name}";

Actually, `~` is only `dataDir` by default if using the default `syncthing` user. In general they may be different.

So I amend my proposition: we should set `WorkingDirectory = cfg.dataDir;`.
