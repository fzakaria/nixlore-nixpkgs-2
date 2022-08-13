From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pkgsCross.python3Packages.cffi passes -I${buildPackages.python}/include to gcc
Date: Sat, 13 Aug 2022 22:19:50 +0000
Message-ID: <186525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/186525
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note: I don't expect anybody else to fix this for me, but I also want to acknowledge that my python skills are totally inadequate for the task.  This bug is filed mostly so I can reference it as justification for #186527.

### Describe the bug

Cross-compilation of `python3Packages.cffi` (and probably many other packages too) ends up invoking the C compiler with a `-I` flag pointing to the *build* platform's python headers.  This works sometimes, but will fail if the build and host platform have differently-sized `long` types.  The `include/python3.10/pyconfig.h` file is platform-specific, so it matters whether the build's `pyconfig.h` is used versus the host's.  However we've probably been "getting away with it" when both host and build are ILP64 platforms.

```
nix build -f . -L pkgsCross.mips64el-linux-gnuabin32.python3Packages.cffi
```

fails with (reformatted for readability):

```
python3.10-cffi> mips64el-unknown-linux-gnuabin32-gcc \
  -Wno-unused-result -Wsign-compare -DNDEBUG -g -fwrapv -O3 -Wall -fPIC -DFFI_BUILDING=1 -DUSE__THREAD -DHAVE_SYNC_SYNCHRONIZE \
  -I/nix/store/gz6a4x3vcj4rjb098gp76xf36fzb14dw-libffi-mips64el-unknown-linux-gnuabin32-3.4.2-dev/include \
  -I/nix/store/ng6m2yhqk7vsa1agyn0w2km1g011bb74-python3-3.10.5/include/python3.10 \
  -c c/_cffi_backend.c \
  -o build/temp.linux-mips64el-cpython-310/c/_cffi_backend.o
```

The second `-I` flag above should point to `/nix/store/...-python3-mips64el-unknown-linux-gnuabin32-3.10.5/include/python3.10`.


### Notify maintainers

@domenkozar

@lnl7

---
GitHub: https://github.com/NixOS/nixpkgs/issues/186525
