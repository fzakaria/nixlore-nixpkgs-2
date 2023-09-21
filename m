From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/system-path: convert environment.systemPackages to an attrset
Date: Thu, 21 Sep 2023 22:04:38 +0000
Message-ID: <255086.rc1333644503@nixpkgs.nixlore.dev>
In-Reply-To: <255086.patch.4c10a51fd2bd@nixpkgs.nixlore.dev>
References: <255086@nixpkgs.nixlore.dev> <255086.patch.4c10a51fd2bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255086#discussion_r1333644503
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/system-path.nix b/nixos/modules/config/system-path.nix
> @@ -7,6 +7,118 @@ with lib;
> [...]
> +  packagesType =
> +    let
> +      inherit (lib) types;
> +
> +      outputsFor = drv:
> +        if drv.outputSpecified or false
> +        then [ drv.outputName ]
> +        else ((drv.meta or {}).outputsToInstall or [ (drv.outputName or "out") ]);

The same logic is in `pkgs.buildEnv`: https://github.com/NixOS/nixpkgs/blob/670182de729294664672addedf6ecef2095037c5/pkgs/build-support/buildenv/default.nix#L60-L70

Would be good to deduplicate this, probably into its own function in `lib.derivations.*`
