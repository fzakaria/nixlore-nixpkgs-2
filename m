From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-cli: 0.8.0 -> 0.8.1
Date: Tue, 09 Mar 2021 19:21:18 +0000
Message-ID: <115581.c794336238@nixpkgs.nixlore.dev>
In-Reply-To: <115581@nixpkgs.nixlore.dev>
References: <115581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115581#issuecomment-794336238
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 115581` at b188722e run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- signal-cli <https://gist.github.com/3ae99e08710be47eb19535d9f0ad6af4>

  2 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/networking/instant-messengers/signal-cli/default.nix:16:3:
```
   |
16 |   installPhase = ''
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/networking/instant-messengers/signal-cli/default.nix:50:5:
```
   |
50 |     license = licenses.gpl3;
   |     ^
```
