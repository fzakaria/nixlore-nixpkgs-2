From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-tour: remove phases
Date: Mon, 26 Jul 2021 20:50:55 +0000
Message-ID: <131596.c887017380@nixpkgs.nixlore.dev>
In-Reply-To: <131596@nixpkgs.nixlore.dev>
References: <131596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131596#issuecomment-887017380
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 131596` at c92c15be run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- nix-tour

  2 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/misc/nix-tour/default.nix:15:3:
```
   |
15 |   installPhase = ''
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/misc/nix-tour/default.nix:29:5:
```
   |
29 |     license = licenses.gpl2;
   |     ^
```
