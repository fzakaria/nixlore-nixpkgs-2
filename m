From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] babashka 0.2.3 -> 0.2.10
Date: Sun, 14 Feb 2021 14:06:04 +0000
Message-ID: <113119.c778782704@nixpkgs.nixlore.dev>
In-Reply-To: <113119@nixpkgs.nixlore.dev>
References: <113119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113119#issuecomment-778782704
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113119` at a9781b0a run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- babashka <https://gist.github.com/0467d949f67188548cec0c55d1884332>

  2 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/development/interpreters/clojure/babashka.nix:24:3:
```
   |
24 |   buildPhase = ''
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/interpreters/clojure/babashka.nix:48:3:
```
   |
48 |   installPhase = ''
   |   ^
```
