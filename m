From: "999eagle" <999eagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/traefik: add environmentFiles option
Date: Tue, 25 Apr 2023 14:07:19 +0000
Message-ID: <219602.rc1176573740@nixpkgs.nixlore.dev>
In-Reply-To: <219602.rc1175709435@nixpkgs.nixlore.dev>
References: <219602@nixpkgs.nixlore.dev> <219602.rc1175709435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219602#discussion_r1176573740
X-GitHub-Login: 999eagle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/traefik.nix b/nixos/modules/services/web-servers/traefik.nix
> @@ -48,6 +48,11 @@ let
>      ''
>    else
>      cfg.staticConfigFile;
> +
> +  finalStaticConfigFile =
> +    if cfg.environmentFiles == []
> +    then staticConfigFile
> +    else "/var/run/traefik/config.toml";

Changed to `/run` so secrets from environment variables aren't leaked to `/etc`.
