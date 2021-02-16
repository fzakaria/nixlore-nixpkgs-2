From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bpytop: 1.0.61 -> 1.0.62
Date: Tue, 16 Feb 2021 17:38:11 +0000
Message-ID: <113324.c780001671@nixpkgs.nixlore.dev>
In-Reply-To: <113324@nixpkgs.nixlore.dev>
References: <113324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113324#issuecomment-780001671
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113324` at d70d4829 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- bpytop <https://gist.github.com/3f8b85c3413b56755e67e8a118c7233a>

  2 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/system/bpytop/default.nix:26:3:
```
   |
26 |   installPhase = ''
   |   ^
```
- warning: unused-argument

Unused argument: `substituteAll`.
Near pkgs/tools/system/bpytop/default.nix:1:63:
```
  |
1 | { lib, stdenv, python3Packages, fetchFromGitHub, makeWrapper, substituteAll }:
  |                                                               ^
```
