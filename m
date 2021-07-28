From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/47] Python: further migrate packages from 2 to 3
Date: Wed, 28 Jul 2021 08:33:31 +0000
Message-ID: <131719.c888122583@nixpkgs.nixlore.dev>
In-Reply-To: <131719@nixpkgs.nixlore.dev>
References: <131719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131719#issuecomment-888122583
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 131719` at 238fa78d run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  14 packages marked as broken and skipped:

- python38Packages.ignite
- python38Packages.pytorchWithCuda
- python38Packages.spacy
- python38Packages.spacy-transformers
- python38Packages.tensorflowWithCuda
- python38Packages.textacy
- python39Packages.ignite
- python39Packages.pytorchWithCuda
- python39Packages.spacy
- python39Packages.spacy-transformers
- python39Packages.tensorflowWithCuda
- python39Packages.textacy
- rocm-opencl-icd
- rocm-opencl-runtime

  2 packages failed to build:

- appleseed <https://gist.github.com/f214fc512019da9fe9863768a31f47d6>
- osl <https://gist.github.com/547adbc7f75f0cbbb2a9108beebd48f5>

  532 packages skipped due to time constraints:

- ansible (ansible_2_11 ,python39Packages.ansible-core)
- ansible-lint (python39Packages.ansible-lint)
- ansible_2_10 (python39Packages.ansible-base)
- apacheHttpdPackages.mod_tile (apacheHttpdPackages_2_4.mod_tile)
- appdaemon
- apprise (python39Packages.apprise)
- azure-cli
- beancount (python39Packages.beancount)
- beets
- beetsExternalPlugins.alternatives
- ...

  30 packages built successfully:

- coccinelle
- flowblade
- hammer
- libsigrok
- libsigrok_0_3
- lkl
- lyx
- matrix-appservice-discord
- maxima
- maxima-ecl
- mergerfs-tools
- mlt
- moosefs
- neard
- python38Packages.aprslib
- python38Packages.mlt
- python38Packages.mox3
- python38Packages.requests-mock
- python38Packages.subunit
- python38Packages.testrepository
- python39Packages.aprslib
- python39Packages.mlt
- python39Packages.mox3
- python39Packages.requests-mock
- python39Packages.sqlalchemy_migrate
- python39Packages.subunit
- python39Packages.testrepository
- sigrok-cli
- subunit
- yder

  3 suggestions:

- warning: name-and-version <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md>

Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/applications/science/math/maxima/default.nix:17:3:
```
   |
17 |   name = "${name}-${version}";
   |   ^
```
Near pkgs/applications/science/math/maxima/default.nix:16:10:
```
   |
16 |   inherit version;
   |          ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/subunit/default.nix:17:20:
```
   |
17 |   inherit (subunit) name src meta;
   |                    ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/science/math/maxima/default.nix:106:5:
```
    |
106 |     license = lib.licenses.gpl2;
    |     ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 131719` at 238fa78d run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- appleseed <https://gist.github.com/3b98296633cc8dd8fe7e1fd44c738448>
- osl <https://gist.github.com/f914e8c3f9c70bfa57f0688b8405f451>

  554 packages skipped due to time constraints:

- ansible (ansible_2_11 ,python39Packages.ansible-core)
- ansible-lint (python39Packages.ansible-lint)
- ansible_2_10 (python39Packages.ansible-base)
- apacheHttpdPackages.mod_tile (apacheHttpdPackages_2_4.mod_tile)
- appdaemon
- apprise (python39Packages.apprise)
- azure-cli
- beancount (python39Packages.beancount)
- beets
- beetsExternalPlugins.alternatives
- ...

  32 packages built successfully:

- coccinelle
- flowblade
- hammer
- ja2-stracciatella
- libsigrok
- libsigrok_0_3
- lkl
- matrix-appservice-discord
- maxima
- maxima-ecl
- mergerfs-tools
- mlt
- moosefs
- neard
- orcania
- python38Packages.aprslib
- python38Packages.mlt
- python38Packages.mox3
- python38Packages.requests-mock
- python38Packages.sqlalchemy_migrate
- python38Packages.subunit
- python38Packages.testrepository
- python39Packages.aprslib
- python39Packages.mlt
- python39Packages.mox3
- python39Packages.requests-mock
- python39Packages.sqlalchemy_migrate
- python39Packages.subunit
- python39Packages.testrepository
- sigrok-cli
- subunit
- yder

  27 suggestions:

- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

doxygen is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/tools/libsigrok/default.nix:21:3:
```
   |
21 |   buildInputs = [ libzip glib libusb1 libftdi1 check libserialport
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/servers/neard/default.nix:34:5:
```
   |
34 |     license     = licenses.gpl2;
   |     ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

pkg-config is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/tools/misc/coccinelle/default.nix:12:3:
```
   |
12 |   buildInputs = with ocamlPackages; [
   |   ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/tools/parsing/hammer/default.nix:18:3:
```
   |
18 |   meta = with lib; {
   |   ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/compilers/llvm/rocm/clang.nix:68:5:
```
   |
68 |     maintainers = with maintainers; [ ];
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/science/math/maxima/default.nix:106:5:
```
    |
106 |     license = lib.licenses.gpl2;
    |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/development/tools/parsing/hammer/default.nix:29:5:
```
   |
29 |     license = licenses.gpl2;
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/virtualization/lkl/default.nix:65:5:
```
   |
65 |     license     = licenses.gpl2;
   |     ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

yarn is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/tools/yarn2nix-moretea/yarn2nix/default.nix:294:7:
```
    |
294 |       buildInputs = [ yarn nodejs rsync ] ++ extraBuildInputs;
    |       ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`checkPhase` should probably contain `runHook preCheck` and `runHook postCheck`.

Near pkgs/development/libraries/science/biology/mirtk/default.nix:23:3:
```
   |
23 |   checkPhase = ''
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/tools/filesystems/moosefs/default.nix:54:5:
```
   |
54 |     license = licenses.gpl2;
   |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/subunit/default.nix:21:3:
```
   |
21 |   meta = with lib; {
   |   ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

bc is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/misc/lyx/default.nix:16:3:
```
   |
16 |   buildInputs = [
   |   ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

python3.pkgs.wrapPython is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/libraries/subunit/default.nix:15:3:
```
   |
15 |   buildInputs = [ check cppunit perl python3Packages.wrapPython ];
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/servers/matrix-appservice-discord/default.nix:39:3:
```
   |
39 |   buildPhase = ''
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/development/tools/misc/coccinelle/default.nix:37:5:
```
   |
37 |     license = lib.licenses.gpl2;
   |     ^
```
- warning: name-and-version <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md>

Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/applications/science/math/maxima/default.nix:17:3:
```
   |
17 |   name = "${name}-${version}";
   |   ^
```
Near pkgs/applications/science/math/maxima/default.nix:16:10:
```
   |
16 |   inherit version;
   |          ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

makeWrapper is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/misc/lyx/default.nix:16:3:
```
   |
16 |   buildInputs = [
   |   ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

rsync is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/tools/yarn2nix-moretea/yarn2nix/default.nix:294:7:
```
    |
294 |       buildInputs = [ yarn nodejs rsync ] ++ extraBuildInputs;
    |       ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`checkPhase` should probably contain `runHook preCheck` and `runHook postCheck`.

Near pkgs/servers/matrix-appservice-discord/default.nix:45:3:
```
   |
45 |   checkPhase = ''
   |   ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/subunit/default.nix:17:20:
```
   |
17 |   inherit (subunit) name src meta;
   |                    ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/games/ja2-stracciatella/default.nix:35:5:
```
   |
35 |     ./remove-rust-buildstep.patch
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl21` is a deprecated license, please check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/mapnik/default.nix:97:5:
```
   |
97 |     license = licenses.lgpl21;
   |     ^
```
- warning: unused-argument

Unused argument: `fetchFromGitHub`.
Near pkgs/development/compilers/llvm/rocm/clang.nix:2:3:
```
  |
2 | , fetchFromGitHub
  |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/virtualization/lkl/default.nix:27:3:
```
   |
27 |   installPhase = ''
   |   ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/games/ja2-stracciatella/default.nix:57:3:
```
   |
57 |   meta = {
   |   ^
```
- error: no-flags-spaces <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-flags-spaces.md>

`makeFlags` cannot contain spaces, please use `makeFlagsArray` in Bash.

Near pkgs/applications/virtualization/lkl/default.nix:47:3:
```
   |
47 |   makeFlags = [
   |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
