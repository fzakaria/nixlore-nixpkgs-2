From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] applications: deprecate phases
Date: Mon, 02 Aug 2021 23:37:29 +0000
Message-ID: <132468.c891402359@nixpkgs.nixlore.dev>
In-Reply-To: <132468@nixpkgs.nixlore.dev>
References: <132468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132468#issuecomment-891402359
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 132468` at f95cb05e run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- eagle7

  5 packages skipped due to time constraints:

- dropbox
- dropbox-cli
- epgstation
- firefox-beta-bin-unwrapped
- mate.caja-dropbox

  19 packages built successfully:

- bfg-repo-cleaner
- firefox-bin-unwrapped
- firefox-devedition-bin-unwrapped
- freenet
- git-annex-remote-rclone
- picard-tools
- quantomatic
- saw-tools
- scilab-bin
- sublime-merge
- sublime-merge-dev
- thunderbird-bin (thunderbird-bin-78)
- tremc
- varscan
- webtorrent_desktop
- win-qemu
- win-signed-gplpv-drivers
- win-spice
- win-virtio

  37 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/science/logic/saw-tools/default.nix:31:3:
```
   |
31 |   installPhase = ''
   |   ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/networking/p2p/freenet/default.nix:77:5:
```
   |
77 |     maintainers = [ ];
   |     ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/science/physics/quantomatic/default.nix:17:3:
```
   |
17 |   installPhase = ''
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/science/math/scilab-bin/default.nix:57:3:
```
   |
57 |   installPhase = ''
   |   ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/networking/mailreaders/thunderbird-bin/default.nix:185:5:
```
    |
185 |     maintainers = with lib.maintainers; [ ];
    |     ^
```
- warning: fixup-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/fixup-phase.md>

`fixupPhase` should not be overridden, use `postFixup` instead.

Near pkgs/applications/science/math/scilab-bin/default.nix:42:3:
```
   |
42 |   fixupPhase = ''
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/virtualization/driver/win-signed-gplpv-drivers/default.nix:44:5:
```
   |
44 |     license = licenses.gpl2;
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/version-management/git-and-tools/bfg-repo-cleaner/default.nix:44:7:
```
   |
44 |       license = licenses.gpl3;
   |       ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

util-linux is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/node-packages/node-env.nix:402:7:
```
    |
402 |       buildInputs = [ tarWrapper python nodejs ]
    |       ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/virtualization/driver/win-signed-gplpv-drivers/default.nix:28:3:
```
   |
28 |   installPhase = ''
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/applications/virtualization/driver/win-signed-gplpv-drivers/default.nix:21:3:
```
   |
21 |   buildPhase = ''
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/science/physics/quantomatic/default.nix:26:5:
```
   |
26 |     license = licenses.gpl3;
   |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/node-packages/node-env.nix:451:7:
```
    |
451 |       meta = {
    |       ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/video/webtorrent_desktop/default.nix:67:5:
```
   |
67 |     installPhase = ''
   |     ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/development/node-packages/node-env.nix:410:14:
```
    |
410 |       inherit dontNpmInstall preRebuild unpackPhase buildPhase;
    |              ^
```
- warning: name-and-version <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md>

Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/applications/virtualization/driver/win-qemu/default.nix:4:3:
```
  |
4 |   name = "win-qemu-0.1.105-1";
  |   ^
```
Near pkgs/applications/virtualization/driver/win-qemu/default.nix:5:3:
```
  |
5 |   version = "0.1.105-1";
  |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/networking/mailreaders/thunderbird-bin/default.nix:124:3:
```
    |
124 |   installPhase =
    |   ^
```
- warning: patch-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/patch-phase.md>

`patchPhase` should not be overridden, use `postPatch` instead.

Near pkgs/applications/networking/browsers/firefox-bin/default.nix:147:3:
```
    |
147 |   patchPhase = ''
    |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/science/biology/picard-tools/default.nix:17:3:
```
   |
17 |   installPhase = ''
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/version-management/sublime-merge/common.nix:92:3:
```
   |
92 |   installPhase = ''
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/virtualization/driver/win-qemu/default.nix:36:5:
```
   |
36 |     license = licenses.gpl2;
   |     ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/version-management/git-and-tools/bfg-repo-cleaner/default.nix:23:5:
```
   |
23 |     installPhase = ''
   |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/science/math/scilab-bin/default.nix:96:3:
```
   |
96 |   meta = {
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/version-management/git-and-tools/git-annex-remote-rclone/default.nix:17:3:
```
   |
17 |   installPhase = ''
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall`.

Near pkgs/development/node-packages/node-env.nix:417:7:
```
    |
417 |       installPhase = ''
    |       ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

wrapGAppsHook is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/networking/browsers/firefox-bin/default.nix:140:3:
```
    |
140 |   buildInputs = [ wrapGAppsHook gtk3 gnome.adwaita-icon-theme ];
    |   ^
```
- warning: name-and-version <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md>

Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/applications/virtualization/driver/win-signed-gplpv-drivers/default.nix:16:3:
```
   |
16 |   name = "gplpv-0.11.0.373";
   |   ^
```
Near pkgs/applications/virtualization/driver/win-signed-gplpv-drivers/default.nix:17:3:
```
   |
17 |   version = "0.11.0.373";
   |   ^
```
- warning: fixup-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/fixup-phase.md>

`fixupPhase` should not be overridden, use `postFixup` instead.

Near pkgs/applications/science/logic/saw-tools/default.nix:44:3:
```
   |
44 |   fixupPhase = ''
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/networking/p2p/freenet/default.nix:66:3:
```
   |
66 |   installPhase = ''
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/virtualization/driver/win-qemu/default.nix:18:3:
```
   |
18 |   installPhase =
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/networking/browsers/firefox-bin/default.nix:152:3:
```
    |
152 |   installPhase =
    |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/applications/virtualization/driver/win-qemu/default.nix:14:3:
```
   |
14 |   buildPhase = ''
   |   ^
```
- warning: name-and-version <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md>

Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/development/node-packages/node-env.nix:401:7:
```
    |
401 |       name = "${name}-${version}";
    |       ^
```
Near pkgs/development/node-packages/node-packages.nix:78321:5:
```
      |
78321 |     version = "1.7.5";
      |     ^
```
- warning: name-and-version <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md>

Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/applications/networking/p2p/freenet/default.nix:52:3:
```
   |
52 |   name = "freenet-${version}";
   |   ^
```
Near pkgs/applications/networking/p2p/freenet/default.nix:53:10:
```
   |
53 |   inherit version;
   |          ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/version-management/git-and-tools/git-annex-remote-rclone/default.nix:27:5:
```
   |
27 |     license = licenses.gpl3;
   |     ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/science/biology/varscan/default.nix:17:3:
```
   |
17 |   installPhase = ''
   |   ^
```
- warning: name-and-version <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md>

Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/applications/version-management/git-and-tools/bfg-repo-cleaner/default.nix:11:5:
```
   |
11 |     name = "bfg-repo-cleaner-${version}";
   |     ^
```
Near pkgs/applications/version-management/git-and-tools/bfg-repo-cleaner/default.nix:9:12:
```
  |
9 |     inherit version jarName;
  |            ^
```
--------

Result of `nixpkgs-review pr 132468` at f95cb05e run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- saw-tools <https://gist.github.com/dc0e21e24582bd330bb700880be67d22>

  12 packages built successfully:

- bfg-repo-cleaner
- epgstation
- freenet
- picard-tools
- quantomatic
- thunderbird-bin (thunderbird-bin-78)
- tremc
- varscan
- win-qemu
- win-signed-gplpv-drivers
- win-spice
- win-virtio

  13 suggestions:

- warning: fixup-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/fixup-phase.md>

`fixupPhase` should not be overridden, use `postFixup` instead.

Near pkgs/applications/science/logic/saw-tools/default.nix:44:3:
```
   |
44 |   fixupPhase = ''
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/virtualization/driver/win-signed-gplpv-drivers/default.nix:44:5:
```
   |
44 |     license = licenses.gpl2;
   |     ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/applications/virtualization/driver/win-qemu/default.nix:14:3:
```
   |
14 |   buildPhase = ''
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/virtualization/driver/win-signed-gplpv-drivers/default.nix:28:3:
```
   |
28 |   installPhase = ''
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/virtualization/driver/win-qemu/default.nix:18:3:
```
   |
18 |   installPhase =
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/applications/virtualization/driver/win-signed-gplpv-drivers/default.nix:21:3:
```
   |
21 |   buildPhase = ''
   |   ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/networking/p2p/freenet/default.nix:77:5:
```
   |
77 |     maintainers = [ ];
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/virtualization/driver/win-qemu/default.nix:36:5:
```
   |
36 |     license = licenses.gpl2;
   |     ^
```
- warning: name-and-version <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md>

Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/applications/networking/p2p/freenet/default.nix:52:3:
```
   |
52 |   name = "freenet-${version}";
   |   ^
```
Near pkgs/applications/networking/p2p/freenet/default.nix:53:10:
```
   |
53 |   inherit version;
   |          ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/science/logic/saw-tools/default.nix:31:3:
```
   |
31 |   installPhase = ''
   |   ^
```
- warning: name-and-version <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md>

Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/applications/virtualization/driver/win-qemu/default.nix:4:3:
```
  |
4 |   name = "win-qemu-0.1.105-1";
  |   ^
```
Near pkgs/applications/virtualization/driver/win-qemu/default.nix:5:3:
```
  |
5 |   version = "0.1.105-1";
  |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/networking/p2p/freenet/default.nix:66:3:
```
   |
66 |   installPhase = ''
   |   ^
```
- warning: name-and-version <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md>

Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/applications/virtualization/driver/win-signed-gplpv-drivers/default.nix:16:3:
```
   |
16 |   name = "gplpv-0.11.0.373";
   |   ^
```
Near pkgs/applications/virtualization/driver/win-signed-gplpv-drivers/default.nix:17:3:
```
   |
17 |   version = "0.11.0.373";
   |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
