From: "typetetris" <typetetris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] timescaledb_toolkit: init at 1.14.0
Date: Sun, 22 Jan 2023 07:19:10 +0000
Message-ID: <186276.rc1083402785@nixpkgs.nixlore.dev>
In-Reply-To: <186276.rc1083323703@nixpkgs.nixlore.dev>
References: <186276@nixpkgs.nixlore.dev> <186276.rc1083323703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186276#discussion_r1083402785
X-GitHub-Login: typetetris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/timescaledb_toolkit.nix b/pkgs/servers/sql/postgresql/ext/timescaledb_toolkit.nix
> @@ -0,0 +1,42 @@
> [...]
> +    description = "Provide additional tools to ease all things analytic when using TimescaleDB";
> +    homepage = "https://github.com/timescale/timescaledb-toolkit";
> +    maintainers = with maintainers; [ typetetris ];
> +    platforms = postgresql.meta.platforms;
> +    license = licenses.asl20;
> +
> +    # as it needs to be used with timescaledb, simply use the condition from there
> +    broken = versionOlder postgresql.version "12";

`timescaledb` and `timescaledb-toolkit` have different version schemes. So it might happen, the latest version of `timescaledb` does support a new postgresql version, but the latest version of `timescaldb-toolkit` doesn't. And the other way round. But yes, it will most likely be short periods of time.
