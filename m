From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/steam: support adding additional compatibility packages
Date: Tue, 05 Mar 2024 19:11:46 +0000
Message-ID: <189398.rc1513366894@nixpkgs.nixlore.dev>
In-Reply-To: <189398.rc1437993188@nixpkgs.nixlore.dev>
References: <189398@nixpkgs.nixlore.dev> <189398.rc1437993188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189398#discussion_r1513366894
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/steam.nix b/nixos/modules/programs/steam.nix
> @@ -133,6 +150,12 @@ in {
> [...]
>      hardware.steam-hardware.enable = true;
>  
> +    # Append the extra compatibility packages to whatever else the env variable was populated with.
> +    # For more information see https://github.com/ValveSoftware/steam-for-linux/issues/6310#issuecomment-511630263
> +    environment.sessionVariables = mkIf (cfg.extraCompatPackages != []) {
> +      STEAM_EXTRA_COMPAT_TOOLS_PATHS = strings.makeBinPath cfg.extraCompatPackages;
> +    };
> +

i did create https://github.com/NixOS/nixpkgs/pull/293564  as a replacement to  this.
