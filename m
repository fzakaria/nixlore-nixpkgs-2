From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-exporter-nextcloud: require either tokenFile or passwordFile
Date: Mon, 11 Sep 2023 14:23:39 +0000
Message-ID: <254563.rc1321637798@nixpkgs.nixlore.dev>
In-Reply-To: <254563.patch.1bf360af285f@nixpkgs.nixlore.dev>
References: <254563@nixpkgs.nixlore.dev> <254563.patch.1bf360af285f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254563#discussion_r1321637798
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/nextcloud.nix b/nixos/modules/services/monitoring/prometheus/exporters/nextcloud.nix
> @@ -58,12 +59,13 @@ in
> [...]
> +          ${if cfg.passwordFile != null then ''
>              --username ${cfg.username} \
>              --password ${escapeShellArg "@${cfg.passwordFile}"} \
> -         '' else ''
> +          '' else (if cfg.tokenFile != null then ''
>              --auth-token ${escapeShellArg "@${cfg.tokenFile}"} \
> -         ''} ${concatStringsSep " \\\n  " cfg.extraFlags}'';
> +          '' else (abort "prometheus-exporter-nextcloud: provide either passwordFile or tokenFile"))} \

i don't think this is the preferred way of implementing this. probably should just use [assertions](https://nixos.org/manual/nixos/stable/#sec-assertions).
