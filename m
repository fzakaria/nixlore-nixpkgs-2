From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: Allow empty port for listen directive (for unix socket)
Date: Sun, 22 Oct 2023 19:31:09 +0000
Message-ID: <257262.rc1367957939@nixpkgs.nixlore.dev>
In-Reply-To: <257262.rc1349690649@nixpkgs.nixlore.dev>
References: <257262@nixpkgs.nixlore.dev> <257262.rc1349690649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257262#discussion_r1367957939
X-GitHub-Login: SuperSandro2000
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

This should have been at least mentioned in the description. I expect most people to be a bit confused about this now.
