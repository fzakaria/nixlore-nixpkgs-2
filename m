From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pinentry: remove multiple outputs
Date: Mon, 15 Jan 2024 07:32:13 +0000
Message-ID: <133542.rc1452007591@nixpkgs.nixlore.dev>
In-Reply-To: <133542.rc689797066@nixpkgs.nixlore.dev>
References: <133542@nixpkgs.nixlore.dev> <133542.rc689797066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133542#discussion_r1452007591
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -647,6 +647,9 @@ mapAliases ({
>    pg_hll = postgresqlPackages.pg_hll;
>    pg_cron = postgresqlPackages.pg_cron;
>    pg_topn = postgresqlPackages.pg_topn;
> +  pinentry =
> +    pinentryFlavors.all // pinentryFlavors
> +    // { flavors = lib.attrNames pinentryFlavors; }; # added 2021-08-11

Then it wouldn't be compatible to the previous interface unfortunately. This should provide all flavors and outputs for each flavors and a passthrough for all flavors that were built. :/
