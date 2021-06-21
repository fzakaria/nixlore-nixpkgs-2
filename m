From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jmol: 14.31.39 -> 14.31.41
Date: Mon, 21 Jun 2021 05:02:04 +0000
Message-ID: <127626.c864728977@nixpkgs.nixlore.dev>
In-Reply-To: <127626@nixpkgs.nixlore.dev>
References: <127626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127626#issuecomment-864728977
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 127626` at a776c332 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages skipped due to time constraints:

- sage
- sageWithDoc

  1 package built successfully:

- jmol

  3 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/science/chemistry/jmol/default.nix:34:3:
```
   |
34 |   installPhase = ''
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl2` is a deprecated license, please check if project uses `lgpl2Plus` or `lgpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/science/chemistry/jmol/default.nix:49:6:
```
   |
49 |      license = licenses.lgpl2;
   |      ^
```
- warning: patch-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/patch-phase.md>

`patchPhase` should not be overridden, use `postPatch` instead.

Near pkgs/applications/science/chemistry/jmol/default.nix:30:3:
```
   |
30 |   patchPhase = ''
   |   ^
```
--------

Result of `nixpkgs-review pr 127626` at a776c332 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- jmol

  3 suggestions:

- warning: patch-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/patch-phase.md>

`patchPhase` should not be overridden, use `postPatch` instead.

Near pkgs/applications/science/chemistry/jmol/default.nix:30:3:
```
   |
30 |   patchPhase = ''
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl2` is a deprecated license, please check if project uses `lgpl2Plus` or `lgpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/science/chemistry/jmol/default.nix:49:6:
```
   |
49 |      license = licenses.lgpl2;
   |      ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/science/chemistry/jmol/default.nix:34:3:
```
   |
34 |   installPhase = ''
   |   ^
```
