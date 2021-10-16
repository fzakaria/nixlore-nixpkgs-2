From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gnudatalanguage: Init at 1.0.0
Date: Sat, 16 Oct 2021 18:02:23 +0000
Message-ID: <107056.rc730294120@nixpkgs.nixlore.dev>
In-Reply-To: <107056.rc724475147@nixpkgs.nixlore.dev>
References: <107056@nixpkgs.nixlore.dev> <107056.rc724475147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107056#discussion_r730294120
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/gnudatalanguage/default.nix b/pkgs/development/interpreters/gnudatalanguage/default.nix
> @@ -0,0 +1,188 @@
> [...]
> +    szipSupport = enableSzip;
> +    inherit szip;
> +  };
> +  netcdf-custom = if netcdf-forced != null
> +  then netcdf-forced
> +  else netcdf.override {
> +    hdf5 = hdf5-custom;
> +  };

> Moving the overriding to `all-packages.nix` gives users the full power to override the dependencies, but all the `enable*` specifications will be lost.
> 
> To keep the `enable*` switches and the full override-ability, we can write another function to do the overriding according to the switches, or use some fix-point-related technologies such as overlays. I'm not sure if such methods would be over-engineering.

I agree that having all of those details inside the expression is better and the current level of engineering is optimal.
