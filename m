From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: first-class PROXY protocol support
Date: Mon, 30 Jan 2023 14:23:15 +0000
Message-ID: <213510.rc1090690548@nixpkgs.nixlore.dev>
In-Reply-To: <213510.patch.69bb0f94dee2@nixpkgs.nixlore.dev>
References: <213510@nixpkgs.nixlore.dev> <213510.patch.69bb0f94dee2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213510#discussion_r1090690548
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -297,24 +297,43 @@ let
> [...]
>  
>          hostListen =
>            if vhost.forceSSL
>              then filter (x: x.ssl) defaultListen
>              else defaultListen;
>  
> -        listenString = { addr, port, ssl, extraParameters ? [], ... }:
> +        listenString = { addr, port, ssl, proxyProtocol ? false, extraParameters ? [], ... }:

Maybe we should go an approach like https://github.com/SuperSandro2000/nixpkgs/commit/374662311cd1dd01c12d278d69ca7e68124ed56f to make it easier to extend
