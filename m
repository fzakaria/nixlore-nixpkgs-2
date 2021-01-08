From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/redshift: use config file instead of passing parameters, using RFC42
Date: Fri, 08 Jan 2021 01:21:15 +0000
Message-ID: <108739.rc553686812@nixpkgs.nixlore.dev>
In-Reply-To: <108739.patch.8e5f670aa2d7@nixpkgs.nixlore.dev>
References: <108739@nixpkgs.nixlore.dev> <108739.patch.8e5f670aa2d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108739#discussion_r553686812
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/redshift.nix b/nixos/modules/services/x11/redshift.nix
> @@ -91,48 +63,77 @@ in {
> [...]
> +      assertion = (cfg.settings ? ${mainSection}.dawn-time) == (cfg.settings ? ${mainSection}.dusk-time);
> +        message = "Time of dawn and time of dusk must be provided together.";
> +    } ];
> +
> +    services.redshift.settings.manual = mkIf isManual {
> +      lat = mkIf options.location.latitude.isDefined lcfg.latitude;
> +      lon = mkIf options.location.longitude.isDefined lcfg.longitude;
> +    };

Took from: https://github.com/NixOS/nixpkgs/pull/50979
