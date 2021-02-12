From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libhdhomerun: 20200907 -> 20210210
Date: Fri, 12 Feb 2021 16:17:04 +0000
Message-ID: <112915.c778290831@nixpkgs.nixlore.dev>
In-Reply-To: <112915@nixpkgs.nixlore.dev>
References: <112915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112915#issuecomment-778290831
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 112915` at a4fd9fd4 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built:

- hdhomerun-config-gui <https://gist.github.com/3e567ec0c8f72cbc7daa78e0edcc82c1>
- kodiPlugins.pvr-hdhomerun <https://gist.github.com/adbe3327904c1aed89ad17b45c5192a3>
- libhdhomerun <https://gist.github.com/3c420d11b0efa350705c965961256ddd>

  2 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/libraries/libhdhomerun/default.nix:21:3:
```
   |
21 |   installPhase = ''
   |   ^
```
- warning: patch-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/patch-phase.md>

`patchPhase` should not be overridden, use `postPatch` instead.

Near pkgs/development/libraries/libhdhomerun/default.nix:16:3:
```
   |
16 |   patchPhase = lib.optionalString stdenv.isDarwin ''
   |   ^
```
