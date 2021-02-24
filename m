From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mastodon: fix media refresh
Date: Wed, 24 Feb 2021 18:43:30 +0000
Message-ID: <114266.c785290399@nixpkgs.nixlore.dev>
In-Reply-To: <114266@nixpkgs.nixlore.dev>
References: <114266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114266#issuecomment-785290399
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114266` at 0daa519a run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- mastodon <https://gist.github.com/66ec0a9c01efc161d5c8113792260e26>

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

Near pkgs/servers/mastodon/default.nix:104:3:
```
    |
104 |   installPhase = let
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
