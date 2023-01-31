From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: first-class PROXY protocol support
Date: Tue, 31 Jan 2023 14:44:53 +0000
Message-ID: <213510.rc1092034919@nixpkgs.nixlore.dev>
In-Reply-To: <213510.rc1090690548@nixpkgs.nixlore.dev>
References: <213510@nixpkgs.nixlore.dev> <213510.rc1090690548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213510#discussion_r1092034919
X-GitHub-Login: RaitoBezarius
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

Hm, but I'm not sure I want to apply extra parameters to all listen directives at the same time. Most of the time, I want some listen to be proxy_protocol and others not.

Adding `proxyProtocol` might be dropped because we can rely on `extraParameters` as you say.
