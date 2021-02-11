From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sourcetrail: fix darwin build
Date: Thu, 11 Feb 2021 17:53:30 +0000
Message-ID: <112795.c777676452@nixpkgs.nixlore.dev>
In-Reply-To: <112795@nixpkgs.nixlore.dev>
References: <112795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112795#issuecomment-777676452
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 112795` at b88db97d run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- sourcetrail <https://gist.github.com/eb59a92e1d746d7b86ba3e61c8178372>

  3 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`checkPhase` should probably contain `runHook preCheck` and `runHook postCheck`.

Near pkgs/development/tools/sourcetrail/default.nix:234:3:
```
    |
234 |   checkPhase = ''
    |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/tools/sourcetrail/default.nix:170:3:
```
    |
170 |   installPhase = ''
    |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/development/tools/sourcetrail/default.nix:264:5:
```
    |
264 |     license = licenses.gpl3;
    |     ^
```
