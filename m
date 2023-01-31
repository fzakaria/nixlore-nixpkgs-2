From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: first-class PROXY protocol support
Date: Tue, 31 Jan 2023 21:18:57 +0000
Message-ID: <213510.rc1092491892@nixpkgs.nixlore.dev>
In-Reply-To: <213510.rc1090690548@nixpkgs.nixlore.dev>
References: <213510@nixpkgs.nixlore.dev> <213510.rc1090690548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213510#discussion_r1092491892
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

Yeah, you are right. proxy-connect you usually only want on one listen.
