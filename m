From: "nomeata" <nomeata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/mediawiki: make apache2 optional
Date: Wed, 07 Jun 2023 12:35:14 +0000
Message-ID: <227990.rc1221515761@nixpkgs.nixlore.dev>
In-Reply-To: <227990.patch.077e950f7a6b@nixpkgs.nixlore.dev>
References: <227990@nixpkgs.nixlore.dev> <227990.patch.077e950f7a6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227990#discussion_r1221515761
X-GitHub-Login: nomeata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mediawiki.nix b/nixos/modules/services/web-apps/mediawiki.nix
> @@ -8,7 +8,8 @@ let
>    cfg = config.services.mediawiki;
>    fpm = config.services.phpfpm.pools.mediawiki;
>    user = "mediawiki";
> -  group = config.services.httpd.group;
> +  group = if cfg.webserver == "apache" then "apache" else "mediawiki";

@Mic92, this didn’t work in my system, as https://nixos.org/manual/nixos/stable/options.html#opt-services.httpd.group defaults to `wwwrun`, not `apache`. Should this not refer to `cfg.httpd.group` instead of hardcoding `apache`?
