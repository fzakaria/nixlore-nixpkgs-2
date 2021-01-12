From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/redshift: use config file instead of passing parameters, using RFC42
Date: Tue, 12 Jan 2021 22:22:30 +0000
Message-ID: <108739.rc556135163@nixpkgs.nixlore.dev>
In-Reply-To: <108739.rc556067235@nixpkgs.nixlore.dev>
References: <108739@nixpkgs.nixlore.dev> <108739.rc556067235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108739#discussion_r556135163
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

What I am thinking is a check like this:

```nix
manual = mkIf isManual && !((cfg.settings ? ${mainSection}.dawn-time) && (cfg.settings ? ${mainSection}.dusk-time)) { ... }
```

It is quite big, but I think would work. WDYT @Infinisil :thinking: ?
