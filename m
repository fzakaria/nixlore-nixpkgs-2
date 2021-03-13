From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdfsam-basic: 4.2.2 -> 4.2.3
Date: Sat, 13 Mar 2021 10:56:12 +0000
Message-ID: <116171.c798151117@nixpkgs.nixlore.dev>
In-Reply-To: <116171@nixpkgs.nixlore.dev>
References: <116171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116171#issuecomment-798151117
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116171` at 09efd91f run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- pdfsam-basic <https://gist.github.com/c29a9b474e723b62238cd1c3570eae5b>

  2 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/misc/pdfsam-basic/default.nix:24:3:
```
   |
24 |   installPhase = ''
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`agpl3` is a deprecated license, check if project uses `agpl3Plus` or `agpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/misc/pdfsam-basic/default.nix:45:7:
```
   |
45 |       license = licenses.agpl3;
   |       ^
```
