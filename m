From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pinentry: remove multiple outputs
Date: Mon, 15 Jan 2024 10:30:00 +0000
Message-ID: <133542.rc1452197043@nixpkgs.nixlore.dev>
In-Reply-To: <133542.patch.764d15f59f3f@nixpkgs.nixlore.dev>
References: <133542@nixpkgs.nixlore.dev> <133542.patch.764d15f59f3f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133542#discussion_r1452197043
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -813,7 +813,10 @@ mapAliases ({
>    postgis = postgresqlPackages.postgis;
>    timescaledb = postgresqlPackages.timescaledb;
>    tsearch_extras = postgresqlPackages.tsearch_extras;
> -
> +  pinentry =
> +    pinentryFlavors.all // pinentryFlavors
> +    // { flavors = lib.attrNames pinentryFlavors; }; # added 2024-01-15
> +    # alternatively: throw "'pinentry' has been removed. Pick an approprivate version from 'pinentryFlavors'";

We should list them statically to not modify them in the future and just make them work with the conversion script
