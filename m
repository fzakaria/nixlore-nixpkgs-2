From: "one-d-wide" <one-d-wide@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/i2pd: add options, harden service
Date: Fri, 24 Mar 2023 17:57:55 +0000
Message-ID: <216642.rc1147905361@nixpkgs.nixlore.dev>
In-Reply-To: <216642.rc1147050590@nixpkgs.nixlore.dev>
References: <216642@nixpkgs.nixlore.dev> <216642.rc1147050590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216642#discussion_r1147905361
X-GitHub-Login: one-d-wide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/i2pd.nix b/nixos/modules/services/networking/i2pd.nix
> @@ -698,8 +781,39 @@ in
> [...]
>          WorkingDirectory = homeDir;
> -        Restart = "on-abort";
>          ExecStart = "${cfg.package}/bin/i2pd ${i2pdFlags}";
> +        ## Auto restart
> +        Restart = if cfg.autoRestart then "on-failure" else "no";
> +        ## Graceful shutdown
> +        KillSignal = if cfg.gracefulShutdown then "SIGINT" else "SIGTERM";
> +        TimeoutStopSec = if cfg.gracefulShutdown then "10m" else "30s";

This behavior is featured by i2p protocol itself and is disabled here by default with warning in option's description.
