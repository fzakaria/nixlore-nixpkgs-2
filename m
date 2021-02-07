From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-cinnabar: 0.5.4 -> 0.5.6
Date: Sun, 07 Feb 2021 20:30:25 +0000
Message-ID: <112329.c774755188@nixpkgs.nixlore.dev>
In-Reply-To: <112329@nixpkgs.nixlore.dev>
References: <112329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112329#issuecomment-774755188
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 112329` at 79768cc9 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- git-cinnabar <https://gist.github.com/87331d8409e753c8a76e18ff6ed1a6d1>

  2 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/version-management/git-and-tools/git-cinnabar/default.nix:29:3:
```
   |
29 |   installPhase = ''
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/version-management/git-and-tools/git-cinnabar/default.nix:46:5:
```
   |
46 |     license = licenses.gpl2;
   |     ^
```
