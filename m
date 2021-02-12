From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mastodon,nixos/mastodon: init at 3.3.0
Date: Fri, 12 Feb 2021 13:05:23 +0000
Message-ID: <112898.c778183782@nixpkgs.nixlore.dev>
In-Reply-To: <112898@nixpkgs.nixlore.dev>
References: <112898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112898#issuecomment-778183782
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 112898` at 048c542f run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package blacklisted:

- tests.nixos-functions.nixos-test

  1 package built:

- mastodon <https://gist.github.com/917167b9738a0254a9078ffa39b5390d>

  4 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/servers/mastodon/default.nix:80:3:
```
   |
80 |   buildPhase = ''
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/servers/mastodon/default.nix:102:3:
```
    |
102 |   installPhase = ''
    |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`agpl3` is a deprecated license, check if project uses `agpl3Plus` or `agpl3Only` and change `meta.license` accordingly.

Near pkgs/servers/mastodon/default.nix:110:5:
```
    |
110 |     license = licenses.agpl3;
    |     ^
```
- warning: unused-argument

Unused argument: `fetchFromGitHub`.
Near pkgs/servers/mastodon/default.nix:1:44:
```
  |
1 | { stdenv, lib, nodejs-slim, mkYarnPackage, fetchFromGitHub, bundlerEnv,
  |                                            ^
```
