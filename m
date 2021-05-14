From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] leiningen: 2.9.5 -> 2.9.6
Date: Fri, 14 May 2021 08:35:55 +0000
Message-ID: <122960.c841101669@nixpkgs.nixlore.dev>
In-Reply-To: <122960@nixpkgs.nixlore.dev>
References: <122960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122960#issuecomment-841101669
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122960` at 11104d66 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- leiningen

  2 suggestions:

- warning: fixup-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/fixup-phase.md>

`fixupPhase` should not be overridden, use `postFixup` instead.

Near pkgs/development/tools/build-managers/leiningen/default.nix:35:3:
```
   |
35 |   fixupPhase = ''
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/tools/build-managers/leiningen/default.nix:29:3:
```
   |
29 |   installPhase = ''
   |   ^
```
