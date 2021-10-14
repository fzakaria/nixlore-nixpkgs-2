From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] carve: init at 0.0.2.
Date: Thu, 14 Oct 2021 00:46:58 +0000
Message-ID: <141588.c942834378@nixpkgs.nixlore.dev>
In-Reply-To: <141588@nixpkgs.nixlore.dev>
References: <141588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141588#issuecomment-942834378
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 141588` at 9490646d run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- carve <https://gist.github.com/8ca1992eabcdeff8298a690c3105ea24>

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/tools/carve/default.nix:39:3:
```
   |
39 |   installPhase = ''
   |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
