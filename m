From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prismlauncher: add support for gamemode + mangohud
Date: Wed, 15 Feb 2023 21:06:52 +0000
Message-ID: <209047.rc1107723225@nixpkgs.nixlore.dev>
In-Reply-To: <209047.patch.637915382bce@nixpkgs.nixlore.dev>
References: <209047@nixpkgs.nixlore.dev> <209047.patch.637915382bce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209047#discussion_r1107723225
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/prismlauncher/default.nix b/pkgs/games/prismlauncher/default.nix
> @@ -51,7 +55,10 @@ stdenv.mkDerivation rec {
>      quazip
>      ghc_filesystem
>      tomlplusplus
> -  ] ++ lib.optional (lib.versionAtLeast qtbase.version "6") qtwayland;
> +  ]
> +  ++ lib.optional (lib.versionAtLeast qtbase.version "6") qtwayland
> +  ++ lib.optional withMangohud mangohud;

MangoHud is only a runtime dependency.

6.x just looks for the vulkan layer configuration and uses the library path defined there.

Though I personally only tested this when using the mangohud module from home-manager.

Make sure that mangohud is added to `XDG_DATA_DIRS`.
See relevant code: https://github.com/PrismLauncher/PrismLauncher/blob/1f0fc61b53898f90936adcb45e5834fee55fd143/launcher/MangoHud.cpp#L52
