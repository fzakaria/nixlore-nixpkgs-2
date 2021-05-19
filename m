From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] 1config: init at 0.21.0
Date: Wed, 19 May 2021 20:07:26 +0000
Message-ID: <123716.c844431708@nixpkgs.nixlore.dev>
In-Reply-To: <123716@nixpkgs.nixlore.dev>
References: <123716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123716#issuecomment-844431708
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123716` at 46d336c9 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- _1config
- tests.trivial

  2 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/misc/1config/default.nix:27:3:
```
   |
27 |   installPhase = ''
   |   ^
```
- warning: name-and-version <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md>

Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/tools/misc/1config/default.nix:8:3:
```
  |
8 |   name = "1config";
  |   ^
```
Near pkgs/tools/misc/1config/default.nix:9:3:
```
  |
9 |   version = "0.21.0";
  |   ^
```
