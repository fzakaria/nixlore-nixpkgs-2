From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matrix-appservice-irc 0.26.1 -> 0.30.0
Date: Tue, 07 Sep 2021 23:00:03 +0000
Message-ID: <137035.c914679856@nixpkgs.nixlore.dev>
In-Reply-To: <137035@nixpkgs.nixlore.dev>
References: <137035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137035#issuecomment-914679856
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 137035` at db2264b4 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- matrix-appservice-irc
- nixos-install-tools

  3 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/development/node-packages/node-env.nix:410:14:
```
    |
410 |       inherit dontNpmInstall preRebuild unpackPhase buildPhase;
    |              ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

util-linux is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/node-packages/node-env.nix:402:7:
```
    |
402 |       buildInputs = [ tarWrapper python nodejs ]
    |       ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall`.

Near pkgs/development/node-packages/node-env.nix:417:7:
```
    |
417 |       installPhase = ''
    |       ^
```
--------

Result of `nixpkgs-review pr 137035` at db2264b4 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- matrix-appservice-irc
- nixos-install-tools
