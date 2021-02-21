From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bdf2psf: 1.200 -> 1.201
Date: Sun, 21 Feb 2021 08:21:15 +0000
Message-ID: <113883.c782819075@nixpkgs.nixlore.dev>
In-Reply-To: <113883@nixpkgs.nixlore.dev>
References: <113883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113883#issuecomment-782819075
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113883` at 2e73ee0c run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- bdf2psf <https://gist.github.com/f06d0c19be8c5a60892b1b5553823a1e>

  2 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/misc/bdf2psf/default.nix:18:3:
```
   |
18 |   installPhase = "
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/tools/misc/bdf2psf/default.nix:29:5:
```
   |
29 |     license = licenses.gpl2;
   |     ^
```
