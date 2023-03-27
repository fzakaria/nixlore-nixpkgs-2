From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nginxQuic: 3be953161026 -> 0af598651e33
Date: Mon, 27 Mar 2023 19:48:57 +0000
Message-ID: <207248.rc1149723057@nixpkgs.nixlore.dev>
In-Reply-To: <207248.rc1149707374@nixpkgs.nixlore.dev>
References: <207248@nixpkgs.nixlore.dev> <207248.rc1149707374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207248#discussion_r1149723057
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -311,9 +311,9 @@ let
> [...]
> -          # UDP listener for **QUIC+HTTP/3
> -          listen ${addr}:${toString port} http3 "
> +          # UDP listener for QUIC transport protocol.
> +          (if ssl && vhost.quic then "
> +          listen ${addr}:${toString port} quic "
>            + optionalString vhost.default "default_server "
>            + optionalString vhost.reuseport "reuseport "
>            + optionalString (extraParameters != []) (concatStringsSep " " extraParameters)

I mean, I don't know what are other parameters compatible with QUIC, but we should probably keep it as it would constrain uselessly the QUIC configuration.
But we should filter out all **known incompatible** parameters.
