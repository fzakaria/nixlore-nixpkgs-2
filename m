From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nginx: update recommended gzip settings
Date: Mon, 30 Jan 2023 19:47:50 +0000
Message-ID: <187994.rc1091072199@nixpkgs.nixlore.dev>
In-Reply-To: <187994.rc1066926785@nixpkgs.nixlore.dev>
References: <187994@nixpkgs.nixlore.dev> <187994.rc1066926785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187994#discussion_r1091072199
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

I doubt that this improves things and it could actually make things worse. The setting is depending on the page size of the OS and that will have memory alignment reasons. I tried to find a resource which explains why changing this would be a good idea and only found guides which just changed the setting with no explanation. 

Since all the other settings make sense to me and are so recommended in nginx docs, I am just going to drop this and then merge it.
