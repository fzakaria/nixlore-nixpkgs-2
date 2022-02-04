From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nginx: fix http3 configuration
Date: Fri, 04 Feb 2022 17:21:04 +0000
Message-ID: <146917.rc799664179@nixpkgs.nixlore.dev>
In-Reply-To: <146917.patch.2aebe58b02a2@nixpkgs.nixlore.dev>
References: <146917@nixpkgs.nixlore.dev> <146917.patch.2aebe58b02a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146917#discussion_r799664179
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -254,20 +254,20 @@ let
> [...]
>          listenString = { addr, port, ssl, extraParameters ? [], ... }:
> -          "listen ${addr}:${toString port} "
> -          + optionalString ssl "ssl "
> +          (if ssl && vhost.http3 then "
> +          # UDP listener for **QUIC+HTTP/3
> +          listen ${addr}:${toString port} http3 "
> +          + optionalString vhost.default "default_server "
> +          + optionalString vhost.http3Reuseport "reuseport"

`reuseport` isn't http3 specific, why don't we enable ability to set `reuseport` for all http protocols?
