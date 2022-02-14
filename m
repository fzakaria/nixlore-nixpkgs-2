From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] duckdb: enable extensions
Date: Mon, 14 Feb 2022 19:09:41 +0000
Message-ID: <159526.rc806157470@nixpkgs.nixlore.dev>
In-Reply-To: <159526.patch.f813994cfe28@nixpkgs.nixlore.dev>
References: <159526@nixpkgs.nixlore.dev> <159526.patch.f813994cfe28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159526#discussion_r806157470
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/duckdb/default.nix b/pkgs/development/libraries/duckdb/default.nix
> @@ -1,26 +1,65 @@
> [...]
> +    "-DBUILD_ICU_EXTENSION=${enableFeature withIcu}"
> +    "-DBUILD_ODBC_DRIVER=${enableFeature withOdbc}"
> +    "-DBUILD_PARQUET_EXTENSION=${enableFeature withParquet}"
> +    "-DBUILD_REST_EXTENSION=${enableFeature withRest}"
> +    "-DBUILD_TPCDS_EXTENSION=${enableFeature withTpcDs}"
> +    "-DBUILD_TPCH_EXTENSION=${enableFeature withTpcH}"
> +    "-DBUILD_VISUALIZER_EXTENSION=${enableFeature withVisualizer}"
> +    "-DJDBC_DRIVER=${enableFeature withJdbc}"

As usual, I suggest not introducing excessive options
```suggestion
    "-DBUILD_FTS_EXTENSION=ON"
    "-DBUILD_HTTPFS_EXTENSION=${enableFeature withHttpFs}"
    "-DBUILD_ICU_EXTENSION=ON"
    "-DBUILD_ODBC_DRIVER=${enableFeature withOdbc}"
    "-DBUILD_PARQUET_EXTENSION=ON"
    "-DBUILD_REST_EXTENSION=ON"
    "-DBUILD_TPCDS_EXTENSION=ON"
    "-DBUILD_TPCH_EXTENSION=ON"
    "-DBUILD_VISUALIZER_EXTENSION=ON"
    "-DJDBC_DRIVER=${enableFeature withJdbc}"
```
