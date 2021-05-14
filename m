From: "1000101" <1000101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] nixos/dokuwiki: caddy support
Date: Fri, 14 May 2021 17:07:33 +0000
Message-ID: <122883.rc632673233@nixpkgs.nixlore.dev>
In-Reply-To: <122883@nixpkgs.nixlore.dev>
References: <122883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122883#discussion_r632673233
X-GitHub-Login: 1000101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/dokuwiki.nix b/nixos/modules/services/web-apps/dokuwiki.nix
> @@ -43,346 +49,404 @@ let
> [...]
> +          "~ \.php$" = {
> +            extraConfig = ''
>                try_files $uri $uri/ /doku.php;
>                include ${pkgs.nginx}/conf/fastcgi_params;
>                fastcgi_param SCRIPT_FILENAME $document_root$fastcgi_script_name;
>                fastcgi_param REDIRECT_STATUS 200;
>                fastcgi_pass unix:${config.services.phpfpm.pools."dokuwiki-${hostName}".socket};
>                ${lib.optionalString (cfg.nginx.addSSL || cfg.nginx.forceSSL || cfg.nginx.onlySSL || cfg.nginx.enableACME) "fastcgi_param HTTPS on;"}

Have you tried to run the tests manually? Both manual and ofborg/automated tests [fail](https://github.com/NixOS/nixpkgs/pull/122883/checks?check_run_id=2585723073) on [this line](https://github.com/NixOS/nixpkgs/pull/122883/files#diff-d78a3e6cec76117b742088fc23bb436eaf0147c1ca80c718ce878f9f4653ce90R395).
