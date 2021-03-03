From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] liquidprompt: 2.0.0 -> 2.0.2
Date: Wed, 03 Mar 2021 02:32:57 +0000
Message-ID: <114937.c789380082@nixpkgs.nixlore.dev>
In-Reply-To: <114937@nixpkgs.nixlore.dev>
References: <114937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114937#issuecomment-789380082
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114937` at af4c901a run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- liquidprompt <https://gist.github.com/36317688e552e3bedb78910f686a21c0>

  2 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/shells/liquidprompt/default.nix:14:3:
```
   |
14 |   installPhase = ''
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`agpl3` is a deprecated license, check if project uses `agpl3Plus` or `agpl3Only` and change `meta.license` accordingly.

Near pkgs/shells/liquidprompt/default.nix:28:5:
```
   |
28 |     license = licenses.agpl3;
   |     ^
```
