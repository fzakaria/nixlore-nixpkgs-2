From: "lunik1" <lunik1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/adguardhome: init
Date: Wed, 28 Apr 2021 01:47:38 +0000
Message-ID: <120568.rc621747735@nixpkgs.nixlore.dev>
In-Reply-To: <120568.rc621731411@nixpkgs.nixlore.dev>
References: <120568@nixpkgs.nixlore.dev> <120568.rc621731411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120568#discussion_r621747735
X-GitHub-Login: lunik1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/adguardhome.nix b/nixos/modules/services/networking/adguardhome.nix
> @@ -0,0 +1,97 @@
> [...]
> +      default = "syslog";
> +      type = nullOr (either path (enum [ "syslog" ]));
> +      description = ''
> +        Path to log file. If null: write to stdout; if 'syslog': write to system log.
> +      '';
> +    };
> +
> +    pidFile = mkOption {

`pidFile` can't be specified in the config file and if it wasn't configurable (e.g. fixed to `/run/AdGuardHome/AdGuardHome.pid`) it would be inconvenient to override. A few other modules (mongodb, bitcoind) do allow `pidFile` to be configured, but I admit I can't think of a use case.

Alternatively, the pid file could be disabled by default and enabled when needed through an `extraArgs` option. Could probably at least remove `verbose` in that case too.
