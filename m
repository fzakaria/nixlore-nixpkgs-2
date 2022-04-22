From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/linux: remove perl enableThreading=false override from stage1
Date: Fri, 22 Apr 2022 21:24:06 +0000
Message-ID: <169746.c1106879004@nixpkgs.nixlore.dev>
In-Reply-To: <169746@nixpkgs.nixlore.dev>
References: <169746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169746#issuecomment-1106879004
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~Ofborg failed CI on this PR, but passed (completely) on #161925 which includes this PR's commit.  It might be that this PR and #161925 both need each other, rather than the dependency being unidirectional.  (Edit: this is in fact the case)~~ ~~I will merge the two PRs into a single PR if that turns out to be the case.~~

~~Edit: Since the issue is pretty complex, I'd like to continue to use two PRs to break up the review burden.  Only one of the PRs needs to merge.  Unfortunately github doesn't have any way to tell it "this PR needs that PR in order to pass CI".~~

See latest comment further downthread.

this discussion is moot, since it turns out that the comment explaining `enableThreading=false` was wrong
> In general we want less files in bootstrap rather than more,

Er, maybe if you say "packages" instead of "files".

Deleting some parts of a package from the bootstrap but including other parts really does not seem like a maintainability win.  Especially when it forces weird hacks like what we're currently doing to perl5's `Configure` script.

> but since it's there already anyway, why not use it. Is it in _all_ bootstrap packages?

It's present on all but: powerpc64le, arm, and riscv.  I have personally verified that the bootstrap (including both this PR and #161925) build and work on powerpc64le and arm.  So apparently `libpthread(_nonshared).a` is not even needed on most platforms.  I'm starting to wonder if the comment about why that hack is needed is not actually correct.  I'm beginning to suspect that the perl `Configure` hack is *actually* needed as a side effect of the weird selective use of patchelf in the bootstrap (which #161925 addresses), rather than because of some file being left out of the bootstrap-files for some reason (why was it left out? nothing in `make-bootstrap-files` deletes it...).

In any event, if we can't reproduce the failure that led to the hack being added, and removing the hack doesn't break anything, we really ought to remove the hack.
```
nix@moore:/tmp/bootstrap$ for A in $(grep bootstrap-tools.tar.xz /nix/nixpkgs/pkgs/stdenv/linux/bootstrap-files/*.nix | sed 's_";.*__' | sed 's_.*"__'); do echo; echo $A; curl -s $A | tar -xvJf - | grep libpthread; done

https://wdtz.org/files/wjzsj9cmdkc70f78yh072483x8656nci-stdenv-bootstrap-tools-aarch64-unknown-linux-musl/on-server/bootstrap-tools.tar.xz
./lib/libpthread.a

http://tarballs.nixos.org/stdenv-linux/aarch64/c7c997a0662bf88264db52cbc41e67884eb7a1ff/bootstrap-tools.tar.xz
./lib/libpthread-2.33.so
./lib/libpthread.so
./lib/libpthread.so.0

http://tarballs.nixos.org/stdenv-linux/armv5tel/0eb0ddc4dbe3cd5415c6b6e657538eb809fc3778/bootstrap-tools.tar.xz
./lib/libpthread-2.30.so
./lib/libpthread.so
./lib/libpthread.so.0

https://wdtz.org/files/xmz441m69qrlfdw47l2k10zf87fsya6r-stdenv-bootstrap-tools-armv6l-unknown-linux-musleabihf/on-server/bootstrap-tools.tar.xz
./lib/libpthread.a

http://tarballs.nixos.org/stdenv-linux/armv6l/0eb0ddc4dbe3cd5415c6b6e657538eb809fc3778/bootstrap-tools.tar.xz
./lib/libpthread-2.30.so
./lib/libpthread.so
./lib/libpthread.so.0

http://tarballs.nixos.org/stdenv-linux/armv7l/0eb0ddc4dbe3cd5415c6b6e657538eb809fc3778/bootstrap-tools.tar.xz
./lib/libpthread-2.30.so
./lib/libpthread.so
./lib/libpthread.so.0

http://tarballs.nixos.org/stdenv-linux/i686/c5aabb0d603e2c1ea05f5a93b3be82437f5ebf31/bootstrap-tools.tar.xz
./lib/libpthread-2.27.so
./lib/libpthread.so
./lib/libpthread.so.0
./lib/libpthread_nonshared.a

http://tarballs.nixos.org/stdenv-linux/powerpc64le/49a83445c28c4ffb8a1a90a1f68e6150ea48893b/bootstrap-tools.tar.xz
./lib/libpthread-2.33.so
./lib/libpthread.so
./lib/libpthread.so.0

http://tarballs.nixos.org/stdenv-linux/riscv64/9bd3cf0063b80428bd85a286205adab4b6ffcbd6/bootstrap-tools.tar.xz
./lib/libpthread-2.33.so
./lib/libpthread.so
./lib/libpthread.so.0

https://wdtz.org/files/gywxhjgl70sxippa0pxs0vj5qcgz1wi8-stdenv-bootstrap-tools/on-server/bootstrap-tools.tar.xz
./lib/libpthread.a

http://tarballs.nixos.org/stdenv-linux/x86_64/c5aabb0d603e2c1ea05f5a93b3be82437f5ebf31/bootstrap-tools.tar.xz
./lib/libpthread-2.27.so
./lib/libpthread.so
./lib/libpthread.so.0
./lib/libpthread_nonshared.a
```
