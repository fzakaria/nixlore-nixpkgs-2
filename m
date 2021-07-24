From: "kmein" <kmein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spotifyd: generate TOML config via formats
Date: Sat, 24 Jul 2021 05:56:27 +0000
Message-ID: <126247.rc675954290@nixpkgs.nixlore.dev>
In-Reply-To: <126247.rc675905561@nixpkgs.nixlore.dev>
References: <126247@nixpkgs.nixlore.dev> <126247.rc675905561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126247#discussion_r675954290
X-GitHub-Login: kmein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/spotifyd.nix b/nixos/modules/services/audio/spotifyd.nix
> @@ -4,7 +4,15 @@ with lib;
> [...]
>  let
>    cfg = config.services.spotifyd;
> -  spotifydConf = pkgs.writeText "spotifyd.conf" cfg.config;
> +  toml = pkgs.formats.toml {};
> +  warnConfig =
> +    if cfg.config != ""
> +    then lib.trace "Using the stringly typed .config attribute is discouraged. Use the TOML typed .settings attribute instead."
> +    else identity;

Yes, of course, sorry.
