From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/postgresql: take extraPlugins packageset from package option
Date: Sat, 09 Dec 2023 12:37:59 +0000
Message-ID: <257503.rc1421413368@nixpkgs.nixlore.dev>
In-Reply-To: <257503.patch.4fe5824fc7b2@nixpkgs.nixlore.dev>
References: <257503@nixpkgs.nixlore.dev> <257503.patch.4fe5824fc7b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257503#discussion_r1421413368
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
> @@ -391,12 +391,11 @@ in
>        };
>  
>        extraPlugins = mkOption {
> -        type = types.listOf types.path;
> -        default = [];
> -        example = literalExpression "with pkgs.postgresql_15.pkgs; [ postgis pg_repack ]";
> +        type = with types; coercedTo (listOf path) (path: _ignorePg: path) (functionTo (listOf path));

Not sure if I like that: it's still far too easy to use plugins compiled against the wrong postgresql.
IMHO it's perfectly fine to break that in here, there's a release-notes entry already and it'd fail on evaluation, so it will be catched very early.
