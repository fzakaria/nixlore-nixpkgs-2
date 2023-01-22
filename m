From: "typetetris" <typetetris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] timescaledb_toolkit: init at 1.14.0
Date: Sun, 22 Jan 2023 08:18:57 +0000
Message-ID: <186276.rc1083409836@nixpkgs.nixlore.dev>
In-Reply-To: <186276.rc1083323703@nixpkgs.nixlore.dev>
References: <186276@nixpkgs.nixlore.dev> <186276.rc1083323703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186276#discussion_r1083409836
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

I would need to change (in `pkgs/servers/sql/postgresql/packages.nix`)
`timescaledb_toolkit = super.callPackage ./ext/timescaledb_toolkit.nix { };`
to
`timescaledb_toolkit = self.callPackage ./ext/timescaledb_toolkit.nix { };`
to get access to `timescaledb` and it would be the first extension to do so.

So I would like to avoid that. A tiny bit of duplication is better than an additional
dependency in my mind.
