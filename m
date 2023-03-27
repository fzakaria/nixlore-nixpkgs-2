From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: first-class PROXY protocol support
Date: Mon, 27 Mar 2023 16:30:12 +0000
Message-ID: <213510.rc1149505298@nixpkgs.nixlore.dev>
In-Reply-To: <213510.rc1149501044@nixpkgs.nixlore.dev>
References: <213510@nixpkgs.nixlore.dev> <213510.rc1149501044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213510#discussion_r1149505298
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -290,24 +290,43 @@ let
> [...]
> -        listenString = { addr, port, ssl, extraParameters ? [], ... }:
> +        listenString = { addr, port, ssl, proxyProtocol ? false, extraParameters ? [], ... }:
>            (if ssl && vhost.http3 then "
>            # UDP listener for **QUIC+HTTP/3
>            listen ${addr}:${toString port} http3 "
>            + optionalString vhost.default "default_server "
>            + optionalString vhost.reuseport "reuseport "
> +          + optionalString proxyProtocol "proxy_protocol "

Yeah, I will fix this PR once yours land in master :P. Thank you for the reminder.
