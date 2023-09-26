From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos/postgresql: enrich ensure users and databases support
Date: Tue, 26 Sep 2023 22:15:42 +0000
Message-ID: <255961.rc1337836180@nixpkgs.nixlore.dev>
In-Reply-To: <255961.patch.fe75ebb22ed4@nixpkgs.nixlore.dev>
References: <255961@nixpkgs.nixlore.dev> <255961.patch.fe75ebb22ed4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255961#discussion_r1337836180
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/hedgedoc.nix b/nixos/tests/hedgedoc.nix
> @@ -33,10 +33,19 @@ import ./make-test-python.nix ({ pkgs, lib, ... }:
> [...]
> +          ];
> +          ensureUsers = [
> +            {
> +              name = "hedgedoc";
> +              passwordFile = pkgs.writeText "hedgedoc-password" "snakeoilpassword";
> +              ensureClauses.login = true;
> +            }
> +          ];

I don't know why the dbname and owner don't match here and why not socket auth is used but I also don't have enough time to also maintain the tests of my packages. sigh. :(
