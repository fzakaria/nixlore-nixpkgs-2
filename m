From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nix-optimise: persist timer
Date: Sun, 21 May 2023 21:55:06 +0000
Message-ID: <232920.rc1199833545@nixpkgs.nixlore.dev>
In-Reply-To: <232920.rc1199785948@nixpkgs.nixlore.dev>
References: <232920@nixpkgs.nixlore.dev> <232920.rc1199785948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232920#discussion_r1199833545
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/nix-optimise.nix b/nixos/modules/services/misc/nix-optimise.nix
> @@ -43,14 +33,19 @@ in
> [...]
>          serviceConfig.ExecStart = "${config.nix.package}/bin/nix-store --optimise";
> -        startAt = optionals cfg.automatic cfg.dates;
> +        startAt = lib.optionals cfg.automatic cfg.dates;
>        };
>  
> +      timers.nix-optimise.timerConfig = {
> +        Persistent = true;
> +        RandomizedDelaySec = 1800;

The default timer setting for this module runs daily and randomizing the exact runtime by 30 minutes prevents trickle down effects. Probably every timer wants this setting in some form otherwise it could create load spikes whenever multiples are run at the same time.
Maybe we can set this to 10 min instead, I don't think that matters to much. Not sure if we want a setting for this, feels more like ~~feature~~ settings creep.
