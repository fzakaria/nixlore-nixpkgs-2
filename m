From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Remove wrapper scripts from musl causing a glibc dependency
Date: Tue, 15 Dec 2020 19:12:49 +0000
Message-ID: <106940.c745505507@nixpkgs.nixlore.dev>
In-Reply-To: <106940@nixpkgs.nixlore.dev>
References: <106940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106940#issuecomment-745505507
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @symphorien can you show how you'd get a pure musl package without glibc given the sample project in #75476 without this change?
```nix
let
  musl = (import <nixpkgs/lib>).systems.examples.musl64;
  musl-pkgs = (import <nixpkgs> {}).pkgsMusl;

  host-pkgs = import <nixpkgs> {};

  build = pkgs:
    let
      inherit (pkgs) stdenv;
    in
    stdenv.mkDerivation {
      name = "hello";
      src = ./.;

      buildPhase = ''
        $CXX hello.cc
      '';

      installPhase = ''
        mkdir -p $out/bin
        cp a.out $out/bin
      '';
    };
in
  {
    host = build host-pkgs;
    musl = build musl-pkgs;
  }
```
```
$  nix-build -A musl
these derivations will be built:
  /nix/store/3jkmx2gz2ps8q7hf2y1svxfy3jvn0ms9-hello.drv
building '/nix/store/3jkmx2gz2ps8q7hf2y1svxfy3jvn0ms9-hello.drv'...
unpacking sources
unpacking source archive /nix/store/6wqpdbiyk98q0s8ipgmdv286515d7v97-foo
source root is foo
patching sources
updateAutotoolsGnuConfigScriptsPhase
configuring
no configure script, doing nothing
building
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/bnd7srs7x7h81574q5drnsvnmqrf5yxb-hello
shrinking /nix/store/bnd7srs7x7h81574q5drnsvnmqrf5yxb-hello/bin/a.out
strip is /nix/store/cdbsfljc8m900axs37fab7gnp2y1dksn-binutils-2.31.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/bnd7srs7x7h81574q5drnsvnmqrf5yxb-hello/bin
patching script interpreter paths in /nix/store/bnd7srs7x7h81574q5drnsvnmqrf5yxb-hello
checking for references to /build/ in /nix/store/bnd7srs7x7h81574q5drnsvnmqrf5yxb-hello...
/nix/store/bnd7srs7x7h81574q5drnsvnmqrf5yxb-hello
                                                                                                                                                                                              

$  nix-store -qR result
/nix/store/dl4gwchzfl6gxaf8xgvrva29k9m2zk77-musl-1.2.0
/nix/store/78iyhz8ci6vdqzybf1bl9kbs45w2bv94-gcc-9.3.0-lib
/nix/store/bnd7srs7x7h81574q5drnsvnmqrf5yxb-hello
```
As  I said, if you want a pure musl artifact, the most direct solution is to use a pure musl toolchain, that is pkgsMusl.

Anyway, I think removing musl-gcc is a regression and thus not an acceptable solution.
