From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] New tools
Date: Sun, 14 Mar 2021 06:02:20 +0000
Message-ID: <116283.c798840444@nixpkgs.nixlore.dev>
In-Reply-To: <116283@nixpkgs.nixlore.dev>
References: <116283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116283#issuecomment-798840444
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116283` at 584cec47 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages built successfully:

- castxml <https://gist.github.com/91d1d404d1ccc0d3214f60bdf8185707>
- m2r <https://gist.github.com/89a4e794197a492b668444b6be2b6479>
- md4c <https://gist.github.com/804db506d9dfd53c6dba54f1074bcc66>
- python38Packages.pygccxml <https://gist.github.com/767f3f2ff1b237b0ce0b8dc4a5c0e144>
- python39Packages.pygccxml <https://gist.github.com/63dafd3ebd8330cf050e96f4d1eef6e5>
- xmldiff <https://gist.github.com/6509c8d9db80c9aebed8311a4d33d33a>

  3 suggestions:

- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

llvm is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/tools/castxml/default.nix:37:3:
```
   |
37 |   buildInputs = [
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`checkPhase` should probably contain `runHook preCheck` and `runHook postCheck`.

Near pkgs/development/tools/castxml/default.nix:52:3:
```
   |
52 |   checkPhase = ''
   |   ^
```
- warning: unused-argument

Unused argument: `stdenv`.
Near pkgs/tools/text/xml/xmldiff/default.nix:2:3:
```
  |
2 | , stdenv
  |   ^
```
--------

Result of `nixpkgs-review pr 116283` at 584cec47 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build (new failures):

- python38Packages.pygccxml <https://gist.github.com/866c647fc8ad024db39493139cb61f4e>
- python39Packages.pygccxml <https://gist.github.com/67717891bcd0cd3d29146507ca437225>

  4 packages built successfully:

- castxml <https://gist.github.com/344f8a1de827839bc981a5b60f50ea84>
- m2r <https://gist.github.com/fef7d1b3a5a422d7f94184788c0a8f82>
- md4c <https://gist.github.com/4108d495d9907398ee2977d62e035f8d>
- xmldiff <https://gist.github.com/243650b5ecdb5da6d8b1daa702a81876>

  3 suggestions:

- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

llvm is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/tools/castxml/default.nix:37:3:
```
   |
37 |   buildInputs = [
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`checkPhase` should probably contain `runHook preCheck` and `runHook postCheck`.

Near pkgs/development/tools/castxml/default.nix:52:3:
```
   |
52 |   checkPhase = ''
   |   ^
```
- warning: unused-argument

Unused argument: `stdenv`.
Near pkgs/tools/text/xml/xmldiff/default.nix:2:3:
```
  |
2 | , stdenv
  |   ^
```
