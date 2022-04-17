From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] hbase: 0.98.24 -> 2.4.11, spark & hadoop: improve interoperability
Date: Sun, 17 Apr 2022 19:12:14 +0000
Message-ID: <166135.rc851793633@nixpkgs.nixlore.dev>
In-Reply-To: <166135.rc851344202@nixpkgs.nixlore.dev>
References: <166135@nixpkgs.nixlore.dev> <166135.rc851344202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166135#discussion_r851793633
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -21375,7 +21375,11 @@ with pkgs;
> [...]
>    hasura-cli = callPackage ../servers/hasura/cli.nix { };
>  
> -  hbase = callPackage ../servers/hbase {};
> +  inherit (callPackage ../servers/hbase {}) hbase_1_7_1 hbase_2_4_11 hbase_3_0_0_a2;
> +  hbase1 = hbase_1_7_1;
> +  hbase2 = hbase_2_4_11;
> +  hbase3 = hbase_3_0_0_a2;
> +  hbase = hbase2;

I've dropped the maintenance versions from package names. But as mentioned above, moving it to aliases just makes updating packages tedious.
