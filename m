From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Discord 0.0.15 backport
Date: Tue, 01 Jun 2021 12:44:44 +0000
Message-ID: <125207.c852094308@nixpkgs.nixlore.dev>
In-Reply-To: <125207@nixpkgs.nixlore.dev>
References: <125207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125207#issuecomment-852094308
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 125207` at a1d551b2 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- discord
- discord-canary
- discord-ptb

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/networking/instant-messengers/discord/base.nix:42:3:
```
   |
42 |   installPhase = ''
   |   ^
```
