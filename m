From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] caddy: 2.6.2 -> 2.6.3
Date: Thu, 09 Feb 2023 02:34:02 +0000
Message-ID: <215369.rc1100915410@nixpkgs.nixlore.dev>
In-Reply-To: <215369.patch.f5a06f7150d5@nixpkgs.nixlore.dev>
References: <215369@nixpkgs.nixlore.dev> <215369.patch.f5a06f7150d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215369#discussion_r1100915410
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/caddy/default.nix b/nixos/modules/services/web-servers/caddy/default.nix
> @@ -35,7 +35,8 @@ let
>  
>        Caddyfile-formatted = pkgs.runCommand "Caddyfile-formatted" { nativeBuildInputs = [ cfg.package ]; } ''
>          mkdir -p $out
> -        ${cfg.package}/bin/caddy fmt ${Caddyfile}/Caddyfile > $out/Caddyfile
> +        cp --no-preserve=mode ${Caddyfile}/Caddyfile $out/Caddyfile
> +        ${cfg.package}/bin/caddy fmt --overwrite $out/Caddyfile

```suggestion
        caddy fmt --overwrite $out/Caddyfile
```
As caddy is already in nativeBuildInputs.
