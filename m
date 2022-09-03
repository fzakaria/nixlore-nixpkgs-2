From: "firestack" <firestack@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/steam: support adding additional compatibility packages
Date: Sat, 03 Sep 2022 17:02:42 +0000
Message-ID: <189398.rc962181527@nixpkgs.nixlore.dev>
In-Reply-To: <189398.patch.a48746e9cd60@nixpkgs.nixlore.dev>
References: <189398@nixpkgs.nixlore.dev> <189398.patch.a48746e9cd60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189398#discussion_r962181527
X-GitHub-Login: firestack
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/steam.nix b/nixos/modules/programs/steam.nix
> @@ -57,6 +72,16 @@ in {
>          allowedUDPPorts = [ 27015 ]; # Gameplay traffic
>        })
>      ];
> +
> +    # Append the extra compatibility packages to whatever else the env variable was populated with.
> +    # For more information see https://github.com/ValveSoftware/steam-for-linux/issues/6310.
> +    environment.sessionVariables = mkIf (cfg.extraCompatPackages != []) {

nit: It'd be cool to eventually move this functionality into the steam package wrapper/FHSenv so that it doesn't affect the global environment, but I don't quite understand how steam is packaged/wrapped atm so I can't suggest anything.
