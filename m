From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/stdenv/linux: add powerpc64le bootstrap-files
Date: Sun, 17 Apr 2022 00:33:57 +0000
Message-ID: <168199.c1100777638@nixpkgs.nixlore.dev>
In-Reply-To: <168199@nixpkgs.nixlore.dev>
References: <168199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168199#issuecomment-1100777638
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, using a fresh install of Debian bullseye on a powerpc64le Talos Raptor II, with no `/nix/store`:
```
# adduser nix
# mkdir /nix
# chown nix:nix /nix
### install the bazillion .deb's needed to build nix-2.3.10
# su nix
nix@talos:~$ mkdir prefix
nix@talos:~$ git clone -b 2.3.10 https://github.com/NixOS/nix
nix@talos:~$ cd nix
nix@talos:~/nix$ ./bootstrap.sh && ./configure --prefix ~/prefix --disable-doc-gen && make -j32 && make install
### clone nixpkgs into /nix/nixpkgs
nix@talos:/nix/nixpkgs$ git fetch https://github.com/NixOS/nixpkgs/ pull/168199/head
From https://github.com/NixOS/nixpkgs
 * branch                    refs/pull/168199/head -> FETCH_HEAD
nix@talos:/nix/nixpkgs$ git rev-parse FETCH_HEAD
9d46a1025a36e2e301a9782a2ff6ba080c0bd7fe
nix@talos:/nix/nixpkgs$ git checkout -b pr168199 FETCH_HEAD
Switched to a new branch 'pr168199'
nix@talos:/nix/nixpkgs$ git fetch https://github.com/NixOS/nixpkgs/ pull/168983/head
From https://github.com/NixOS/nixpkgs
 * branch                    refs/pull/168983/head -> FETCH_HEAD
nix@talos:/nix/nixpkgs$ git rev-parse FETCH_HEAD
f5e5e78a3afd00b6c11190ad26f9f9bf170c982c
nix@talos:/nix/nixpkgs$ git cherry-pick FETCH_HEAD
[pr168199 c06478d720d] stdenv/adapters.nix: disable stackprotector hardening on 64-bit powerpc during static-only stages of stdenv bootstrap
 Author: Adam Joseph <adam@westernsemico.com>
 Date: Sat Apr 16 16:32:08 2022 -0700
 1 file changed, 1 insertion(+)
nix@talos:/nix/nixpkgs$ export PATH=/home/nix/prefix/bin:$PATH
nix@talos:/nix/nixpkgs$ export NIX_LIBEXEC=/home/nix/prefix/libexec
nix@talos:/nix/nixpkgs$ nix build --debug --option substituters "" --option substitute false --max-jobs 8 -L -f . hello |& tee ~/log.txt
### ...
downloading 'http://tarballs.nixos.org/stdenv-linux/powerpc64le/49a83445c28c4ffb8a1a90a1f68e6150ea48893b/busybox'...
starting download of http://tarballs.nixos.org/stdenv-linux/powerpc64le/49a83445c28c4ffb8a1a90a1f68e6150ea48893b/busybox
downloading 'http://tarballs.nixos.org/stdenv-linux/powerpc64le/49a83445c28c4ffb8a1a90a1f68e6150ea48893b/bootstrap-tools.tar.xz'...
starting download of http://tarballs.nixos.org/stdenv-linux/powerpc64le/49a83445c28c4ffb8a1a90a1f68e6150ea48893b/bootstrap-tools.tar.xz
finished download of 'http://tarballs.nixos.org/stdenv-linux/powerpc64le/49a83445c28c4ffb8a1a90a1f68e6150ea48893b/busybox'; curl status = 0, HTTP status = 200, body = 299176 bytes
### ...
### crunch crunch crunch
hello> checking for references to /tmp/nix-build-hello-2.12.drv-0/ in /nix/store/z90c016l9116sbq5sx9yi37vs8107za8-hello-2.12...
nix@talos:/nix/nixpkgs$ nix-shell --max-jobs 8 -I nixpkgs=. -p hello --command hello
Hello, world!
```
Note that #168983 is needed to build stdenv.  That PR is still marked draft because I don't fully understand why it is necessary.  I suspect that the unhardened binaries are not part of the final stdenv, but I have not verified this.

@SuperSandro2000 @sternenseemann this PR is ready to merge.

I'm working on `pkgsCross.powernv.nixStatic` next, to eliminate the "bazillion" step above.
