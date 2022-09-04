From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Dolibarr
Date: Sun, 04 Sep 2022 16:41:39 +0000
Message-ID: <185258.rc962340960@nixpkgs.nixlore.dev>
In-Reply-To: <185258.patch.2f7aa11e634d@nixpkgs.nixlore.dev>
References: <185258@nixpkgs.nixlore.dev> <185258.patch.2f7aa11e634d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185258#discussion_r962340960
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/dolibarr/default.nix b/nixos/modules/services/web-apps/dolibarr/default.nix
> @@ -0,0 +1,237 @@
> [...]
> +            SERVER_NAME = "$http_host";
> +            PHP_VALUE = "upload_max_filesize=5M \\n post_max_size=5M";
> +          };
> +          extraConfig = ''
> +            fastcgi_pass             unix:${config.services.phpfpm.pools.${app}.socket};
> +            fastcgi_index            index.php;
> +            include                  ${pkgs.nginx}/conf/fastcgi_params;
> +            include                  ${pkgs.nginx}/conf/fastcgi.conf;

```suggestion
            include                  ${config.services.nginx.package}/conf/fastcgi_params;
            include                  ${config.services.nginx.package}/conf/fastcgi.conf;
```
