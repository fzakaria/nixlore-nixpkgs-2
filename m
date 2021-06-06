From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ngrok-2: 2.3.35 -> 2.3.40
Date: Sun, 06 Jun 2021 14:23:40 +0000
Message-ID: <125949.c855407588@nixpkgs.nixlore.dev>
In-Reply-To: <125949@nixpkgs.nixlore.dev>
References: <125949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125949#issuecomment-855407588
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 125949` at f110a247 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- ngrok (ngrok-2)

  3 suggestions:

- warning: name-and-version <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md>

Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/tools/networking/ngrok-2/default.nix:20:3:
```
   |
20 |   name = "ngrok-${version}";
   |   ^
```
Near pkgs/tools/networking/ngrok-2/default.nix:21:3:
```
   |
21 |   version = version;
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/tools/networking/ngrok-2/default.nix:30:3:
```
   |
30 |   buildPhase = "chmod a+x ngrok";
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/networking/ngrok-2/default.nix:32:3:
```
   |
32 |   installPhase = ''
   |   ^
```
--------

Result of `nixpkgs-review pr 125949` at f110a247 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- ngrok (ngrok-2)

  3 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/tools/networking/ngrok-2/default.nix:30:3:
```
   |
30 |   buildPhase = "chmod a+x ngrok";
   |   ^
```
- warning: name-and-version <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md>

Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/tools/networking/ngrok-2/default.nix:20:3:
```
   |
20 |   name = "ngrok-${version}";
   |   ^
```
Near pkgs/tools/networking/ngrok-2/default.nix:21:3:
```
   |
21 |   version = version;
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/networking/ngrok-2/default.nix:32:3:
```
   |
32 |   installPhase = ''
   |   ^
```
