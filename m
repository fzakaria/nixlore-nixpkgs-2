From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avocode: 4.11.1 -> 4.11.2
Date: Fri, 12 Feb 2021 03:40:10 +0000
Message-ID: <112852.c777948585@nixpkgs.nixlore.dev>
In-Reply-To: <112852@nixpkgs.nixlore.dev>
References: <112852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112852#issuecomment-777948585
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 112852` at 4caf8b9d run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- avocode <https://gist.github.com/28dcedcc6718d1b8d543b0777520ac27>

  2 suggestions:

- warning: attribute-typo <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/attribute-typo.md>

A likely typo in `libPath` argument was found, did you mean `prePatch`?

Near pkgs/applications/graphics/avocode/default.nix:15:3:
```
   |
15 |   libPath = lib.makeLibraryPath (with xorg; [
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/graphics/avocode/default.nix:71:3:
```
   |
71 |   installPhase = ''
   |   ^
```
