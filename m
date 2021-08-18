From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php.extensions.swoole: fix compilation on darwin
Date: Wed, 18 Aug 2021 09:24:52 +0000
Message-ID: <134549.c900961628@nixpkgs.nixlore.dev>
In-Reply-To: <134549@nixpkgs.nixlore.dev>
References: <134549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134549#issuecomment-900961628
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 134549` at 4d84ca88 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- php74Extensions.swoole
- php80Extensions.swoole

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`checkPhase` should probably contain `runHook preCheck` and `runHook postCheck`.

Near pkgs/build-support/build-pecl.nix:36:3:
```
   |
36 |   checkPhase = "NO_INTERACTON=yes make test";
   |   ^
```
