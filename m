From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: enable multiple proxyCachePath support
Date: Sun, 26 Mar 2023 16:12:03 +0000
Message-ID: <223085.rc1148588456@nixpkgs.nixlore.dev>
In-Reply-To: <223085.rc1148574001@nixpkgs.nixlore.dev>
References: <223085@nixpkgs.nixlore.dev> <223085.rc1148574001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223085#discussion_r1148588456
X-GitHub-Login: Izorkin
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

This option has been recently introduced. I think that few people have used this feature and you can do without a warning.
