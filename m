From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.timescaledb: 2.1.1 -> 2.2.0
Date: Wed, 14 Apr 2021 11:58:56 +0000
Message-ID: <119388.rc613182465@nixpkgs.nixlore.dev>
In-Reply-To: <119388.patch.f076e44d44e0@nixpkgs.nixlore.dev>
References: <119388@nixpkgs.nixlore.dev> <119388.patch.f076e44d44e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119388#discussion_r613182465
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/timescaledb.nix b/pkgs/servers/sql/postgresql/ext/timescaledb.nix
> @@ -17,11 +17,11 @@ stdenv.mkDerivation rec {
> [...]
>  
> -  # -DWARNINGS_AS_ERRORS=OFF to be removed once https://github.com/timescale/timescaledb/issues/2770 is fixed in upstream
> -  cmakeFlags = [ "-DSEND_TELEMETRY_DEFAULT=OFF" "-DREGRESS_CHECKS=OFF" "-DWARNINGS_AS_ERRORS=OFF" ];
> +  cmakeFlags = [ "-DSEND_TELEMETRY_DEFAULT=OFF" "-DREGRESS_CHECKS=OFF" ]
> +    ++ lib.optionals stdenv.isDarwin [ "-DLINTER=OFF" ];
>  
>    # Fix the install phase which tries to install into the pgsql extension dir,
>    # and cannot be manually overridden. This is rather fragile but works OK.

Can you replace patchPhase with postPatch?
