From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sc-im: 0.7.0 -> 0.8.0
Date: Fri, 19 Mar 2021 22:43:44 +0000
Message-ID: <116975.c803174873@nixpkgs.nixlore.dev>
In-Reply-To: <116975@nixpkgs.nixlore.dev>
References: <116975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116975#issuecomment-803174873
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116975` at 08a7427e run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- sc-im <https://gist.github.com/c7ca141d7f4b5bbe0af47f4aae967ab6>

  5 suggestions:

- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

bison is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/misc/sc-im/default.nix:15:3:
```
   |
15 |   buildInputs = [ yacc ncurses libxml2 libzip libxls ];
   |   ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

yacc is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/misc/sc-im/default.nix:15:3:
```
   |
15 |   buildInputs = [ yacc ncurses libxml2 libzip libxls ];
   |   ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/misc/sc-im/default.nix:39:5:
```
   |
39 |     maintainers = [ ];
   |     ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/applications/misc/sc-im/default.nix:17:3:
```
   |
17 |   buildPhase = ''
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/misc/sc-im/default.nix:31:3:
```
   |
31 |   installPhase = ''
   |   ^
```
