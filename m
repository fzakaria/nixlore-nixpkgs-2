From: "anderslundstedt" <anderslundstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spotifyd: generate TOML config via formats
Date: Fri, 23 Jul 2021 23:11:23 +0000
Message-ID: <126247.rc675905561@nixpkgs.nixlore.dev>
In-Reply-To: <126247.patch.3f0fb7610444@nixpkgs.nixlore.dev>
References: <126247@nixpkgs.nixlore.dev> <126247.patch.3f0fb7610444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126247#discussion_r675905561
X-GitHub-Login: anderslundstedt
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

I get

```
error: undefined variable 'identity' at /home/anders/nixpkgs/nixos/modules/services/audio/spotifyd.nix:11:10
```

Did you mean the below? Everything seems to work correctly for me with the below change.

```suggestion
    else id;
```
