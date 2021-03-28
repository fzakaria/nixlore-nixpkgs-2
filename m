From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] redmine: 4.1.2 -> 4.2.0
Date: Sun, 28 Mar 2021 21:51:03 +0000
Message-ID: <117910.c808964910@nixpkgs.nixlore.dev>
In-Reply-To: <117910@nixpkgs.nixlore.dev>
References: <117910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117910#issuecomment-808964910
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117910` at e5e6a6bf run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- redmine <https://gist.github.com/2de1a81e50486ba22b4dda262e64f23f>

  4 suggestions:

- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

bundler is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/version-management/redmine/default.nix:23:5:
```
   |
23 |     buildInputs = [ rubyEnv rubyEnv.wrappedRuby rubyEnv.bundler ];
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/version-management/redmine/default.nix:49:7:
```
   |
49 |       license = licenses.gpl2;
   |       ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/applications/version-management/redmine/default.nix:29:5:
```
   |
29 |     buildPhase = ''
   |     ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/version-management/redmine/default.nix:34:5:
```
   |
34 |     installPhase = ''
   |     ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.

--------

Result of `nixpkgs-review pr 117910` at e5e6a6bf run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- redmine <https://gist.github.com/aa53377bf891f8da8d274fedc5731acd>

  4 suggestions:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/version-management/redmine/default.nix:49:7:
```
   |
49 |       license = licenses.gpl2;
   |       ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/applications/version-management/redmine/default.nix:29:5:
```
   |
29 |     buildPhase = ''
   |     ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/version-management/redmine/default.nix:34:5:
```
   |
34 |     installPhase = ''
   |     ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

bundler is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/version-management/redmine/default.nix:23:5:
```
   |
23 |     buildInputs = [ rubyEnv rubyEnv.wrappedRuby rubyEnv.bundler ];
   |     ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.
