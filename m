From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] csvs-to-sqlite: linking `click` version `7` explicitly to pass build
Date: Sun, 12 Sep 2021 17:33:07 +0000
Message-ID: <137442.rc706868968@nixpkgs.nixlore.dev>
In-Reply-To: <137442.patch.a5d5f32f9018@nixpkgs.nixlore.dev>
References: <137442@nixpkgs.nixlore.dev> <137442.patch.a5d5f32f9018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137442#discussion_r706868968
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2462,7 +2462,9 @@ with pkgs;
>  
>    csv2latex = callPackage ../tools/misc/csv2latex { };
>  
> -  csvs-to-sqlite = with python3Packages; toPythonApplication csvs-to-sqlite;
> +  csvs-to-sqlite = python3Packages.callPackage ../development/python-modules/csvs-to-sqlite {

```suggestion
  csvs-to-sqlite = callPackage ../development/python-modules/csvs-to-sqlite { }
```
