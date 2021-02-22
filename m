From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mastodon-assets: build all assets
Date: Mon, 22 Feb 2021 15:01:33 +0000
Message-ID: <114006.c783435858@nixpkgs.nixlore.dev>
In-Reply-To: <114006@nixpkgs.nixlore.dev>
References: <114006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114006#issuecomment-783435858
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114006` at f50ea729 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- mastodon <https://gist.github.com/f44440b3f4687a834fc946062c5ea97c>

  3 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/servers/mastodon/default.nix:79:3:
```
   |
79 |   buildPhase = ''
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/servers/mastodon/default.nix:103:3:
```
    |
103 |   installPhase = let
    |   ^
```
- warning: unused-argument

Unused argument: `fetchFromGitHub`.
Near pkgs/servers/mastodon/default.nix:1:44:
```
  |
1 | { lib, stdenv, nodejs-slim, mkYarnPackage, fetchFromGitHub, bundlerEnv
  |                                            ^
```
