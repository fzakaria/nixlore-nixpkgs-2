From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker: add clientOnly / docker-client
Date: Thu, 27 May 2021 00:34:31 +0000
Message-ID: <124561.c849212429@nixpkgs.nixlore.dev>
In-Reply-To: <124561@nixpkgs.nixlore.dev>
References: <124561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124561#issuecomment-849212429
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 124561` at 3e550bcc run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- docker-client

  4 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild`.

Near pkgs/development/go-packages/generic/default.nix:138:5:
```
    |
138 |     buildPhase = args.buildPhase or ''
    |     ^
```
- warning: name-and-version <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md>

Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/applications/virtualization/docker/default.nix:127:5:
```
    |
127 |     name = "docker-${version}";
    |     ^
```
Near pkgs/applications/virtualization/docker/default.nix:125:12:
```
    |
125 |     inherit version rev;
    |            ^
```
- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/applications/virtualization/docker/default.nix:13:34:
```
   |
13 |       , stdenv, fetchFromGitHub, fetchpatch, buildGoPackage
   |                                  ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/go-packages/generic/default.nix:216:5:
```
    |
216 |     installPhase = args.installPhase or ''
    |     ^
```
--------

Result of `nixpkgs-review pr 124561` at 3e550bcc run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- docker-client

  4 suggestions:

- warning: name-and-version <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md>

Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/applications/virtualization/docker/default.nix:127:5:
```
    |
127 |     name = "docker-${version}";
    |     ^
```
Near pkgs/applications/virtualization/docker/default.nix:125:12:
```
    |
125 |     inherit version rev;
    |            ^
```
- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/applications/virtualization/docker/default.nix:13:34:
```
   |
13 |       , stdenv, fetchFromGitHub, fetchpatch, buildGoPackage
   |                                  ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/go-packages/generic/default.nix:216:5:
```
    |
216 |     installPhase = args.installPhase or ''
    |     ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild`.

Near pkgs/development/go-packages/generic/default.nix:138:5:
```
    |
138 |     buildPhase = args.buildPhase or ''
    |     ^
```
