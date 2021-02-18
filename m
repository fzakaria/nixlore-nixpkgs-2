From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calc: 2.12.7.6 -> 2.12.8.1
Date: Thu, 18 Feb 2021 06:18:15 +0000
Message-ID: <113552.c781086509@nixpkgs.nixlore.dev>
In-Reply-To: <113552@nixpkgs.nixlore.dev>
References: <113552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113552#issuecomment-781086509
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113552` at 71e52071 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- calc <https://gist.github.com/57ff5a1ee19e5b694e7ae1f52e8edad3>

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
