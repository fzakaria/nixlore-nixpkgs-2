From: "vobloeb" <vobloeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] treewide: use perl.withPackages when possible
Date: Fri, 26 Feb 2021 02:48:46 +0000
Message-ID: <114297.rc583347824@nixpkgs.nixlore.dev>
In-Reply-To: <114297.patch.61b7cab4811e@nixpkgs.nixlore.dev>
References: <114297@nixpkgs.nixlore.dev> <114297.patch.61b7cab4811e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114297#discussion_r583347824
X-GitHub-Login: vobloeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/command-not-found/command-not-found.nix b/nixos/modules/programs/command-not-found/command-not-found.nix
> @@ -14,10 +14,8 @@ let
>      dir = "bin";
>      src = ./command-not-found.pl;
>      isExecutable = true;
> -    inherit (pkgs) perl;
>      inherit (cfg) dbPath;
> -    perlFlags = concatStrings (map (path: "-I ${path}/${pkgs.perl.libPrefix} ")
> -      [ pkgs.perlPackages.DBI pkgs.perlPackages.DBDSQLite pkgs.perlPackages.StringShellQuote ]);
> +    perl = pkgs.perl.withPackages (p: [ p.DBI p.DBDSQLite p.StringShellQuote ]);

```suggestion
    perl = pkgs.perl.withPackages (p: [ p.DBDSQLite p.StringShellQuote ]);
```
