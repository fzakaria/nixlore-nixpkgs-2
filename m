From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/netdata: add configDir option
Date: Sun, 09 Jan 2022 17:05:30 +0000
Message-ID: <147248.rc780807345@nixpkgs.nixlore.dev>
In-Reply-To: <147248.patch.768d0d6098c6@nixpkgs.nixlore.dev>
References: <147248@nixpkgs.nixlore.dev> <147248.patch.768d0d6098c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147248#discussion_r780807345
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

won't these be store paths, so they will never change?
