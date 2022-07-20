From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/vrising-server: init
Date: Wed, 20 Jul 2022 14:21:53 +0000
Message-ID: <182206.rc925670585@nixpkgs.nixlore.dev>
In-Reply-To: <182206.patch.123da99814ed@nixpkgs.nixlore.dev>
References: <182206@nixpkgs.nixlore.dev> <182206.patch.123da99814ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182206#discussion_r925670585
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/vrising-server.nix b/nixos/modules/services/games/vrising-server.nix
> @@ -0,0 +1,171 @@
> [...]
> +        ExecStop =
> +          "${pkgs.wine64}/bin/wineserver -k"; # sometimes winedevice processes are left running https://github.com/lutris/lutris/issues/4046
> +        WorkingDirectory = varLibStateDir;
> +        Restart = "no";
> +        StateDirectory = cfg.stateDir;
> +        DynamicUser = true;
> +        TimeoutStopSec =
> +          10; # in case execstop does not kill all winedevice processes

```suggestion
        TimeoutStopSec = 10; # in case execstop does not kill all winedevice processes
```
