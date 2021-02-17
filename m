From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkgmap: 4600 -> 4601
Date: Wed, 17 Feb 2021 11:53:08 +0000
Message-ID: <113389.c780505295@nixpkgs.nixlore.dev>
In-Reply-To: <113389@nixpkgs.nixlore.dev>
References: <113389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113389#issuecomment-780505295
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113389` at f280daa4 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- mkgmap <https://gist.github.com/e1bd90e3a06846bb92a374c4308bcadf>

  3 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/applications/misc/mkgmap/default.nix:54:3:
```
   |
54 |   buildPhase = "ant";
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`checkPhase` should probably contain `runHook preCheck` and `runHook postCheck`.

Near pkgs/applications/misc/mkgmap/default.nix:58:3:
```
   |
58 |   checkPhase = "ant test";
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/misc/mkgmap/default.nix:60:3:
```
   |
60 |   installPhase = ''
   |   ^
```
