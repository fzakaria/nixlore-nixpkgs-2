From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/boot: test on aarch64
Date: Tue, 25 May 2021 19:56:39 +0000
Message-ID: <124415.c848218304@nixpkgs.nixlore.dev>
In-Reply-To: <124415@nixpkgs.nixlore.dev>
References: <124415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124415#issuecomment-848218304
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 124415` at a65ee14c run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- ipxe

  2 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/misc/ipxe/default.nix:74:3:
```
   |
74 |   installPhase = ''
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/tools/misc/ipxe/default.nix:91:7:
```
   |
91 |       license = licenses.gpl2;
   |       ^
```
--------

Result of `nixpkgs-review pr 124415` at a65ee14c run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- ipxe
- tests.trivial

  2 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/misc/ipxe/default.nix:74:3:
```
   |
74 |   installPhase = ''
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/tools/misc/ipxe/default.nix:91:7:
```
   |
91 |       license = licenses.gpl2;
   |       ^
```
