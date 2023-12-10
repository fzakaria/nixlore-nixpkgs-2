From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/postgresql: take extraPlugins packageset from package option
Date: Sun, 10 Dec 2023 11:54:14 +0000
Message-ID: <257503.rc1421736151@nixpkgs.nixlore.dev>
In-Reply-To: <257503.rc1421413368@nixpkgs.nixlore.dev>
References: <257503@nixpkgs.nixlore.dev> <257503.rc1421413368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257503#discussion_r1421736151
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

> It really is only syntax though. Users can still write don'tCare: [ nixpkgs2205pinned.postgresqlPackages.bad ].

That's true, but by naming the argument `don'tCare` (it's kinda cool that we can do single quotes in identifiers for that btw ;-)), folks explicitly stated that they - well - don't care, but are aware of the risks (hopefully).

If you use a list because you missed the part in the release-notes and are not aware of the issue, that's more of a problem IMHO.

I'm fine with a warning as well, though.
