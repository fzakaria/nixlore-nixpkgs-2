From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openrussian-cli: init at 1.0.0
Date: Wed, 21 Apr 2021 02:28:49 +0000
Message-ID: <120012.c823727701@nixpkgs.nixlore.dev>
In-Reply-To: <120012@nixpkgs.nixlore.dev>
References: <120012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120012#issuecomment-823727701
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120012` at ca3681e1 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- openrussian-cli

  3 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall`.

Near pkgs/misc/openrussian-cli/default.nix:38:3:
```
   |
38 |   installPhase = ''
   |   ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

makeWrapper is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/misc/openrussian-cli/default.nix:22:3:
```
   |
22 |   buildInputs = [ makeWrapper ] ++ luaLibs;
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/misc/openrussian-cli/default.nix:58:5:
```
   |
58 |     license     = with licenses; [ gpl3 mit cc-by-sa-40 ];
   |     ^
```
--------

Result of `nixpkgs-review pr 120012` at ca3681e1 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- openrussian-cli
