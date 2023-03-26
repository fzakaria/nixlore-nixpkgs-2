From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: enable multiple proxyCachePath support
Date: Sun, 26 Mar 2023 16:37:46 +0000
Message-ID: <223085.rc1148592475@nixpkgs.nixlore.dev>
In-Reply-To: <223085.rc1148574001@nixpkgs.nixlore.dev>
References: <223085@nixpkgs.nixlore.dev> <223085.rc1148574001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223085#discussion_r1148592475
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -797,7 +797,7 @@ in
>        };
>  
>        proxyCache = mkOption {
> -        type = types.submodule {
> +        type = types.attrsOf (types.submodule ({ ... }: {

Unfortunately, a lot of people are on unstable, it just mean we can deprecate it faster.
