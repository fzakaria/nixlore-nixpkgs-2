From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] peertube: 4.2.1 -> 4.2.2
Date: Tue, 09 Aug 2022 15:56:22 +0000
Message-ID: <184003.rc941523643@nixpkgs.nixlore.dev>
In-Reply-To: <184003.rc941352331@nixpkgs.nixlore.dev>
References: <184003@nixpkgs.nixlore.dev> <184003.rc941352331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184003#discussion_r941523643
X-GitHub-Login: Izorkin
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

Yes it works.
Remove `npm cache clean --force` command?
