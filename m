From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] genymotion: 2.8.0 -> 3.2.1
Date: Sat, 07 Aug 2021 23:55:20 +0000
Message-ID: <133050.c894719823@nixpkgs.nixlore.dev>
In-Reply-To: <133050@nixpkgs.nixlore.dev>
References: <133050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133050#issuecomment-894719823
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 133050` at da800123 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- genymotion

  3 suggestions:

- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

which is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/mobile/genymotion/default.nix:22:3:
```
   |
22 |   buildInputs = [ which xdg-utils ];
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/mobile/genymotion/default.nix:36:3:
```
   |
36 |   installPhase = ''
   |   ^
```
- warning: fixup-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/fixup-phase.md>

`fixupPhase` should not be overridden, use `postFixup` instead.

Near pkgs/development/mobile/genymotion/default.nix:42:3:
```
   |
42 |   fixupPhase = ''
   |   ^
```
