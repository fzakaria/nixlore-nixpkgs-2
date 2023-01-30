From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nginx: update recommended gzip settings
Date: Mon, 30 Jan 2023 19:52:35 +0000
Message-ID: <187994.rc1091076611@nixpkgs.nixlore.dev>
In-Reply-To: <187994.patch.d178a1d7a136@nixpkgs.nixlore.dev>
References: <187994@nixpkgs.nixlore.dev> <187994.patch.d178a1d7a136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187994#discussion_r1091076611
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -189,20 +189,12 @@ let
> [...]
> -          text/javascript
> -          text/plain
> -          text/xml;
> +        gzip_static on;
>          gzip_vary on;
> +        gzip_comp_level 5;
> +        gzip_min_length 256;
> +        gzip_proxied expired no-cache no-store private auth;

```suggestion
        # https://docs.nginx.com/nginx/admin-guide/web-server/compression/
        gzip_proxied expired no-cache no-store private auth;
```
