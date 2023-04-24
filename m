From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/traefik: add environmentFiles option
Date: Mon, 24 Apr 2023 19:39:57 +0000
Message-ID: <219602.rc1175709435@nixpkgs.nixlore.dev>
In-Reply-To: <219602.patch.d568766fc751@nixpkgs.nixlore.dev>
References: <219602@nixpkgs.nixlore.dev> <219602.patch.d568766fc751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219602#discussion_r1175709435
X-GitHub-Login: SuperSandro2000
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

```suggestion
    else "/etc/traefik/config.toml";
```
or just /run, nixos is not using /var/run
