From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hash-slinger: 2.7 -> 3.1
Date: Fri, 06 Aug 2021 08:42:12 +0000
Message-ID: <132865.c894105011@nixpkgs.nixlore.dev>
In-Reply-To: <132865@nixpkgs.nixlore.dev>
References: <132865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132865#issuecomment-894105011
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 132865` at 31caeccc run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- hash-slinger

  3 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/security/hash-slinger/default.nix:33:3:
```
   |
33 |   installPhase = ''
   |   ^
```
- warning: patch-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/patch-phase.md>

`patchPhase` should not be overridden, use `postPatch` instead.

Near pkgs/tools/security/hash-slinger/default.nix:23:3:
```
   |
23 |   patchPhase = ''
   |   ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

python2.pkgs.wrapPython is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/tools/security/hash-slinger/default.nix:19:3:
```
   |
19 |   buildInputs = [ pythonPackages.wrapPython ];
   |   ^
```
