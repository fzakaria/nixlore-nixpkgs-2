From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ecl: make sure boehmgc is available to gcc/linker
Date: Sun, 01 Aug 2021 06:50:11 +0000
Message-ID: <132269.c890463095@nixpkgs.nixlore.dev>
In-Reply-To: <132269@nixpkgs.nixlore.dev>
References: <132269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132269#issuecomment-890463095
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 132269` at 75b4fccf run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- ecl
- eql
- maxima-ecl

--------

Result of `nixpkgs-review pr 132269` at 75b4fccf run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages skipped due to time constraints:

- sage
- sageWithDoc

  3 packages built successfully:

- ecl
- eql
- maxima-ecl

  5 suggestions:

- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

autoconf is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/compilers/ecl/default.nix:32:10:
```
   |
32 |   inherit buildInputs propagatedBuildInputs;
   |          ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

automake is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/compilers/ecl/default.nix:32:10:
```
   |
32 |   inherit buildInputs propagatedBuildInputs;
   |          ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

makeWrapper is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/compilers/ecl/default.nix:32:10:
```
   |
32 |   inherit buildInputs propagatedBuildInputs;
   |          ^
```
- warning: name-and-version <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md>

Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/development/compilers/ecl/default.nix:31:14:
```
   |
31 |   inherit (s) name version;
   |              ^
```
Near pkgs/development/compilers/ecl/default.nix:31:14:
```
   |
31 |   inherit (s) name version;
   |              ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

libtool is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/compilers/ecl/default.nix:32:10:
```
   |
32 |   inherit buildInputs propagatedBuildInputs;
   |          ^
```
