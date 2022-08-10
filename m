From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] peertube: 4.2.1 -> 4.2.2
Date: Wed, 10 Aug 2022 02:47:29 +0000
Message-ID: <184003.rc941959020@nixpkgs.nixlore.dev>
In-Reply-To: <184003.rc941352331@nixpkgs.nixlore.dev>
References: <184003@nixpkgs.nixlore.dev> <184003.rc941352331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184003#discussion_r941959020
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/peertube.nix b/nixos/modules/services/web-apps/peertube.nix
> @@ -411,7 +411,9 @@ in {
>          EOF
>          ln -sf ${cfg.package}/config/default.yaml /var/lib/peertube/config/default.yaml
>          ln -sf ${configFile} /var/lib/peertube/config/production.json
> -        npm start
> +        # Fails start when unable to write cache directory https://github.com/npm/cli/issues/4996
> +        npm cache clean --cache /var/cache/peertube/.npm --force
> +        npm start --cache /var/cache/peertube/.npm

>Remove npm cache clean --force command?

yes, it should work without it
