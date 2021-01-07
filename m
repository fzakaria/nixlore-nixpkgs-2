From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/redshift: use config file instead of passing parameters
Date: Thu, 07 Jan 2021 03:59:02 +0000
Message-ID: <108625.rc553096123@nixpkgs.nixlore.dev>
In-Reply-To: <108625.patch.36156bab1230@nixpkgs.nixlore.dev>
References: <108625@nixpkgs.nixlore.dev> <108625.patch.36156bab1230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108625#discussion_r553096123
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/redshift.nix b/nixos/modules/services/x11/redshift.nix
> @@ -106,31 +150,51 @@ in {
> [...]
> -            -t ${toString cfg.temperature.day}:${toString cfg.temperature.night} \
> -            -b ${toString cfg.brightness.day}:${toString cfg.brightness.night} \
> -            ${lib.strings.concatStringsSep " " cfg.extraOptions}
> -        '';
> +        ExecStart = "${cfg.package}${cfg.executable} -c ${configFile}";
>          RestartSec = 3;
> -        Restart = "always";
> +        Restart = "on-failure";

This avoids the service to keep restarting in case of an error in config (that may happen for example when setting a wrong `extraConfig` value).
