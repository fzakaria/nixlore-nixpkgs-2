From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libtorch-bin: switch to CUDA 11.1, remove static libraries
Date: Mon, 08 Mar 2021 09:01:43 +0000
Message-ID: <115389.c792596422@nixpkgs.nixlore.dev>
In-Reply-To: <115389@nixpkgs.nixlore.dev>
References: <115389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115389#issuecomment-792596422
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 115389` at e8e5d07c run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- libtorch-bin <https://gist.github.com/8ebc4bf02991f66f1e5f2c7d500cf833>

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/libraries/science/math/libtorch/bin.nix:39:3:
```
   |
39 |   installPhase = ''
   |   ^
```
