From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ly: 0.2.1 -> 0.5.2.1-1
Date: Fri, 26 Mar 2021 03:33:36 +0000
Message-ID: <117646.c807911057@nixpkgs.nixlore.dev>
In-Reply-To: <117646@nixpkgs.nixlore.dev>
References: <117646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117646#issuecomment-807911057
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117646` at 43c0dc3a run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- ly

  2 suggestions:

- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

git is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/display-managers/ly/default.nix:13:3:
```
   |
13 |   buildInputs = [ stdenv libxcb git linux-pam ncurses ];
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/display-managers/ly/default.nix:23:3:
```
   |
23 |   installPhase = ''
   |   ^
```
