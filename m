From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] hbase: 0.98.24 -> 2.4.11, spark & hadoop: improve interoperability
Date: Fri, 15 Apr 2022 15:49:36 +0000
Message-ID: <166135.rc851343756@nixpkgs.nixlore.dev>
In-Reply-To: <166135.rc851304915@nixpkgs.nixlore.dev>
References: <166135@nixpkgs.nixlore.dev> <166135.rc851304915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166135#discussion_r851343756
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -21375,7 +21375,11 @@ with pkgs;
>  
>    hasura-cli = callPackage ../servers/hasura/cli.nix { };
>  
> -  hbase = callPackage ../servers/hbase {};
> +  inherit (callPackage ../servers/hbase {}) hbase_1_7_1 hbase_2_4_11 hbase_3_0_0_a2;
> +  hbase1 = hbase_1_7_1;

> This is to prevent silent minor version upgrades.

Then why the full version with a another number after patch is exposed? If you want to be absolutely sure that nothing break pin your nixpkgs or vendor that one package. We do not expose package with full version names in the attribute or all versions of a package.

> This is also not that different from what python does with python->python2/3->python310/311/27

It is different. We have python311, not python3.11.0a7.
PS: python2 got removed and if it wasn't for nixops more of python27 would also be hone. Also python is the internal alias in pythonPackages to the current interpreter.
