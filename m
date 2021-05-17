From: "1000101" <1000101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] nixos/dokuwiki: caddy support
Date: Mon, 17 May 2021 12:56:01 +0000
Message-ID: <122883.rc633505563@nixpkgs.nixlore.dev>
In-Reply-To: <122883.rc632673233@nixpkgs.nixlore.dev>
References: <122883@nixpkgs.nixlore.dev> <122883.rc632673233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122883#discussion_r633505563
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

Hi @onny. Yes, there are tests that need to pass (and be updated if they need to be). It would also be great if you could try it in a live environment (I used to test it on a real VM to test more complex scenarios).

Anyway, to run at least the local tests, you should run `nix-build -A  nixosTests.dokuwiki` from your `nixpkgs` repo or from `nixpkgs` directory when doing `nixpkgs-review wip`.

E.g.:
```
nixpkgs $ nix-review pr 122883
.cache/nixpkgs-review/pr-122883-1$ cd nixpkgs
.cache/nixpkgs-review/pr-122883-1/nixpkgs$ nix-build -A nixosTests.dokuwiki
```
