From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] hbase: 0.98.24 -> 2.4.11, spark & hadoop: improve interoperability
Date: Fri, 15 Apr 2022 16:45:16 +0000
Message-ID: <166135.rc851371435@nixpkgs.nixlore.dev>
In-Reply-To: <166135.rc851345341@nixpkgs.nixlore.dev>
References: <166135@nixpkgs.nixlore.dev> <166135.rc851345341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166135#discussion_r851371435
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/hadoop/default.nix b/pkgs/applications/networking/cluster/hadoop/default.nix
> @@ -17,6 +17,8 @@
>  , openssl
>  , glibc
>  , nixosTests
> +, sparkSupport ? true

Most changes made by me around hadoop/spark are based on changes made to an internal fork of nixpkgs for production infrastructure. Features aren't added to modules and packages without a good use-case. In this case, for example, Hadoop is a standalone package that doesn't need spark. In most cases, spark support is useful to have, hence its inclusion by default. There are two situations where you want to remove spark to either limit a YARN cluster to running only mapreduce jobs, or simply to deploy a more lightweight hadoop package where spark is not needed.
