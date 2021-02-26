From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] babashka: sync native-image arguments with upstream
Date: Fri, 26 Feb 2021 14:38:47 +0000
Message-ID: <114467.c786686429@nixpkgs.nixlore.dev>
In-Reply-To: <114467@nixpkgs.nixlore.dev>
References: <114467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114467#issuecomment-786686429
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114467` at a639b424 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- babashka <https://gist.github.com/befecca980ab16e72544fdbc323139e0>
- clojure-lsp <https://gist.github.com/28d98d3a46daca991e02dc39e8e98815>

  2 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/development/interpreters/clojure/babashka.nix:27:3:
```
   |
27 |   buildPhase = ''
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/interpreters/clojure/babashka.nix:67:3:
```
   |
67 |   installPhase = ''
   |   ^
```
