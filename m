From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.pg_topn: 2.3.1 -> 2.4.0
Date: Sat, 11 Sep 2021 04:10:44 +0000
Message-ID: <137345.c917335534@nixpkgs.nixlore.dev>
In-Reply-To: <137345@nixpkgs.nixlore.dev>
References: <137345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137345#issuecomment-917335534
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 137345` at cf698bfe run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- postgresql11Packages.pg_topn
- postgresql12Packages.pg_topn
- postgresqlPackages.pg_topn (postgresql13Packages.pg_topn)

--------

Result of `nixpkgs-review pr 137345` at cf698bfe run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- postgresql11Packages.pg_topn
- postgresql12Packages.pg_topn
- postgresqlPackages.pg_topn (postgresql13Packages.pg_topn)

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/servers/sql/postgresql/ext/pg_topn.nix:16:3:
```
   |
16 |   installPhase = ''
   |   ^
```
