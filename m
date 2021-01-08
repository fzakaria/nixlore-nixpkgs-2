From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/redshift: use config file instead of passing parameters, using RFC42
Date: Fri, 08 Jan 2021 01:21:42 +0000
Message-ID: <108739.rc553686965@nixpkgs.nixlore.dev>
In-Reply-To: <108739.patch.8e5f670aa2d7@nixpkgs.nixlore.dev>
References: <108739@nixpkgs.nixlore.dev> <108739.patch.8e5f670aa2d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108739#discussion_r553686965
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/redshift.nix b/nixos/modules/services/x11/redshift.nix
> @@ -91,48 +63,77 @@ in {
> [...]
> -            -t ${toString cfg.temperature.day}:${toString cfg.temperature.night} \
> -            -b ${toString cfg.brightness.day}:${toString cfg.brightness.night} \
> -            ${lib.strings.concatStringsSep " " cfg.extraOptions}
> +          ${cfg.package}${cfg.executable} -c ${configFile}
>          '';
>          RestartSec = 3;
> -        Restart = "always";
> +        Restart = "on-failure";

Avoid restart loop in case of configuration failure.
