From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: Allow empty port for listen directive (for unix socket)
Date: Sat, 21 Oct 2023 16:26:28 +0000
Message-ID: <257262.rc1367756062@nixpkgs.nixlore.dev>
In-Reply-To: <257262.rc1349690649@nixpkgs.nixlore.dev>
References: <257262@nixpkgs.nixlore.dev> <257262.rc1349690649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257262#discussion_r1367756062
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/vhost-options.nix b/nixos/modules/services/web-servers/nginx/vhost-options.nix
> @@ -31,12 +31,12 @@ with lib;
> [...]
> +            description = lib.mdDoc "Listen address.";
>            };
>            port = mkOption {
> -            type = port;
> +            type = types.nullOr port;
>              description = lib.mdDoc "Port number.";
> -            default = 80;
> +            default = null;

Hm... I think we can go with the current state and see if we need to adjust this later on.
