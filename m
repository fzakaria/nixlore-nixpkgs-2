From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdcc: 4.0.0 -> 4.1.0
Date: Sat, 17 Apr 2021 13:30:09 +0000
Message-ID: <119701.c821822943@nixpkgs.nixlore.dev>
In-Reply-To: <119701@nixpkgs.nixlore.dev>
References: <119701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119701#issuecomment-821822943
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 119701` at 65bb97ee run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages built successfully:

- glasgow (python38Packages.glasgow)
- libfx2 (python38Packages.fx2)
- python39Packages.fx2
- python39Packages.glasgow
- sdcc

  5 suggestions:

- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

autoconf is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/compilers/sdcc/default.nix:20:3:
```
   |
20 |   buildInputs = [ autoconf bison boost flex gputils texinfo zlib ];
   |   ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

yacc is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/compilers/sdcc/default.nix:20:3:
```
   |
20 |   buildInputs = [ autoconf bison boost flex gputils texinfo zlib ];
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/development/compilers/sdcc/default.nix:35:5:
```
   |
35 |     license = with licenses; if (gputils == null) then gpl2 else unfreeRedistributable;
   |     ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

bison is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/compilers/sdcc/default.nix:20:3:
```
   |
20 |   buildInputs = [ autoconf bison boost flex gputils texinfo zlib ];
   |   ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

flex is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/compilers/sdcc/default.nix:20:3:
```
   |
20 |   buildInputs = [ autoconf bison boost flex gputils texinfo zlib ];
   |   ^
```
