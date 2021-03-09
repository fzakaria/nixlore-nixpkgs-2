From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-bindgen: 0.55.1 -> 0.57.0
Date: Tue, 09 Mar 2021 16:54:02 +0000
Message-ID: <115535.c794156440@nixpkgs.nixlore.dev>
In-Reply-To: <115535@nixpkgs.nixlore.dev>
References: <115535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115535#issuecomment-794156440
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 115535` at abf7ed76 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- rust-bindgen <https://gist.github.com/197b23588b78241cb62ff40da8ce1a80>

  1 suggestion:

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
