From: "firestack" <firestack@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/steam: support adding additional compatibility packages
Date: Sat, 03 Sep 2022 16:51:43 +0000
Message-ID: <189398.rc962180579@nixpkgs.nixlore.dev>
In-Reply-To: <189398.rc961805387@nixpkgs.nixlore.dev>
References: <189398@nixpkgs.nixlore.dev> <189398.rc961805387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189398#discussion_r962180579
X-GitHub-Login: firestack
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/steam.nix b/nixos/modules/programs/steam.nix
> @@ -57,6 +72,16 @@ in {
> [...]
>        })
>      ];
> +
> +    # Append the extra compatibility packages to whatever else the env variable was populated with.
> +    # For more information see https://github.com/ValveSoftware/steam-for-linux/issues/6310.
> +    environment.sessionVariables = mkIf (cfg.extraCompatPackages != []) {
> +      STEAM_EXTRA_COMPAT_TOOLS_PATHS = concatStringsSep ":"
> +        (filter (a: !pathExists a)

It's common to expect that packages conform to FHS, and therefore it should not be the job of the consumer to make sure that the incoming package conforms to FHS.

I believe this pattern is common enough in nixpkgs that there is a library function for this. 
https://nixos.org/manual/nixpkgs/stable/#function-library-lib.strings.makeBinPath
see: https://github.com/NixOS/nixpkgs/pull/189398#discussion_r962180652
