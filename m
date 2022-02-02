From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] update nextcloud.nix to change log type
Date: Wed, 02 Feb 2022 14:28:37 +0000
Message-ID: <141018.rc797661757@nixpkgs.nixlore.dev>
In-Reply-To: <141018.rc789905241@nixpkgs.nixlore.dev>
References: <141018@nixpkgs.nixlore.dev> <141018.rc789905241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141018#discussion_r797661757
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -605,8 +615,9 @@ in {
>                'datadirectory' => '${cfg.home}/data',
>                'skeletondirectory' => '${cfg.skeletonDirectory}',
>                ${optionalString cfg.caching.apcu "'memcache.local' => '\\OC\\Memcache\\APCu',"}
> -              'log_type' => 'syslog',
> -              'log_level' => '${builtins.toString cfg.logLevel}',
> +              'log_type' => '${cfg.logType}',
> +              ${optionalString cfg.logFile "'logfile' => '${cfg.logFile}',"}

The current change doesn't evaluate. As long as that's still the case, this cannot be merged.
