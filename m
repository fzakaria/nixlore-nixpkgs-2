From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/snapper: change timer wantedBy to timers.target & add snapshotOnBoot
Date: Fri, 10 Sep 2021 21:18:58 +0000
Message-ID: <136925.rc706476429@nixpkgs.nixlore.dev>
In-Reply-To: <136925.patch.7001a46766ee@nixpkgs.nixlore.dev>
References: <136925@nixpkgs.nixlore.dev> <136925.patch.7001a46766ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136925#discussion_r706476429
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/snapper.nix b/nixos/modules/services/misc/snapper.nix
> @@ -155,10 +163,25 @@ in
> [...]
>        inherit documentation;
> -      wantedBy = [ "basic.target" ];
> +      wantedBy = [ "timers.target" ];
>        timerConfig.OnBootSec = "10m";
>        timerConfig.OnUnitActiveSec = cfg.cleanupInterval;
>      };
> +
> +    systemd.services.snapper-boot = lib.optionalAttrs cfg.snapshotOnBoot {

If this service is watend by multi-user.targed then no timer is needed
