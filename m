From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/steam: support adding additional compatibility packages
Date: Fri, 02 Sep 2022 15:36:02 +0000
Message-ID: <189398.rc961805387@nixpkgs.nixlore.dev>
In-Reply-To: <189398.patch.a48746e9cd60@nixpkgs.nixlore.dev>
References: <189398@nixpkgs.nixlore.dev> <189398.patch.a48746e9cd60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189398#discussion_r961805387
X-GitHub-Login: Shawn8901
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

```suggestion
        (filter (a: pathExists a)
```
Having the `!` there makes the environment variable be set for pkgs which do not have a bin inside the pkg, which is pretty sure the opposite you are trying to check for, isnt it like that? 
Do you really want to do that check at all? i mean if i read it right from the issue (steam tracker), steam will scan for the .vdf file recursively, and here we are then unnecessarily limiting the given packages to follow a specific structure.
Also i then would not append the `/bin` which gives a complete free packages structure.
e.G a naive approach on packaging the proton-ge-custom repo with unarchiving everything to $out will be filtered out by that expression.

`STEAM_EXTRA_COMPAT_TOOLS_PATHS = concatStringsSep ":" cfg.extraCompatPackages`
does a fine job on my tests.
