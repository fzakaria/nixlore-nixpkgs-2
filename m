From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/netdata: add configDir option
Date: Mon, 10 Jan 2022 09:30:02 +0000
Message-ID: <147248.rc781016230@nixpkgs.nixlore.dev>
In-Reply-To: <147248.rc780807345@nixpkgs.nixlore.dev>
References: <147248@nixpkgs.nixlore.dev> <147248.rc780807345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147248#discussion_r781016230
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/netdata.nix b/nixos/modules/services/monitoring/netdata.nix
> @@ -150,20 +178,27 @@ in {
> [...]
>        environment = {
>          PYTHONPATH = "${cfg.package}/libexec/netdata/python.d/python_modules";
>        } // lib.optionalAttrs (!cfg.enableAnalyticsReporting) {
>          DO_NOT_TRACK = "1";
>        };
> +      restartTriggers = [
> +        config.environment.etc."netdata/netdata.conf".source
> +        config.environment.etc."netdata/conf.d".source

I learned now that `restartTriggers` is a NixOS setting, not a systemd feature. Sorry for the noise!
