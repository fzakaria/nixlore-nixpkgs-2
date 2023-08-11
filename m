From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.ibis-framework: 5.1.0 -> 6.0.0
Date: Fri, 11 Aug 2023 09:50:24 +0000
Message-ID: <246170.rc1291134558@nixpkgs.nixlore.dev>
In-Reply-To: <246170.patch.96d730707f62@nixpkgs.nixlore.dev>
References: <246170@nixpkgs.nixlore.dev> <246170.patch.96d730707f62@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246170#discussion_r1291134558
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/clickhouse-connect/default.nix b/pkgs/development/python-modules/clickhouse-connect/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +    ++ passthru.optional-dependencies.sqlalchemy
> +    ++ passthru.optional-dependencies.numpy;
> +
> +  # these tests require a running clickhouse instance
> +  pytestFlagsArray = [
> +    "--deselect=tests/integration_tests"
> +    "--deselect=tests/tls"
> +  ];

Why not use disabledTestFiles? That also checks if the directory still exists
