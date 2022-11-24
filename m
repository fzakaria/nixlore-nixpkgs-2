From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] asusctl, supergfxctl: init, add nixos modules
Date: Thu, 24 Nov 2022 20:45:54 +0000
Message-ID: <201081.rc1031815308@nixpkgs.nixlore.dev>
In-Reply-To: <201081@nixpkgs.nixlore.dev>
References: <201081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201081#discussion_r1031815308
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/asusctl.nix b/nixos/modules/services/hardware/asusctl.nix
> @@ -5,10 +5,10 @@ with lib;
>  let
>    cfg = config.services.asusctl;
>  
> -  animeConfigFile = pkgs.writeText "anime.conf" (if cfg.animeConfig == { } then "" else builtins.toJSON cfg.animeConfig);
> -  asusdConfigFile = pkgs.writeText "asusd.conf" (if cfg.asusdConfig == { } then "" else builtins.toJSON cfg.asusdConfig);
> -  auraConfigFile = pkgs.writeText "aura.conf" (if cfg.auraConfig == { } then "" else builtins.toJSON cfg.auraConfig);
> -  profileConfigFile = pkgs.writeText "profile.conf" (if cfg.profileConfig == "" then "" else builtins.toJSON cfg.profileConfig);
> +  animeConfigFile = pkgs.writeText "anime.conf" (lib.optionalString (cfg.animeConfig != { }) builtins.toJSON cfg.animeConfig);

This breaks eval now. Should be `(lib.optionalString (condition) (builtins.toJSON cfg.animeConfig))`
