From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.pg_hll: 2.15.1 -> 2.16
Date: Sat, 11 Sep 2021 05:29:02 +0000
Message-ID: <137346.c917344701@nixpkgs.nixlore.dev>
In-Reply-To: <137346@nixpkgs.nixlore.dev>
References: <137346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137346#issuecomment-917344701
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 137346` at 16320ee8 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- postgresql11Packages.pg_hll
- postgresql12Packages.pg_hll
- postgresqlPackages.pg_hll (postgresql13Packages.pg_hll)

--------

Result of `nixpkgs-review pr 137346` at 16320ee8 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- postgresql11Packages.pg_hll
- postgresql12Packages.pg_hll
- postgresqlPackages.pg_hll (postgresql13Packages.pg_hll)

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/servers/sql/postgresql/ext/pg_hll.nix:16:3:
```
   |
16 |   installPhase = ''
   |   ^
```
