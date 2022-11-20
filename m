From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/steam: support adding additional compatibility packages
Date: Sun, 20 Nov 2022 15:11:34 +0000
Message-ID: <189398.rc1027305850@nixpkgs.nixlore.dev>
In-Reply-To: <189398.rc982282595@nixpkgs.nixlore.dev>
References: <189398@nixpkgs.nixlore.dev> <189398.rc982282595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189398#discussion_r1027305850
X-GitHub-Login: Shawn8901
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

I did update my module override to that quite some time ago, and this is indeed not necessary to get steam pick up the declared proton package, to on my opinion that can be removed safely. 

@romatthe what do you think? 

as far as i see thats the only comment open to prevent this from getting progressing, or am i wrong?
