From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] asusctl, supergfxctl: init, add nixos modules
Date: Sun, 20 Nov 2022 23:09:49 +0000
Message-ID: <201081.rc1027370647@nixpkgs.nixlore.dev>
In-Reply-To: <201081@nixpkgs.nixlore.dev>
References: <201081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201081#discussion_r1027370647
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/asusctl.nix b/nixos/modules/services/hardware/asusctl.nix
> @@ -0,0 +1,178 @@
> [...]
> +
> +let
> +  cfg = config.services.asusctl;
> +
> +  animeConfigFile = pkgs.writeText "anime.conf" (if cfg.animeConfig == { } then "" else builtins.toJSON cfg.animeConfig);
> +  asusdConfigFile = pkgs.writeText "asusd.conf" (if cfg.asusdConfig == { } then "" else builtins.toJSON cfg.asusdConfig);
> +  auraConfigFile = pkgs.writeText "aura.conf" (if cfg.auraConfig == { } then "" else builtins.toJSON cfg.auraConfig);
> +  profileConfigFile = pkgs.writeText "profile.conf" (if cfg.profileConfig == "" then "" else builtins.toJSON cfg.profileConfig);

```suggestion
  animeConfigFile = pkgs.writeText "anime.conf" (lib.optionalString (cfg.animeConfig != { }) builtins.toJSON cfg.animeConfig);
  asusdConfigFile = pkgs.writeText "asusd.conf" (lib.optionalString (cfg.asusdConfig != { }) builtins.toJSON cfg.asusdConfig);
  auraConfigFile = pkgs.writeText "aura.conf" (lib.optionalString (cfg.auraConfig != { }) builtins.toJSON cfg.auraConfig);
  profileConfigFile = pkgs.writeText "profile.conf" (lib.optionalString (cfg.profileConfig != "") builtins.toJSON cfg.profileConfig);
```
