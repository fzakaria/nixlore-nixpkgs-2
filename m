From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nginx: update recommended gzip settings
Date: Wed, 11 Jan 2023 12:46:11 +0000
Message-ID: <187994.rc1066949906@nixpkgs.nixlore.dev>
In-Reply-To: <187994.rc1066926785@nixpkgs.nixlore.dev>
References: <187994@nixpkgs.nixlore.dev> <187994.rc1066926785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187994#discussion_r1066949906
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -189,20 +189,15 @@ let
> [...]
>          gzip_vary on;
> +        gzip_disable "MSIE [1-6]\.";
> +        gzip_http_version 1.1;
> +        gzip_comp_level 5;
> +        gzip_min_length 256;
> +        gzip_proxied expired no-cache no-store private auth;
> +        gzip_types ${lib.concatStringsSep " " compressMimeTypes};
> +        gzip_buffers 32 8k;

This is more or less the default https://nginx.org/en/docs/http/ngx_http_gzip_module.html#gzip_buffers and I would just leave it to nginx to use the auto value
