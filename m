From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cowsay: 3.03+dfsg2 -> 3.0.4
Date: Tue, 25 May 2021 17:11:17 +0000
Message-ID: <124394.c848058366@nixpkgs.nixlore.dev>
In-Reply-To: <124394@nixpkgs.nixlore.dev>
References: <124394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124394#issuecomment-848058366
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 124394` at ed0534b6 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- cowsay

  2 suggestions:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl1` is a deprecated license, please check if project uses `gpl1Plus` or `gpl1Only` and change `meta.license` accordingly.

Near pkgs/tools/misc/cowsay/default.nix:32:5:
```
   |
32 |     license = licenses.gpl1;
   |     ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/misc/cowsay/default.nix:21:3:
```
   |
21 |   installPhase = ''
   |   ^
```
