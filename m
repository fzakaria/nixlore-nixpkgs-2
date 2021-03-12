From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] projectm: 3.1.11 -> 3.1.12
Date: Fri, 12 Mar 2021 14:55:42 +0000
Message-ID: <116044.c797540629@nixpkgs.nixlore.dev>
In-Reply-To: <116044@nixpkgs.nixlore.dev>
References: <116044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116044#issuecomment-797540629
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116044` at 3126ebb1 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- clementine <https://gist.github.com/474be7f61e93b347f0a7f3a5cb209569>
- projectm <https://gist.github.com/14347d2203f5792ec702fd7cfa0835c3>

  3 suggestions:

- warning: fixup-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/fixup-phase.md>

`fixupPhase` should not be overridden, use `postFixup` instead.

Near pkgs/applications/audio/projectm/default.nix:43:3:
```
   |
43 |   fixupPhase = lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
   |   ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/audio/projectm/default.nix:59:5:
```
   |
59 |     maintainers = with lib.maintainers; [ ];
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl21` is a deprecated license, check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/applications/audio/projectm/default.nix:57:5:
```
   |
57 |     license = lib.licenses.lgpl21;
   |     ^
```
