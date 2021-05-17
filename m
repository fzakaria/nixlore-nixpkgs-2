From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rust-bindgen: Update cargoSha256
Date: Mon, 17 May 2021 10:58:11 +0000
Message-ID: <123349.c842227562@nixpkgs.nixlore.dev>
In-Reply-To: <123349@nixpkgs.nixlore.dev>
References: <123349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123349#issuecomment-842227562
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123349` at d9c1d0f1 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- rust-bindgen

  2 suggestions:

- warning: duplicate-check-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/duplicate-check-inputs.md>

Dependencies listed in `propagatedBuildInputs` should not be repeated in `checkInputs`.

Detected duplicates:

- clang-wrapper-7.1.0

Near pkgs/development/tools/rust/bindgen/default.nix:40:3:
```
   |
40 |   checkInputs =
   |   ^
```
Near pkgs/development/tools/rust/bindgen/default.nix:27:3:
```
   |
27 |   propagatedBuildInputs = [ clang ]; # to populate NIX_CXXSTDLIB_COMPILE
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`configurePhase` should probably contain `runHook preConfigure` and `runHook postConfigure`.

Near pkgs/build-support/rust/default.nix:133:3:
```
    |
133 |   configurePhase = args.configurePhase or ''
    |   ^
```
