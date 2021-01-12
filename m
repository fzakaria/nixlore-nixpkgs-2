From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/redshift: use config file instead of passing parameters, using RFC42
Date: Tue, 12 Jan 2021 21:03:14 +0000
Message-ID: <108739.rc556092969@nixpkgs.nixlore.dev>
In-Reply-To: <108739.rc556067235@nixpkgs.nixlore.dev>
References: <108739@nixpkgs.nixlore.dev> <108739.rc556067235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108739#discussion_r556092969
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/redshift.nix b/nixos/modules/services/x11/redshift.nix
> @@ -88,51 +71,101 @@ in {
> [...]
> +      }
> +    ];
> +
> +    services.redshift.settings = {
> +      ${mainSection}.location-provider = lcfg.provider;
> +      manual = mkIf isManual {
> +        lat = mkIf options.location.latitude.isDefined lcfg.latitude;
> +        lon = mkIf options.location.longitude.isDefined lcfg.longitude;

It is perfectly possible to use `provider = manual` and set `dawn-time` and `dusk-time` instead (this is what I do). Otherwise we need a hack like setting latitude and longitude to 0 just to use `dawn-time` and `dusk-time`.
