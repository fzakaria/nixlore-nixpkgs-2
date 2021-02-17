From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] upwork: 5.4.9.6 -> 5.5.0.1
Date: Wed, 17 Feb 2021 23:45:39 +0000
Message-ID: <113532.c780928332@nixpkgs.nixlore.dev>
In-Reply-To: <113532@nixpkgs.nixlore.dev>
References: <113532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113532#issuecomment-780928332
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113532` at d29bfcc9 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- upwork <https://gist.github.com/db5431a30bbadab757b8565fb883407c>

  2 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/misc/upwork/default.nix:38:3:
```
   |
38 |   installPhase = ''
   |   ^
```
- warning: unused-argument

Unused argument: `writeShellScript`.
Near pkgs/applications/misc/upwork/default.nix:1:65:
```
  |
1 | { lib, stdenv, fetchurl, dpkg, wrapGAppsHook, autoPatchelfHook, writeShellScript
  |                                                                 ^
```
