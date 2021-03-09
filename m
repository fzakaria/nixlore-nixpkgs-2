From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] recoll: 1.27.12 -> 1.28.6
Date: Tue, 09 Mar 2021 12:27:03 +0000
Message-ID: <115512.c793813299@nixpkgs.nixlore.dev>
In-Reply-To: <115512@nixpkgs.nixlore.dev>
References: <115512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115512#issuecomment-793813299
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 115512` at 8789af14 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- recoll <https://gist.github.com/ec91d395a7fb52bc1f06980804ca01da>

  4 suggestions:

- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

bison is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/search/recoll/default.nix:53:3:
```
   |
53 |   buildInputs = with python3Packages; [
   |   ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

which is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/search/recoll/default.nix:53:3:
```
   |
53 |   buildInputs = with python3Packages; [
   |   ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

yacc is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/search/recoll/default.nix:53:3:
```
   |
53 |   buildInputs = with python3Packages; [
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/search/recoll/default.nix:101:5:
```
    |
101 |     license = licenses.gpl2;
    |     ^
```
