From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: add defaultMimeTypes option
Date: Sat, 11 Feb 2023 17:58:14 +0000
Message-ID: <209184.rc1103671479@nixpkgs.nixlore.dev>
In-Reply-To: <209184.patch.5eb5d881a49c@nixpkgs.nixlore.dev>
References: <209184@nixpkgs.nixlore.dev> <209184.patch.5eb5d881a49c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209184#discussion_r1103671479
X-GitHub-Login: RaitoBezarius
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

The description seems strange, here's my proposal:
```suggestion
          Default MIME types for NGINX, as MIME types definitions from NGINX are very incomplete,
          we use by default the ones bundled in the mailcap package, used by most of the other Linux distributions.
```
