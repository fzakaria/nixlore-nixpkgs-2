From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] snipe-it: init at 5.4.3 + module
Date: Tue, 08 Feb 2022 11:11:24 +0000
Message-ID: <158586.rc801517461@nixpkgs.nixlore.dev>
In-Reply-To: <158586.patch.0a1c8aef2531@nixpkgs.nixlore.dev>
References: <158586@nixpkgs.nixlore.dev> <158586.patch.0a1c8aef2531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158586#discussion_r801517461
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/snipe-it.nix b/nixos/modules/services/web-apps/snipe-it.nix
> @@ -0,0 +1,396 @@
> [...]
> +          "/" = {
> +            index = "index.php";
> +            extraConfig = ''try_files $uri $uri/ /index.php?$query_string;'';
> +          };
> +          "~ \.php$" = {
> +            extraConfig = ''
> +              try_files $uri $uri/ /index.php?$query_string;
> +              include ${pkgs.nginx}/conf/fastcgi_params;

```suggestion
              include ${config.services.nginx.package}/conf/fastcgi_params;
```

https://github.com/NixOS/nixpkgs/pull/158592
