From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ocaml doesn't build for buildPlatform when a crossSystem exists
Date: Sun, 31 Oct 2021 10:44:03 +0000
Message-ID: <143883.c955676129@nixpkgs.nixlore.dev>
In-Reply-To: <143883@nixpkgs.nixlore.dev>
References: <143883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/143883#issuecomment-955676129
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ocaml does not support cross compilation at all: https://dune.readthedocs.io/en/latest/cross-compilation.html
pkgsStatic works somehow because it's possible to execute one platform to another, so it's not really cross.

If I try to reproduce your example with gcc I build a cross gcc:
```nix
with import <nixpkgs> {
  crossSystem = { config = "aarch64-unknown-linux-gnu";};
};
buildPackages.gcc6
```
```commands
$  nix-build test.nix
these derivations will be built:
  /nix/store/kpywzl8vim82vlc0ifqdzkd982mdh9vd-aarch64-unknown-linux-gnu-stage-final-gcc-debug-6.5.0.drv
  /nix/store/m78hsx56y1izf4pimcjlfj0dxgdqw3ck-aarch64-unknown-linux-gnu-stage-final-gcc-debug-wrapper-6.5.0.drv
```
buildPackages contains compilers that can be executed on the buildMachine, but which produce executable of the target machine. So buildPackages.ocaml fails, and it's normal.

If your goal is to build coccinelle to patch a crosscompiled kernel, you want an ocaml that builds for the build architecture. So probably you want `pkgsBuildBuild.ocaml`:
```nix
with import <nixpkgs> {
  crossSystem = { config = "aarch64-unknown-linux-gnu";};
};
pkgsBuildBuild.ocaml
```
and this builds :)
