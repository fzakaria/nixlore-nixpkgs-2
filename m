From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mediawiki: fix group used when apache2 is used
Date: Wed, 07 Jun 2023 15:39:28 +0000
Message-ID: <236471.rc1221815308@nixpkgs.nixlore.dev>
In-Reply-To: <236471.patch.d3036bb60826@nixpkgs.nixlore.dev>
References: <236471@nixpkgs.nixlore.dev> <236471.patch.d3036bb60826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236471#discussion_r1221815308
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mediawiki.nix b/nixos/modules/services/web-apps/mediawiki.nix
> @@ -8,7 +8,7 @@ let
>    cfg = config.services.mediawiki;
>    fpm = config.services.phpfpm.pools.mediawiki;
>    user = "mediawiki";
> -  group = if cfg.webserver == "apache" then "apache" else "mediawiki";
> +  group = if cfg.webserver == "apache" then config.services.httpd.group else "mediawiki";

This is now the same as it was before https://github.com/NixOS/nixpkgs/pull/227990
