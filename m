From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] glibc: fix build vs host tool confusion
Date: Fri, 04 Jun 2021 13:05:19 +0000
Message-ID: <125668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125668
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Cross compilation from aarch64-linux -> armv7l-linux

https://github.com/NixOS/nixpkgs/issues/106759#issuecomment-768204496

**Edit**: Upstream issue by @Ericson2314: https://sourceware.org/bugzilla/show_bug.cgi?id=23681

I don't know how this ([source](https://sourceware.org/git?p=glibc.git;a=blob;f=aclocal.m4;h=08fa1ac6d05323fd0bac1f0d8820ba78ba6cf9a0;hb=3de512be7ea6053255afed6154db9ee31d4e557a#l116)) is meant to work, or if it works elsewhere, so this is a very blunt solution. More elegant solutions very welcome. The `-print-prog-name=` flag to gcc ([source](https://gcc.gnu.org/git?p=gcc.git;a=blob;f=gcc/gcc.c;h=9f790db0daf407f3b095cbb8ade31e762b87ef3c;hb=f00b5710a30f22efc3171c393e56aeb335c3cd39#l7916)) is a general search through a list of directories for the provided binary (with a couple of exceptions), for example:
```
$ strace $CC -print-prog-name=BANANAPHONE 2>&1 | grep BANANAPHONE
execve("/nix/store/ndwv24mf56w15hak6b4bi5nlzsc1qsjg-armv7l-unknown-linux-gnueabihf-stage-static-gcc-debug-wrapper-10.2.0/bin/armv7l-unknown-linux-gnueabihf-gcc", ["armv7l-unknown-linux-gnueabihf-g"..., "-print-prog-name=BANANAPHONE"], 0xfffff1921018 /* 192 vars */) = 0
execve("/nix/store/8cxq0frw1lwkfv1whzg87xz22yw7mgpk-armv7l-unknown-linux-gnueabihf-stage-static-gcc-debug-10.2.0/bin/armv7l-unknown-linux-gnueabihf-gcc", ["/nix/store/8cxq0frw1lwkfv1whzg87"..., "-fno-strict-overflow", "-Wformat", "-Wformat-security", "-Werror=format-security", "-fPIC", "-march=armv7-a", "-mfpu=vfpv3-d16", "-print-prog-name=BANANAPHONE", "-B/nix/store/wsyl89si5yimrl4ajij"..., "-B/nix/store/ndwv24mf56w15hak6b4"..., "-Wno-error=missing-attributes", "-ggdb", "-Wa,--compress-debug-sections", "-frandom-seed=4fhs4fj3y5", "-isystem", "/nix/store/3wdvnp51dv9v6r56zadj1"...], 0x2d8e0008 /* 209 vars */) = 0
newfstatat(AT_FDCWD, "/nix/store/wsyl89si5yimrl4ajijpnlz9545kk7ny-armv7l-unknown-linux-gnueabihf-stage-static-gcc-debug-10.2.0-lib/armv7l-unknown-linux-gnueabihf/lib/armv7l-unknown-linux-gnueabihf/10.2.0/BANANAPHONE", 0xffffc08d57a8, 0) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/wsyl89si5yimrl4ajijpnlz9545kk7ny-armv7l-unknown-linux-gnueabihf-stage-static-gcc-debug-10.2.0-lib/armv7l-unknown-linux-gnueabihf/lib/BANANAPHONE", 0xffffc08d57a8, 0) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/ndwv24mf56w15hak6b4bi5nlzsc1qsjg-armv7l-unknown-linux-gnueabihf-stage-static-gcc-debug-wrapper-10.2.0/bin/armv7l-unknown-linux-gnueabihf/10.2.0/BANANAPHONE", 0xffffc08d57a8, 0) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/ndwv24mf56w15hak6b4bi5nlzsc1qsjg-armv7l-unknown-linux-gnueabihf-stage-static-gcc-debug-wrapper-10.2.0/bin/BANANAPHONE", 0xffffc08d57a8, 0) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/8cxq0frw1lwkfv1whzg87xz22yw7mgpk-armv7l-unknown-linux-gnueabihf-stage-static-gcc-debug-10.2.0/libexec/gcc/armv7l-unknown-linux-gnueabihf/10.2.0/BANANAPHONE", 0xffffc08d57a8, 0) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/8cxq0frw1lwkfv1whzg87xz22yw7mgpk-armv7l-unknown-linux-gnueabihf-stage-static-gcc-debug-10.2.0/libexec/gcc/armv7l-unknown-linux-gnueabihf/10.2.0/BANANAPHONE", 0xffffc08d57a8, 0) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/8cxq0frw1lwkfv1whzg87xz22yw7mgpk-armv7l-unknown-linux-gnueabihf-stage-static-gcc-debug-10.2.0/libexec/gcc/armv7l-unknown-linux-gnueabihf/BANANAPHONE", 0xffffc08d57a8, 0) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/8cxq0frw1lwkfv1whzg87xz22yw7mgpk-armv7l-unknown-linux-gnueabihf-stage-static-gcc-debug-10.2.0/lib/gcc/armv7l-unknown-linux-gnueabihf/10.2.0/BANANAPHONE", 0xffffc08d57a8, 0) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/8cxq0frw1lwkfv1whzg87xz22yw7mgpk-armv7l-unknown-linux-gnueabihf-stage-static-gcc-debug-10.2.0/lib/gcc/armv7l-unknown-linux-gnueabihf/BANANAPHONE", 0xffffc08d57a8, 0) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/8cxq0frw1lwkfv1whzg87xz22yw7mgpk-armv7l-unknown-linux-gnueabihf-stage-static-gcc-debug-10.2.0/lib/gcc/armv7l-unknown-linux-gnueabihf/10.2.0/../../../../armv7l-unknown-linux-gnueabihf/bin/armv7l-unknown-linux-gnueabihf/10.2.0/BANANAPHONE", 0xffffc08d57a8, 0) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/8cxq0frw1lwkfv1whzg87xz22yw7mgpk-armv7l-unknown-linux-gnueabihf-stage-static-gcc-debug-10.2.0/lib/gcc/armv7l-unknown-linux-gnueabihf/10.2.0/../../../../armv7l-unknown-linux-gnueabihf/bin/BANANAPHONE", 0xffffc08d57a8, 0) = -1 ENOENT (No such file or directory)
write(1, "BANANAPHONE\n", 12BANANAPHONE
```
I don't expect any of these directories to contain tools from binutils.

cc @misuzu @TredwellGit @Ericson2314

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS (aarch64-linux -> armv7l-linux)
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Added a release notes entry if the change is major or breaking
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/125668
base-commit: f36a65f6e2e9f3641f12c7d6e48a5ec4b5c5394b
