From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] calc: 2.12.8.1 -> 2.12.8.2
Date: Sun, 21 Feb 2021 10:32:37 +0000
Message-ID: <113890.c782834895@nixpkgs.nixlore.dev>
In-Reply-To: <113890@nixpkgs.nixlore.dev>
References: <113890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113890#issuecomment-782834895
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113890` at 0b2df627 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- calc <https://gist.github.com/0db8a04731b842f23252f67dd22d6714>

  2 suggestions:

- warning: patch-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/patch-phase.md>

`patchPhase` should not be overridden, use `postPatch` instead.

Near pkgs/applications/science/math/calc/default.nix:16:3:
```
   |
16 |   patchPhase = ''
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl21` is a deprecated license, check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/applications/science/math/calc/default.nix:44:5:
```
   |
44 |     license = licenses.lgpl21;
   |     ^
```
