From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sbt: Fix check
Date: Fri, 26 Feb 2021 16:36:54 +0000
Message-ID: <114474.c786756175@nixpkgs.nixlore.dev>
In-Reply-To: <114474@nixpkgs.nixlore.dev>
References: <114474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114474#issuecomment-786756175
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114474` at 8cda3fef run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- sbt <https://gist.github.com/13851b9576367e1102038650059ccce4> (simpleBuildTool)
- sbt-with-scala-native <https://gist.github.com/0789ef50f5693540ab67294630ad6ad0>

  2 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/tools/build-managers/sbt/default.nix:28:3:
```
   |
28 |   installPhase = ''
   |   ^
```
- warning: patch-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/patch-phase.md>

`patchPhase` should not be overridden, use `postPatch` instead.

Near pkgs/development/tools/build-managers/sbt/default.nix:20:3:
```
   |
20 |   patchPhase = ''
   |   ^
```
--------

Result of `nixpkgs-review pr 114474` at 8cda3fef run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- sbt <https://gist.github.com/775371f19209b6d7d0f49cf8a480ea98> (simpleBuildTool)
- sbt-with-scala-native <https://gist.github.com/514d0a226cb893dc819cd7b98298065e>

  2 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/tools/build-managers/sbt/default.nix:28:3:
```
   |
28 |   installPhase = ''
   |   ^
```
- warning: patch-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/patch-phase.md>

`patchPhase` should not be overridden, use `postPatch` instead.

Near pkgs/development/tools/build-managers/sbt/default.nix:20:3:
```
   |
20 |   patchPhase = ''
   |   ^
```
