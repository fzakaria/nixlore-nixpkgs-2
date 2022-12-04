From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] stdenv.mkDerivation: check that depsBuildX are executable on the build system
Date: Sun, 04 Dec 2022 02:40:26 +0000
Message-ID: <204387.c1336306285@nixpkgs.nixlore.dev>
In-Reply-To: <204387@nixpkgs.nixlore.dev>
References: <204387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204387#issuecomment-1336306285
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
nix-repl> o = lib.lists.last wine.nativeBuildInputs

nix-repl> o
«derivation /nix/store/i7ya4lqal0awbgxrabkq70gx56skvax5-i686-w64-mingw32-stage-final-gcc-wrapper-11.3.0.drv»

nix-repl> stdenv.buildPlatform.canExecute o.stdenv.hostPlatform
true

nix-repl> pkgsi686Linux.stdenv.buildPlatform.canExecute o.stdenv.hostPlatform
false
```


wine64 and wineWowPackages.full eval while wine(wine32) failsto eval https://github.com/NixOS/nixpkgs/blob/880d9982c8e43d4319340ed31e0cf7faacf26e5e/pkgs/applications/emulators/wine/packages.nix#L11
