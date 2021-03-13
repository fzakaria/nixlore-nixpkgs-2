From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clightd: 5.1 -> 5.2
Date: Sat, 13 Mar 2021 04:06:40 +0000
Message-ID: <116136.c797862364@nixpkgs.nixlore.dev>
In-Reply-To: <116136@nixpkgs.nixlore.dev>
References: <116136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116136#issuecomment-797862364
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116136` at 16431814 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- clight <https://gist.github.com/7431d7f0d103cda70ed00372dd753429>
- clightd <https://gist.github.com/fa96de28294916610b3dcb181f5cbbca>

  3 suggestions:

- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

util-linux is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/misc/clight/clightd.nix:48:3:
```
   |
48 |   buildInputs = with lib; [
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/misc/clight/clightd.nix:74:5:
```
   |
74 |     license = licenses.gpl3;
   |     ^
```
- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/applications/misc/clight/clightd.nix:1:33:
```
  |
1 | { lib, stdenv, fetchFromGitHub, fetchpatch
  |                                 ^
```
--------

Result of `nixpkgs-review pr 116136` at 16431814 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- clight <https://gist.github.com/978a951f0bc37154d3255cbf8e998da4>
- clightd <https://gist.github.com/c208b6d272a58dfc173dbbac3ca5662e>

  3 suggestions:

- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

util-linux is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/misc/clight/clightd.nix:48:3:
```
   |
48 |   buildInputs = with lib; [
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/misc/clight/clightd.nix:74:5:
```
   |
74 |     license = licenses.gpl3;
   |     ^
```
- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/applications/misc/clight/clightd.nix:1:33:
```
  |
1 | { lib, stdenv, fetchFromGitHub, fetchpatch
  |                                 ^
```
