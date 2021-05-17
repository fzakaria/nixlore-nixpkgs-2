From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.pipelinedb: fix darwin build
Date: Mon, 17 May 2021 10:05:42 +0000
Message-ID: <123336.c842196275@nixpkgs.nixlore.dev>
In-Reply-To: <123336@nixpkgs.nixlore.dev>
References: <123336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123336#issuecomment-842196275
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123336` at 3b86c998 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- postgresqlPackages.pipelinedb (postgresql11Packages.pipelinedb)

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/servers/sql/postgresql/ext/pipelinedb.nix:25:3:
```
   |
25 |   installPhase = ''
   |   ^
```
