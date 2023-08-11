From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.ibis-framework: 5.1.0 -> 6.0.0
Date: Fri, 11 Aug 2023 09:49:19 +0000
Message-ID: <246170.rc1291133502@nixpkgs.nixlore.dev>
In-Reply-To: <246170.patch.d56d4dccecac@nixpkgs.nixlore.dev>
References: <246170@nixpkgs.nixlore.dev> <246170.patch.d56d4dccecac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246170#discussion_r1291133502
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ibis-framework/default.nix b/pkgs/development/python-modules/ibis-framework/default.nix
> @@ -60,99 +57,81 @@
> [...]
> -    "--deselect=ibis/backends/tests/test_export.py::test_column_pyarrow_batch_chunk_size"
> -    "--deselect=ibis/backends/tests/test_export.py::test_roundtrip_partitioned_parquet"
> -    "--deselect=ibis/tests/sql/test_sqlalchemy.py::test_order_by"
> -    "--deselect=ibis/tests/sql/test_sqlalchemy.py::test_no_cart_join"
> -    "--deselect=ibis/backends/tests/test_temporal.py::test_temporal_binop"
> -    "--deselect=ibis/backends/tests/test_temporal.py::test_interval_literal"
> +    # fails with pandas <2
> +  ] ++ lib.optionals (lib.versionOlder pandas.version "2.0.0") [

Do we want to keep this for overrides? We have pandas 2 so we could also drop it.
