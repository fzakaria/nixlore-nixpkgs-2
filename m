From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pinentry: remove multiple outputs
Date: Mon, 16 Aug 2021 19:20:49 +0000
Message-ID: <133542.rc689797066@nixpkgs.nixlore.dev>
In-Reply-To: <133542.patch.764d15f59f3f@nixpkgs.nixlore.dev>
References: <133542@nixpkgs.nixlore.dev> <133542.patch.764d15f59f3f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133542#discussion_r689797066
X-GitHub-Login: Ma27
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

Can't we use `pinentryFlavors.all` here?
