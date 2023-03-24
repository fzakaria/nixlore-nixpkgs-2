From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/i2pd: add options, harden service
Date: Fri, 24 Mar 2023 02:13:53 +0000
Message-ID: <216642.rc1147050590@nixpkgs.nixlore.dev>
In-Reply-To: <216642.patch.d54587e0301d@nixpkgs.nixlore.dev>
References: <216642@nixpkgs.nixlore.dev> <216642.patch.d54587e0301d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216642#discussion_r1147050590
X-GitHub-Login: SuperSandro2000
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

That's a lot and it is blocking right now so a restart of the system and presumable a rebuild switch takes 10m. Why does it take so long? I wouldn't copy this from upstream tbh.
