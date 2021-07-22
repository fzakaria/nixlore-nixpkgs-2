From: "anderslundstedt" <anderslundstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spotifyd: generate TOML config via formats
Date: Thu, 22 Jul 2021 17:50:05 +0000
Message-ID: <126247.rc675035883@nixpkgs.nixlore.dev>
In-Reply-To: <126247.patch.3f0fb7610444@nixpkgs.nixlore.dev>
References: <126247@nixpkgs.nixlore.dev> <126247.patch.3f0fb7610444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126247#discussion_r675035883
X-GitHub-Login: anderslundstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/spotifyd.nix b/nixos/modules/services/audio/spotifyd.nix
> @@ -4,7 +4,11 @@ with lib;
> [...]
>  let
>    cfg = config.services.spotifyd;
> -  spotifydConf = pkgs.writeText "spotifyd.conf" cfg.config;
> +  toml = pkgs.formats.toml {};
> +  spotifydConf =
> +    if cfg.settings != {}
> +    then toml.generate "spotify.conf" cfg.settings
> +    else lib.trace "Using the stringly typed .config attribute is discouraged. Use the TOML typed .settings attribute instead." (pkgs.writeText "spotifyd.conf" cfg.config);

The warning is now shown when only `services.spotifyd.enable = true;` is set (I do not think it was before, or perhaps I missed it).
