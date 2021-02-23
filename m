From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bpytop: 1.0.62 -> 1.0.63
Date: Tue, 23 Feb 2021 17:27:24 +0000
Message-ID: <114145.c784369589@nixpkgs.nixlore.dev>
In-Reply-To: <114145@nixpkgs.nixlore.dev>
References: <114145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114145#issuecomment-784369589
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114145` at 72664d77 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- bpytop <https://gist.github.com/557b0941900cbdf27bcc3907e5487a56>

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
