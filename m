From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-exporter-nextcloud: require either tokenFile or passwordFile
Date: Thu, 14 Sep 2023 21:09:22 +0000
Message-ID: <254563.rc1326518200@nixpkgs.nixlore.dev>
In-Reply-To: <254563.rc1326117072@nixpkgs.nixlore.dev>
References: <254563@nixpkgs.nixlore.dev> <254563.rc1326117072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254563#discussion_r1326518200
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/nextcloud.nix b/nixos/modules/services/monitoring/prometheus/exporters/nextcloud.nix
> @@ -58,12 +59,13 @@ in
>            --addr ${cfg.listenAddress}:${toString cfg.port} \
>            --timeout ${cfg.timeout} \
>            --server ${cfg.url} \
> -          ${if cfg.tokenFile == "" then ''
> +          ${if cfg.passwordFile != null then ''
>              --username ${cfg.username} \

I guess you're right, maybe marking it in the docs (as "unused with token auth") would be good though
