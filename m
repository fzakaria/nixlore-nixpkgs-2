From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] timescaledb_toolkit: init at 1.14.0
Date: Sat, 21 Jan 2023 19:01:37 +0000
Message-ID: <186276.rc1083323703@nixpkgs.nixlore.dev>
In-Reply-To: <186276.patch.9dc7a05a85a0@nixpkgs.nixlore.dev>
References: <186276@nixpkgs.nixlore.dev> <186276.patch.9dc7a05a85a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186276#discussion_r1083323703
X-GitHub-Login: SuperSandro2000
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

If that is essentially copied, would it make sense to use timescaledb.meta.broken?
