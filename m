From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-exporter-nextcloud: require either tokenFile or passwordFile
Date: Thu, 14 Sep 2023 18:54:24 +0000
Message-ID: <254563.rc1326394654@nixpkgs.nixlore.dev>
In-Reply-To: <254563.rc1326117072@nixpkgs.nixlore.dev>
References: <254563@nixpkgs.nixlore.dev> <254563.rc1326117072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254563#discussion_r1326394654
X-GitHub-Login: raboof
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

hmm, that'd make sense, but username currently has a default value of 'nextcloud-exporter'. That default doesn't make sense anymore if we make the field optional, but removing it might break existing setups.
