From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/wordpress: Webserver Caddy default SSL support
Date: Fri, 21 Jul 2023 15:47:41 +0000
Message-ID: <195097.rc1270830126@nixpkgs.nixlore.dev>
In-Reply-To: <195097.patch.e553dbf4995c@nixpkgs.nixlore.dev>
References: <195097@nixpkgs.nixlore.dev> <195097.patch.e553dbf4995c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195097#discussion_r1270830126
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/wordpress.nix b/nixos/modules/services/web-apps/wordpress.nix
> @@ -486,7 +486,7 @@ in
>      services.caddy = {
>        enable = true;
>        virtualHosts = mapAttrs' (hostName: cfg: (
> -        nameValuePair "http://${hostName}" {
> +        nameValuePair "${hostName}" {
>            extraConfig = ''
>              root    * /${pkg hostName cfg}/share/wordpress

While we are here there are a couple of extra slashes in the generated config file:
`root * /${pkg hostName cfg}/share/wordpress` should be `root * ${pkg hostName cfg}/share/wordpress`
and
`php_fastcgi unix/${config.services.phpfpm.pools."wordpress-${hostName}".socket}` should be `php_fastcgi unix${config.services.phpfpm.pools."wordpress-${hostName}".socket}`
