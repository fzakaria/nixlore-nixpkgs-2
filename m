From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Elixir update
Date: Wed, 28 Jul 2021 10:21:03 +0000
Message-ID: <131769.c888195730@nixpkgs.nixlore.dev>
In-Reply-To: <131769@nixpkgs.nixlore.dev>
References: <131769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131769#issuecomment-888195730
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 131769` at 4dd2c465 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- pleroma <https://gist.github.com/3fa36eca9705ae78bb26541c1829ce7c>

  3 packages built successfully:

- elixir (elixir_1_12)
- elixir_ls
- plausible

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 131769` at 3db38f72 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages built successfully:

- elixir (elixir_1_12)
- elixir_ls
- mix2nix
- plausible
- pleroma

  1 suggestion:

- warning: name-and-version <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md>

Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/development/interpreters/elixir/generic-builder.nix:28:3:
```
   |
28 |   name = "${baseName}-${version}";
   |   ^
```
Near pkgs/development/interpreters/elixir/generic-builder.nix:30:10:
```
   |
30 |   inherit src version debugInfo;
   |          ^
```
