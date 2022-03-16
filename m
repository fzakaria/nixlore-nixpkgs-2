From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: systemd: split off helper functions into systemd-lib
Date: Wed, 16 Mar 2022 20:11:13 +0000
Message-ID: <164317.rc828405174@nixpkgs.nixlore.dev>
In-Reply-To: <164317.rc828281196@nixpkgs.nixlore.dev>
References: <164317@nixpkgs.nixlore.dev> <164317.rc828281196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164317#discussion_r828405174
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/systemd-lib.nix b/nixos/lib/systemd-lib.nix
> @@ -235,4 +236,205 @@ in rec {
> [...]
> +      '').overrideAttrs (_: {
> +        # The derivation name is different from the script file name
> +        # to keep the script file name short to avoid cluttering logs.
> +        name = "unit-script-${scriptName}";
> +      });
> +    in "${out}/bin/${scriptName}";
> +
> +  unitConfig = { config, options, ... }: {

> See [bobvanderlinden@e5ad5b3](https://github.com/bobvanderlinden/nixpkgs/commit/e5ad5b33604e9cb7bf2c37df179518140db7e430). I'm also very interested in feedback on this one...

I'd try to avoid functions to modules; instead turning the parameters into internal options.
Instead of `${unitType} =`, I'd try to make a generic common module and import it in each "normal" unit type submodule.
I guess this isn't as commonplace as it should be because of https://github.com/NixOS/nixpkgs/pull/156533
