From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] satysfi: 0.0.5 -> 0.0.6
Date: Mon, 08 Feb 2021 14:05:43 +0000
Message-ID: <112399.c775173569@nixpkgs.nixlore.dev>
In-Reply-To: <112399@nixpkgs.nixlore.dev>
References: <112399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112399#issuecomment-775173569
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 112399` at c0d9f38b run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- satysfi <https://gist.github.com/1131f614c89183d5aeefce3f2f247dce>

  2 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/typesetting/satysfi/default.nix:60:5:
```
   |
60 |     installPhase = ''
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl3` is a deprecated license, check if project uses `lgpl3Plus` or `lgpl3Only` and change `meta.license` accordingly.

Near pkgs/tools/typesetting/satysfi/default.nix:74:7:
```
   |
74 |       license = licenses.lgpl3;
   |       ^
```
