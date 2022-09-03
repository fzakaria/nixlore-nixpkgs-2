From: "firestack" <firestack@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/steam: support adding additional compatibility packages
Date: Sat, 03 Sep 2022 16:52:19 +0000
Message-ID: <189398.rc962180652@nixpkgs.nixlore.dev>
In-Reply-To: <189398.patch.a48746e9cd60@nixpkgs.nixlore.dev>
References: <189398@nixpkgs.nixlore.dev> <189398.patch.a48746e9cd60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189398#discussion_r962180652
X-GitHub-Login: firestack
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/steam.nix b/nixos/modules/programs/steam.nix
> @@ -57,6 +72,16 @@ in {
> [...]
>      ];
> +
> +    # Append the extra compatibility packages to whatever else the env variable was populated with.
> +    # For more information see https://github.com/ValveSoftware/steam-for-linux/issues/6310.
> +    environment.sessionVariables = mkIf (cfg.extraCompatPackages != []) {
> +      STEAM_EXTRA_COMPAT_TOOLS_PATHS = concatStringsSep ":"
> +        (filter (a: !pathExists a)
> +          (map (x: "${x}/bin") cfg.extraCompatPackages));

Related to comment: https://github.com/NixOS/nixpkgs/pull/189398#discussion_r962180579
```suggestion
      STEAM_EXTRA_COMPAT_TOOLS_PATHS = makeBinPath cfg.extraCompatPackages;
```
