From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] hbase: 0.98.24 -> 2.4.11, spark & hadoop: improve interoperability
Date: Fri, 15 Apr 2022 15:03:45 +0000
Message-ID: <166135.rc851319875@nixpkgs.nixlore.dev>
In-Reply-To: <166135.rc851304915@nixpkgs.nixlore.dev>
References: <166135@nixpkgs.nixlore.dev> <166135.rc851304915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166135#discussion_r851319875
X-GitHub-Login: illustris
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

This is to prevent silent minor version upgrades. If you're spinning up ad-hoc clusters and don't care about the precise minor version being used, hbase{1..3} can be used. If you're running a non-ephemeral cluster for long term use, you want to be sure that bumping nixpkgs doesn't silently change the version of HBase/Hadoop. This convention is also followed by other hadoop-related packages in nixpkgs.

This is also not that different from what python does with python->python2/3->python310/311/27
