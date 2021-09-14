From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-bindgen: 0.57.0 -> 0.59.1
Date: Tue, 14 Sep 2021 12:03:39 +0000
Message-ID: <137780.c919084740@nixpkgs.nixlore.dev>
In-Reply-To: <137780@nixpkgs.nixlore.dev>
References: <137780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137780#issuecomment-919084740
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 137780` at b206d6af run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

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

Near pkgs/build-support/rust/default.nix:139:3:
```
    |
139 |   configurePhase = args.configurePhase or ''
    |   ^
```
