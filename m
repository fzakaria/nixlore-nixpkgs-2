From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/redshift: use config file instead of passing parameters, using RFC42
Date: Thu, 14 Jan 2021 02:37:30 +0000
Message-ID: <108739.c759886533@nixpkgs.nixlore.dev>
In-Reply-To: <108739@nixpkgs.nixlore.dev>
References: <108739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108739#issuecomment-759886533
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as I know, for redshift to work it needs either:
- `{dawn,dusk}-time` set
- `location-provider = geoclue2` and geoclue enabled
- `location-provider = manual` and `manual.{lon,lat}` set

With the current module the user would have a very hard time knowing about this. So I think let's go for these options instead:
- `services.redshift.useGeoclue`, by default `false`. If `true`, enable geoclue, and set `settings.location-provider = "geoclue2"`
- `services.redshift.{dawn,dusk}Time`, both `null` by default. If non-null (with assertion to verify both are set at once) and `useGeoclue` is false (needed only here because `-time` overrides `location-provider`), set the values in `settings.{dawn,dusk}-time`
- `services.redshift.{longitude,latitude}`, both `null` by default. If non-null (with assertion to verify both are set at once), set the values in `settings.manual.{lon,lat}`

Finally, an assertion that checks ensures one of these is true:
- `settings ? {dawn,dusk}-time`
- `settings.location-provider or "" == "geoclue2"`
- `settings.location-provider or "" == "manual" && settings ? manual.{lat,lon}`

If that's not the case, it throws an error, pointing the user to the `useGeoclue`, `{dawn,dusk}Time` and `{longitude,latitude}` options.

Unfortunately we can't easily integrate all this into the `settings` option directly, because we will need to distinguish between options being set and unset, and we don't want `null` to end up in the INI file.

Finally, for backwards compat, if `location.provider` is `"manual"`, we propagate `location.{longitude,latitude}` to `services.redshift.{longitude,latitude}`
