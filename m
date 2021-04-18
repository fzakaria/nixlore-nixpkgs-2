From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] discord: fix autoPatchelfHook not finding libXdamage.so.1
Date: Sun, 18 Apr 2021 19:12:41 +0000
Message-ID: <119820.c822044709@nixpkgs.nixlore.dev>
In-Reply-To: <119820@nixpkgs.nixlore.dev>
References: <119820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119820#issuecomment-822044709
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 119820` at 760b1438 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- discord
- discord-canary
- discord-ptb

  2 suggestions:

- warning: unused-argument

Unused argument: `fetchurl`.
Near pkgs/applications/networking/instant-messengers/discord/base.nix:2:21:
```
  |
2 | , autoPatchelfHook, fetchurl, makeDesktopItem, lib, stdenv, wrapGAppsHook
  |                     ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/networking/instant-messengers/discord/base.nix:42:3:
```
   |
42 |   installPhase = ''
   |   ^
```
