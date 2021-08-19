From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rdrview: unstable-2020-12-22 -> unstable-2021-05-30
Date: Thu, 19 Aug 2021 10:07:28 +0000
Message-ID: <134663.c901785640@nixpkgs.nixlore.dev>
In-Reply-To: <134663@nixpkgs.nixlore.dev>
References: <134663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134663#issuecomment-901785640
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 134663` at 647d1772 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- rdrview

  2 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/networking/rdrview/default.nix:16:3:
```
   |
16 |   installPhase = ''
   |   ^
```
- warning: name-and-version <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md>

Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/tools/networking/rdrview/default.nix:4:3:
```
  |
4 |   name = "rdrview";
  |   ^
```
Near pkgs/tools/networking/rdrview/default.nix:5:3:
```
  |
5 |   version = "unstable-2021-05-30";
  |   ^
```
