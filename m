From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.jsonb_deep_sum: init at unstable-2021-12-24
Date: Mon, 25 Apr 2022 00:07:30 +0000
Message-ID: <168701.rc857194912@nixpkgs.nixlore.dev>
In-Reply-To: <168701.rc851560180@nixpkgs.nixlore.dev>
References: <168701@nixpkgs.nixlore.dev> <168701.rc851560180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168701#discussion_r857194912
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1002,6 +1002,7 @@ mapAliases ({
>  
>    # postgresql plugins
>    cstore_fdw = postgresqlPackages.cstore_fdw;
> +  jsonb_deep_sum = postgresqlPackages.jsonb_deep_sum;

These aliases are there for historical reasons. In a previous implementation of the PostgreSQL service, the extensions were available in the top level and to use them you had to something like:
`extraPlugins = [ (pkgs.postgis.override { postgresql = pkgs.postgresql_13; }) ]`
https://discourse.nixos.org/t/heads-up-upcoming-changes-to-the-postgresql-infrastructure-and-nixos-module/297/5
with the current implementation we don't really need the extensions be available at the top level.
