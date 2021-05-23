From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firebird: 4.0.0-rc1 -> 4.0.0
Date: Sun, 23 May 2021 13:08:43 +0000
Message-ID: <124147.c846560671@nixpkgs.nixlore.dev>
In-Reply-To: <124147@nixpkgs.nixlore.dev>
References: <124147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124147#issuecomment-846560671
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 124147` at fe2b3937 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages failed to build:

- fileshelter <https://gist.github.com/ac9a152614adac7e72e2110c8b67ce7c>
- firebird <https://gist.github.com/88cfd542bb7fc0c51cdc333c0671a748> (firebird_4)
- flamerobin <https://gist.github.com/49b003de166f79a1894705f182b7edcf>
- wt <https://gist.github.com/bd4c05f6e5a97455d3eb2841a676307c> (wt4)
- wt3 <https://gist.github.com/173298082c9e700ff01ec133f96cfcce>

  1 suggestion:

- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

unzip is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/servers/firebird/default.nix:81:5:
```
   |
81 |     buildInputs = base.buildInputs ++ [ zlib unzip libtommath libtomcrypt ];
   |     ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 124147` at fe2b3937 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- firebird <https://gist.github.com/daa293ef1947a241cfc869c8cf523ffb> (firebird_4)
- flamerobin <https://gist.github.com/3d6a1d582244df2041f09556b5ed9385>
- wt <https://gist.github.com/a1ed76bb2fc94388877db066da4f3ce3> (wt4)
- wt3 <https://gist.github.com/351f8d16622329196ed1b66cb1ac59b2>

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
