From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] stdenv/linux: remove perl enableThreading=false override from stage1
Date: Fri, 22 Apr 2022 09:19:44 +0000
Message-ID: <169746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169746
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Edit: reworked to break the dependency cycle between this and #161925.

###### Description of changes

This commit removes the `enableThreading=false` override from the stage1 perl build.  The comment describing that override states that "A threaded perl build needs glibc/libpthread_nonshared.a, which is not included in bootstrapTools".    **This is not the reason why this workaround was needed.  The reason why this workaround was needed is because `nuke-refs` erases     the rpath from `libpthread.so`, and `unpack-bootstrap-tools.sh` neglects     to undo this using `patchelf`.**

Let's use `patchelf` on `libpthread.so`,     so we aren't leaving dangling `/nix/store/eeee....` refs in     `libpthread.so`, and remove the  `enableThreading=false` override since it     is no longer necessary.

###### Additional Background

The `enableThreading=false` override not only removes the `-Dusethreads` from the invocation of perl's `Configure` script, it also patches the script like this:

```
# We need to do this because the bootstrap doesn't have a static libpthread
sed -i 's,\(libswanted.*\)pthread,\1,g' Configure
```

Although this prevents the perl interpreter from linking against `libpthread.so`, it does not prevent the libraries bundled with the  interpreter from doing so.  `Time/HiRes/HiRes.so` will still try to link against `libpthread.so`, and is only prevented from doing so by the fact that `unpack-bootstrap-tools.sh` neglects to patchelf out all of the `nuke-refs`'d rpaths.  When all of the `nuke-refs`'d paths are `patchelf`'ed out, but the `enableThreading=false` override is left in place, `HiRes.so` links against `libpthread.so` in the bootstrap tools, and the stdenv bootstrap fails:

```
Can't load '/nix/store/7ny8kmppjzx6kx4xr5kphjz8fqqrlsll-perl-5.34.1/lib/perl5/5.34.1/x86_64-linux/auto/Time/HiRes/HiRes.so' for module Time::HiRes: libpthread.so.0: cannot open shared object file: No such file or directory at /nix/store/7ny8kmppjzx6kx4xr5kphjz8fqqrlsll-perl-5.34.1/lib/perl5/5.34.1/XSLoader.pm line 93.
at /nix/store/7ny8kmppjzx6kx4xr5kphjz8fqqrlsll-perl-5.34.1/lib/perl5/5.34.1/x86_64-linux/Time/HiRes.pm line 94.
Compilation failed in require at lib/Autom4te/FileUtils.pm line 42.
BEGIN failed--compilation aborted at lib/Autom4te/FileUtils.pm line 42.
Compilation failed in require at bin/autom4te line 46.
BEGIN failed--compilation aborted at bin/autom4te line 46.
make[1]: *** [Makefile:2259: tests/wrapper.in] Error 2
make[1]: *** Waiting for unfinished jobs....
```

To reproduce the error message above, apply the last commit (only) of #161925 (64d30ac321aa7c20a3802328635f1e133a3d85f3) and build `stdenv-linux`.  Perl implements its own custom library loading routines for its modules, which likely do not fully implement rpath searching.  This problem was revealed during the course of writing PR #161925, which depends on this PR in order to pass CI.


###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [X] mips64el-linux
  - [X] powerpc64le-linux
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/169746
base-commit: 90d2d8da85aee6789c37f3bf28bb89bfac576e5c
