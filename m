From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/postgresql: take extraPlugins packageset from package option
Date: Sun, 10 Dec 2023 03:06:05 +0000
Message-ID: <257503.rc1421676037@nixpkgs.nixlore.dev>
In-Reply-To: <257503.rc1421413368@nixpkgs.nixlore.dev>
References: <257503@nixpkgs.nixlore.dev> <257503.rc1421413368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257503#discussion_r1421676037
X-GitHub-Login: roberth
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

```suggestion
        type = with types; coercedTo (listOf path) (path: _ignorePg: lib.warnIf (lib.isInOldestRelease 2405) "The postgresql module passes an attribute set of postgresql extension packages to the services.postgresql.extraPlugins option. Please write it as a function to a list of packages. The plain list of packages syntax will be removed." path) (functionTo (listOf path));
```

It really is only syntax though. Users can still write `don'tCare: [ nixpkgs2205pinned.postgresqlPackages.bad ]`.
