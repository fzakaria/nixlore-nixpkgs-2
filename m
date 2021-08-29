From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sstp: 1.0.13 -> 1.0.15
Date: Sun, 29 Aug 2021 05:44:38 +0000
Message-ID: <135965.c907733200@nixpkgs.nixlore.dev>
In-Reply-To: <135965@nixpkgs.nixlore.dev>
References: <135965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135965#issuecomment-907733200
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 135965` at bfeebdf0 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- networkmanager-sstp
- sstp

  2 suggestions:

- warning: patch-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/patch-phase.md>

`patchPhase` should not be overridden, use `postPatch` instead.

Near pkgs/tools/networking/sstp/default.nix:12:3:
```
   |
12 |   patchPhase =
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/tools/networking/sstp/default.nix:32:5:
```
   |
32 |     license = lib.licenses.gpl2;
   |     ^
```
