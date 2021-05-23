From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redis: 6.2.1 -> 6.2.3
Date: Sun, 23 May 2021 10:54:26 +0000
Message-ID: <124127.c846543135@nixpkgs.nixlore.dev>
In-Reply-To: <124127@nixpkgs.nixlore.dev>
References: <124127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124127#issuecomment-846543135
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 124127` at 4b2b2384 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  7 packages built successfully:

- discourse
- python38Packages.pyres
- python38Packages.python-redis-lock
- python39Packages.pyres
- python39Packages.python-redis-lock
- redis
- suricata

--------

Result of `nixpkgs-review pr 124127` at 4b2b2384 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  7 packages built successfully:

- discourse
- python38Packages.pyres
- python38Packages.python-redis-lock
- python39Packages.pyres
- python39Packages.python-redis-lock
- redis
- suricata

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`configurePhase` should probably contain `runHook preConfigure` and `runHook postConfigure`.

Near pkgs/servers/nosql/redis/default.nix:16:3:
```
   |
16 |   configurePhase = ''
   |   ^
```
