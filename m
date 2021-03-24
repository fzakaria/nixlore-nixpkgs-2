From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] koka: init at 2.1.1
Date: Wed, 24 Mar 2021 06:24:44 +0000
Message-ID: <117447.c805537180@nixpkgs.nixlore.dev>
In-Reply-To: <117447@nixpkgs.nixlore.dev>
References: <117447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117447#issuecomment-805537180
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117447` at c80387e9 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- koka

  1 suggestion:

- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

cmake is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/haskell-modules/generic-builder.nix:308:3:
```
    |
308 |   buildInputs = otherBuildInputs ++ optionals (!isLibrary) propagatedBuildInputs;
    |   ^
```
--------

Result of `nixpkgs-review pr 117447` at c80387e9 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- koka

  1 suggestion:

- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

cmake is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/haskell-modules/generic-builder.nix:308:3:
```
    |
308 |   buildInputs = otherBuildInputs ++ optionals (!isLibrary) propagatedBuildInputs;
    |   ^
```
