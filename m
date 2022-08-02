From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: add option to set fastcgi timeout
Date: Tue, 02 Aug 2022 13:51:51 +0000
Message-ID: <184643.rc935623825@nixpkgs.nixlore.dev>
In-Reply-To: <184643.patch.d93bff7cd2da@nixpkgs.nixlore.dev>
References: <184643@nixpkgs.nixlore.dev> <184643.patch.d93bff7cd2da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184643#discussion_r935623825
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -1032,7 +1040,7 @@ in {
>                fastcgi_pass unix:${fpm.socket};
>                fastcgi_intercept_errors on;
>                fastcgi_request_buffering off;
> -              fastcgi_read_timeout 120s;
> +              fastcgi_read_timeout ${builtins.toString config.services.nextcloud.fastcgiTimeout}s;

```suggestion
              fastcgi_read_timeout ${builtins.toString cfg.fastcgiTimeout}s;
```
