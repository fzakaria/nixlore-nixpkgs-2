From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: add defaultMimeTypes option
Date: Sat, 11 Feb 2023 18:05:52 +0000
Message-ID: <209184.rc1103673243@nixpkgs.nixlore.dev>
In-Reply-To: <209184.rc1103671479@nixpkgs.nixlore.dev>
References: <209184@nixpkgs.nixlore.dev> <209184.rc1103671479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209184#discussion_r1103673243
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -529,6 +527,18 @@ in
> [...]
>  
> +      defaultMimeTypes = mkOption {
> +        type = types.str;
> +        default = "${pkgs.mailcap}/etc/nginx/mime.types";
> +        defaultText = literalExpression "$''{pkgs.mailcap}/etc/nginx/mime.types";
> +        example = literalExpression "$''{pkgs.nginx}/conf/mime.types";
> +        description = lib.mdDoc ''
> +          The mime type definitions included with nginx are very incomplete, so

Fixed.
