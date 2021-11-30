From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nginx: fix http3 configuration
Date: Tue, 30 Nov 2021 19:46:16 +0000
Message-ID: <146917.rc759606944@nixpkgs.nixlore.dev>
In-Reply-To: <146917.rc759588678@nixpkgs.nixlore.dev>
References: <146917@nixpkgs.nixlore.dev> <146917.rc759588678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146917#discussion_r759606944
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -254,20 +254,20 @@ let
> [...]
> -          "listen ${addr}:${toString port} "
> -          + optionalString ssl "ssl "
> +          (if ssl && vhost.http3 then "
> +          # UDP listener for **QUIC+HTTP/3
> +          listen ${addr}:${toString port} http3 "
> +          + optionalString vhost.default "default_server "
> +          + optionalString vhost.http3Reuseport "reuseport"
> +          + ";" else "")

error: syntax error, unexpected DOLLAR_CURLY, expecting ';'

       at /home/user/works/src/nixpkgs/nixos/modules/services/web-servers/nginx/default.nix:264:20:

          263|
          264|             listen ${addr}:${toString port} "
             |                    ^
          265|           + optionalString (ssl && vhost.http2) "http2 "
(use '--show-trace' to show detailed location information)
