From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/steam: support adding additional compatibility packages
Date: Wed, 28 Sep 2022 11:27:35 +0000
Message-ID: <189398.rc982282595@nixpkgs.nixlore.dev>
In-Reply-To: <189398.patch.a48746e9cd60@nixpkgs.nixlore.dev>
References: <189398@nixpkgs.nixlore.dev> <189398.patch.a48746e9cd60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189398#discussion_r982282595
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/steam.nix b/nixos/modules/programs/steam.nix
> @@ -57,6 +72,14 @@ in {
> [...]
> +
> +    # Append the extra compatibility packages to whatever else the env variable was populated with.
> +    # For more information see https://github.com/ValveSoftware/steam-for-linux/issues/6310#issuecomment-511630263
> +    environment.sessionVariables = mkIf (cfg.extraCompatPackages != []) {
> +      STEAM_EXTRA_COMPAT_TOOLS_PATHS = strings.makeBinPath cfg.extraCompatPackages;
> +    };
> +
> +    environment.systemPackages = [ steam steam.run ] ++ cfg.extraCompatPackages;

Is this necessary?
