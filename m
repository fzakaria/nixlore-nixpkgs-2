From: "1000101" <1000101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.timescaledb: 2.1.1 -> 2.2.0
Date: Wed, 14 Apr 2021 12:17:52 +0000
Message-ID: <119388.rc613194728@nixpkgs.nixlore.dev>
In-Reply-To: <119388.rc613182465@nixpkgs.nixlore.dev>
References: <119388@nixpkgs.nixlore.dev> <119388.rc613182465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119388#discussion_r613194728
X-GitHub-Login: 1000101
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

Thanks for pointing this out, as https://github.com/timescale/timescaledb/issues/2770 has been fixed for some time so this is not needed anymore. I've always came few hours late to the party in the previous PRs :).
