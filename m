From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pigz: 2.4 -> 2.6
Date: Mon, 08 Feb 2021 03:38:54 +0000
Message-ID: <112362.c774843851@nixpkgs.nixlore.dev>
In-Reply-To: <112362@nixpkgs.nixlore.dev>
References: <112362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112362#issuecomment-774843851
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 112362` at 1377da3a run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built:

- automysqlbackup <https://gist.github.com/da181fc8df37f288c010c059fdbc6785>
- pigz <https://gist.github.com/eee5f19a68099cabe4bc47ef17a3a3f4>
- sanoid <https://gist.github.com/a184fbe80fa0fa60bc1798b7acf3a53a>

  4 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/backup/automysqlbackup/default.nix:16:3:
```
   |
16 |   installPhase = ''
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/backup/sanoid/default.nix:43:3:
```
   |
43 |   installPhase = ''
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/compression/pigz/default.nix:22:3:
```
   |
22 |   installPhase =
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/tools/backup/sanoid/default.nix:71:5:
```
   |
71 |     license = licenses.gpl3;
   |     ^
```
