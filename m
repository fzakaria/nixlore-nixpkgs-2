From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-21.05] discord: fix updater script
Date: Thu, 15 Jul 2021 23:13:09 +0000
Message-ID: <130303.c881067344@nixpkgs.nixlore.dev>
In-Reply-To: <130303@nixpkgs.nixlore.dev>
References: <130303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130303#issuecomment-881067344
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 130303` at cdbfb44f run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- discord-canary

  2 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/networking/instant-messengers/discord/base.nix:44:3:
```
   |
44 |   installPhase = ''
   |   ^
```
- warning: unused-argument

Unused argument: `common-updater-scripts`.
Near pkgs/applications/networking/instant-messengers/discord/base.nix:8:16:
```
  |
8 | , writeScript, common-updater-scripts
  |                ^
```
