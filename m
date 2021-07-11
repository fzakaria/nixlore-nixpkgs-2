From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] idutils: fix by using latest gnulib
Date: Sun, 11 Jul 2021 03:08:22 +0000
Message-ID: <129904.c877734020@nixpkgs.nixlore.dev>
In-Reply-To: <129904@nixpkgs.nixlore.dev>
References: <129904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129904#issuecomment-877734020
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 129904` at b04f4548 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package skipped due to time constraints:

- surf-display

  10 packages built successfully:

- gnu-pw-mgr
- gnulib
- idutils
- lbzip2
- lua51Packages.lrexlib-gnu
- luaPackages.lrexlib-gnu (lua52Packages.lrexlib-gnu)
- lua53Packages.lrexlib-gnu
- luajitPackages.lrexlib-gnu
- safeeyes
- xprintidle-ng

--------

Result of `nixpkgs-review pr 129904` at b04f4548 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package skipped due to time constraints:

- surf-display

  13 packages built successfully:

- gnu-pw-mgr
- gnulib
- grub
- idutils
- lbzip2
- lua51Packages.lrexlib-gnu
- luaPackages.lrexlib-gnu (lua52Packages.lrexlib-gnu)
- lua53Packages.lrexlib-gnu
- luajitPackages.lrexlib-gnu
- python38Packages.condaInstallHook
- python39Packages.condaInstallHook
- safeeyes
- xprintidle-ng

  12 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`configurePhase` should probably contain `runHook preConfigure` and `runHook postConfigure`.

Near pkgs/tools/X11/xprintidle-ng/default.nix:27:3:
```
   |
27 |   configurePhase = ''
   |   ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

autoconf is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/tools/misc/idutils/default.nix:22:3:
```
   |
22 |   buildInputs = [ gnulib autoconf bison automake gettext gperf texinfo perl rsync gawk ] ++ lib.optional stdenv.isLinux emacs;
   |   ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/tools/misc/idutils/default.nix:26:15:
```
   |
26 |   patches = [ ./nix-mapping.patch ];
   |               ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/tools/X11/xprintidle-ng/default.nix:40:5:
```
   |
40 |     license = lib.licenses.gpl2;
   |     ^
```
- warning: name-and-version <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md>

Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/tools/compression/lbzip2/default.nix:5:3:
```
  |
5 |   name = "lbzip2-${version}";
  |   ^
```
Near pkgs/tools/compression/lbzip2/default.nix:4:3:
```
  |
4 |   version = "2.5";
  |   ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/tools/gnulib/default.nix:29:3:
```
   |
29 |   meta = with lib; {
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/tools/gnulib/default.nix:19:3:
```
   |
19 |   installPhase = ''
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/tools/compression/lbzip2/default.nix:25:5:
```
   |
25 |     license = licenses.gpl3;
   |     ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

rsync is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/tools/misc/idutils/default.nix:22:3:
```
   |
22 |   buildInputs = [ gnulib autoconf bison automake gettext gperf texinfo perl rsync gawk ] ++ lib.optional stdenv.isLinux emacs;
   |   ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'AC_PREREQ(2.61)' doesn't match anything in file './configure.ac'
Near pkgs/tools/misc/grub/default.nix:36:0:
```
   |
36 |     description = "GRand Unified Bootloader";
   | ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

automake is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/tools/misc/idutils/default.nix:22:3:
```
   |
22 |   buildInputs = [ gnulib autoconf bison automake gettext gperf texinfo perl rsync gawk ] ++ lib.optional stdenv.isLinux emacs;
   |   ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

bison is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/tools/misc/idutils/default.nix:22:3:
```
   |
22 |   buildInputs = [ gnulib autoconf bison automake gettext gperf texinfo perl rsync gawk ] ++ lib.optional stdenv.isLinux emacs;
   |   ^
```
