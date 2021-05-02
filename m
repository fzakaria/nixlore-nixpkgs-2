From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ogre: Added SDL2 as a dependency
Date: Sun, 02 May 2021 10:24:20 +0000
Message-ID: <121487.c830785859@nixpkgs.nixlore.dev>
In-Reply-To: <121487@nixpkgs.nixlore.dev>
References: <121487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121487#issuecomment-830785859
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121487` at 8309374a run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- ogre <https://gist.github.com/0e46e2f36686eca89f91e0ec99f59668>
- ogrepaged <https://gist.github.com/01c8742465b1cdc210e2bc13d67bd9f5>

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.

--------

Result of `nixpkgs-review pr 121487` at 8309374a run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- ogre
- ogrepaged

  1 suggestion:

- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

cmake is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/libraries/ogre/default.nix:29:3:
```
   |
29 |   buildInputs =
   |   ^
```
