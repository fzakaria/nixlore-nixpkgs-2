From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.05] redmine: 4.2.1 -> 4.2.2
Date: Sun, 15 Aug 2021 16:50:21 +0000
Message-ID: <134083.c899080472@nixpkgs.nixlore.dev>
In-Reply-To: <134083@nixpkgs.nixlore.dev>
References: <134083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134083#issuecomment-899080472
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 134083` at ee2569ff run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- nixos-install-tools
- redmine

--------

Result of `nixpkgs-review pr 134083` at ee2569ff run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- nixos-install-tools
- redmine

  4 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/version-management/redmine/default.nix:34:5:
```
   |
34 |     installPhase = ''
   |     ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/applications/version-management/redmine/default.nix:29:5:
```
   |
29 |     buildPhase = ''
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
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

bundler is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/version-management/redmine/default.nix:23:5:
```
   |
23 |     buildInputs = [ rubyEnv rubyEnv.wrappedRuby rubyEnv.bundler ];
   |     ^
```
