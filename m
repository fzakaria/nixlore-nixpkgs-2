From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stellar-core: 0.5.1 -> 17.0.0
Date: Sun, 16 May 2021 22:29:20 +0000
Message-ID: <123294.c841886604@nixpkgs.nixlore.dev>
In-Reply-To: <123294@nixpkgs.nixlore.dev>
References: <123294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123294#issuecomment-841886604
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123294` at d44c5319 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- stellar-core <https://gist.github.com/a1336fd05080ca7fcfb508297b2d493c>

  5 suggestions:

- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

autoconf is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/blockchains/stellar-core.nix:20:3:
```
   |
20 |   buildInputs = [ autoconf automake libtool git ];
   |   ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/applications/blockchains/stellar-core.nix:24:15:
```
   |
24 |   patches = [ ./stellar-core-dirty-version.patch ];
   |               ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

libtool is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/blockchains/stellar-core.nix:20:3:
```
   |
20 |   buildInputs = [ autoconf automake libtool git ];
   |   ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

git is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/blockchains/stellar-core.nix:20:3:
```
   |
20 |   buildInputs = [ autoconf automake libtool git ];
   |   ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

automake is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/blockchains/stellar-core.nix:20:3:
```
   |
20 |   buildInputs = [ autoconf automake libtool git ];
   |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
