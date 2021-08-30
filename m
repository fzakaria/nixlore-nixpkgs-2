From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] R: add memory profiling compile option
Date: Mon, 30 Aug 2021 18:33:51 +0000
Message-ID: <136200.c908586311@nixpkgs.nixlore.dev>
In-Reply-To: <136200@nixpkgs.nixlore.dev>
References: <136200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136200#issuecomment-908586311
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 136200` at 9ec4fb0c run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages marked as broken and skipped:

- python38Packages.cnvkit
- python39Packages.cnvkit
- spark

  3 packages failed to build:

- R <https://gist.github.com/a1c6d93d721f19e1624bba1e341a67d1>
- python38Packages.rpy2 <https://gist.github.com/beb6cc0882840cb52054f646b6b4ec0f>
- python39Packages.rpy2 <https://gist.github.com/985be38554253721d1be0731ce42a737>

  1 package skipped due to time constraints:

- rstudio

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 136200` at 9ec4fb0c run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- spark

  2 packages failed to build:

- python38Packages.cnvkit <https://gist.github.com/f664e03358113ca803603fd2355233c4>
- python39Packages.cnvkit <https://gist.github.com/2e8ea7575458e7f16d1fa73f547785cf>

  4 packages skipped due to time constraints:

- rstudio
- rstudioWrapper
- sage
- sageWithDoc

  7 packages built successfully:

- R
- diffoscope
- postgresql11Packages.plr
- postgresql12Packages.plr
- postgresqlPackages.plr (postgresql13Packages.plr)
- python38Packages.rpy2
- python39Packages.rpy2

  5 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/applications/science/math/R/default.nix:33:5:
```
   |
33 |     ./no-usr-local-search-paths.patch
   |     ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

bison is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/science/math/R/default.nix:26:3:
```
   |
26 |   buildInputs = [
   |   ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

which is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/science/math/R/default.nix:26:3:
```
   |
26 |   buildInputs = [
   |   ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/applications/science/math/R/default.nix:34:5:
```
   |
34 |     ./skip-check-for-aarch64.patch
   |     ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

pkg-config is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/science/math/R/default.nix:26:3:
```
   |
26 |   buildInputs = [
   |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
