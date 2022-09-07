From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/9] handle whitespace in arrays
Date: Wed, 07 Sep 2022 13:00:37 +0000
Message-ID: <190126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190126
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#### Description of changes

fix #177952

this will rebuild everything &rarr; target is `staging` branch

before, nixpkgs supported only "simple" arrays without whitespace
examples:
```sh
# build.sh
NIX_LDFLAGS="-rpath /tmp/a -rpath /tmp/b"
```
```nix
# default.nix
{
  configureFlags = [ "--enable-a" "--enable-b" ];
}
```
... but this breaks some edge-cases
example: run `nix develop` in `/tmp/yes space` = #177952
example: pass `--name "hello world"` to `configure`

#### TODO

- [ ] re-consider urlencode #190044
- [x] fix filterRpathFlags
- [ ] fix parsing of flags
- [ ] fix configureFlags
- [ ] fix other array variables
- [ ] add tests

TODO fix parsing of flags
```
nixpkgs $ grep -r -e NIX_LDFLAGS -e NIX_CFLAGS pkgs/ 2>/dev/null | grep -w for
pkgs/tools/system/plan9port/default.nix:    LDFLAGS='$(for f in $NIX_LDFLAGS; do echo "-Wl,$f"; done | xargs echo)'
pkgs/build-support/build-bazel-package/default.nix:      for flag in $NIX_CFLAGS_COMPILE; do
pkgs/build-support/build-bazel-package/default.nix:      for flag in $NIX_LDFLAGS; do
pkgs/development/libraries/openal-soft/default.nix:    # removes the need for NIX_LDFLAGS.
pkgs/development/tools/build-managers/cmake/setup-hook.sh:  for flag in ${NIX_CFLAGS_COMPILE-} ${NIX_LDFLAGS-}; do
pkgs/development/compilers/nim/nixbuild.patch:+    for flag in split(getEnv("NIX_LDFLAGS")):
pkgs/applications/emulators/wine/setup-hook-darwin.sh:        echo removing @darwinSuffixSalt@-specific flags from NIX_CFLAGS_COMPILE for $mingwSalt
pkgs/applications/emulators/wine/setup-hook-darwin.sh:        echo removing @darwinSuffixSalt@-specific flags from NIX_LDFLAGS for $mingwSalt
pkgs/applications/graphics/inkscape/default.nix:  # CMake’s ARGMAX check doesn’t offer enough padding for NIX_LDFLAGS.
```
#### Scope

* fix wrappers for `nix-shell` and `nix develop`: `cc-wrapper` and `ld-wrapper`
* maybe fix configureFlags

#### Out of scope

nix store path with spaces: much pain, little gain

`pkgs/tools/system/plan9port/default.nix`
```sh
    LDFLAGS='$(for f in $NIX_LDFLAGS; do echo "-Wl,$f"; done | xargs echo)'
```
`LDFLAGS` supports simple strings only (no?)

`pkgs/development/tools/build-managers/cmake/setup-hook.sh`
```sh
  for flag in ${NIX_CFLAGS_COMPILE-} ${NIX_LDFLAGS-}; do
    # ...
      case $flag in
        -I*)
          export CMAKE_INCLUDE_PATH="${CMAKE_INCLUDE_PATH-}${CMAKE_INCLUDE_PATH:+:}${flag:2}"
          ;;
```
/home/user/src/nixpkgs/pkgs/development/compilers/nim/nixbuild.patch
```nim
    for flag in split(getEnv("NIX_LDFLAGS")):
      if flag.startsWith("-L"):
        libDirs.add(flag[2..flag.high])
```
this code is parsing compiler flags, to find include / library / framework paths.
supports simple strings only.
`NIX_LDFLAGS="-rpath a\ b"` is ignored.
`NIX_LDFLAGS="-rpath a\ -L/some/where"` could break things.
in this case, `urlencode` (#190044) is better than `escape` or `quote`

#### Review this PR
```
cd nixpkgs

git remote add milahu https://github.com/milahu/nixpkgs
git fetch milahu:handle-whitespace-in-arrays
git checkout milahu/handle-whitespace-in-arrays

# this will rebuild the gcc toolchain
time nix-shell -E 'with import ./. {}; pkgs.mkShell {}' --run date >nix-shell.log 2>&1
```
#### Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.11 Release Notes (or backporting 22.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2211-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/190126
base-commit: 84462371ebdff40d6303232a0f7372bcf0886084
