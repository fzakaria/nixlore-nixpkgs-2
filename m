From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xtrt: init at 61884fb
Date: Wed, 17 Feb 2021 01:15:42 +0000
Message-ID: <113352.c780226750@nixpkgs.nixlore.dev>
In-Reply-To: <113352@nixpkgs.nixlore.dev>
References: <113352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113352#issuecomment-780226750
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113352` at 9e742f5a run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- xtrt <https://gist.github.com/e81bfc80a9d72a735246ac343c4a0adb>

  2 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/archivers/xtrt/default.nix:23:3:
```
   |
23 |   installPhase = ''
   |   ^
```
- warning: patch-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/patch-phase.md>

`patchPhase` should not be overridden, use `postPatch` instead.

Near pkgs/tools/archivers/xtrt/default.nix:14:3:
```
   |
14 |   patchPhase = ''
   |   ^
```
