From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] heimdall-gui: fix darwin build
Date: Sun, 16 May 2021 09:33:10 +0000
Message-ID: <123215.c841792198@nixpkgs.nixlore.dev>
In-Reply-To: <123215@nixpkgs.nixlore.dev>
References: <123215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123215#issuecomment-841792198
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123215` at f9419f14 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- heimdall-gui

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/misc/heimdall/default.nix:34:3:
```
   |
34 |   installPhase = lib.optionalString stdenv.isDarwin ''
   |   ^
```
