From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.pg_auto_failover: 1.4.1 -> 1.4.2
Date: Thu, 11 Feb 2021 03:07:54 +0000
Message-ID: <112703.c777177440@nixpkgs.nixlore.dev>
In-Reply-To: <112703@nixpkgs.nixlore.dev>
References: <112703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112703#issuecomment-777177440
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 112703` at 115e9de6 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- postgresqlPackages.pg_auto_failover <https://gist.github.com/ba2b5933c624d65421673b43c929650c> (postgresql11Packages.pg_auto_failover)

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/servers/sql/postgresql/ext/pg_auto_failover.nix:16:3:
```
   |
16 |   installPhase = ''
   |   ^
```
