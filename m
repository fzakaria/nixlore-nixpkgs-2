From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_scala=5F2=5F13:_2.13.5_=E2=86=92_2.13.6,_dotty:?= =?utf-8?q?_3.0.0-RC3_=E2=86=92_3.0.0?=
Date: Tue, 18 May 2021 03:36:00 +0000
Message-ID: <123441.c842800103@nixpkgs.nixlore.dev>
In-Reply-To: <123441@nixpkgs.nixlore.dev>
References: <123441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123441#issuecomment-842800103
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123441` at a98f5738 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- dotty
- scala (scala_2_13)

  2 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/compilers/scala/dotty.nix:14:3:
```
   |
14 |   installPhase = ''
   |   ^
```
- warning: name-and-version <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md>

Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/development/compilers/scala/2.x.nix:40:3:
```
   |
40 |   name = "scala-${version}";
   |   ^
```
Near pkgs/development/compilers/scala/2.x.nix:38:10:
```
   |
38 |   inherit version;
   |          ^
```
--------

Result of `nixpkgs-review pr 123441` at a98f5738 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- dotty
- scala (scala_2_13)
- tests.trivial

  2 suggestions:

- warning: name-and-version <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md>

Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/development/compilers/scala/2.x.nix:40:3:
```
   |
40 |   name = "scala-${version}";
   |   ^
```
Near pkgs/development/compilers/scala/2.x.nix:38:10:
```
   |
38 |   inherit version;
   |          ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/compilers/scala/dotty.nix:14:3:
```
   |
14 |   installPhase = ''
   |   ^
```
