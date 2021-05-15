From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] nixos/dokuwiki: caddy support
Date: Sat, 15 May 2021 14:53:47 +0000
Message-ID: <122883.rc632961806@nixpkgs.nixlore.dev>
In-Reply-To: <122883.rc632673233@nixpkgs.nixlore.dev>
References: <122883@nixpkgs.nixlore.dev> <122883.rc632673233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122883#discussion_r632961806
X-GitHub-Login: onny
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

Thank you for your feedback! I use ``nixpkgs-review wip`` to test the commits. Is there more I can do?
