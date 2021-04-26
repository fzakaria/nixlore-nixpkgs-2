From: "ivan-tkatchev" <ivan-tkatchev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: clang 11 with libc++ does not work
Date: Mon, 26 Apr 2021 11:43:01 +0000
Message-ID: <120727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/120727
X-GitHub-Login: ivan-tkatchev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Right now it is impossible to use Clang 11 with libc++

**To Reproduce**
`nix-shell` for this derivation 
```
with import (fetchTarball "https://github.com/NixOS/nixpkgs/archive/cd63096.tar.gz") {};
let
  s = llvmPackages_11.libcxxStdenv;
in
s.mkDerivation {
  name = "clang11-nix-shell";
  buildInputs = [ ];
}
```
results in these errors:
```
these derivations will be built:
  /nix/store/ydwjfb2pb4pajw8xqknwg7v8aw2isi3g-libc++abi-11.0.0rc5.drv
  /nix/store/qb70m98pnrpf3bjk0xp3bsq627mjs0hr-libc++-11.0.0rc5.drv
  /nix/store/2pl2ras2k48dna2ca80qz09ihbd9g3cq-clang-wrapper-11.0.0rc5.drv
  /nix/store/wjwv41b1akmrwc6ik5n1j4a0why59820-stdenv-linux.drv
building '/nix/store/ydwjfb2pb4pajw8xqknwg7v8aw2isi3g-libc++abi-11.0.0rc5.drv'...
unpacking sources
unpacking source archive /nix/store/4yqw03wyl2z7l9a0idjy8xc8yjh2kq8a-libcxxabi-11.0.0rc5.src.tar.xz
source root is libcxxabi-11.0.0rc5.src
unpacking source archive /nix/store/lqp6sfbf98d3a4bwy65lkb5hg8c86isl-libcxx-11.0.0rc5.src.tar.xz
unpacking source archive /nix/store/a7s8y72d4vrcc0sqv1nci29da4rzxkvs-llvm-11.0.0rc5.src.tar.xz
setting SOURCE_DATE_EPOCH to timestamp 1601465323 of file libcxxabi-11.0.0rc5.src/www/spec.html
patching sources
applying patch /nix/store/1ljrw6vjm9inhbriabfpqb0xjxmvd0rf-libcxxabi-no-threads.patch
patching file CMakeLists.txt
Hunk #1 succeeded at 354 (offset -8 lines).
configuring
fixing cmake files...
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DCMAKE_SKIP_BUILD_RPATH=ON -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/yd2q4kyrvpf9r6r86iaan1f5k6pawji3-libc++abi-11.0.0rc5/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/yd2q4kyrvpf9r6r86iaan1f5k6pawji3-libc++abi-11.0.0rc5/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/yd2q4kyrvpf9r6r86iaan1f5k6pawji3-libc++abi-11.0.0rc5/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/yd2q4kyrvpf9r6r86iaan1f5k6pawji3-libc++abi-11.0.0rc5/share/doc/libcxxabi -DCMAKE_INSTALL_INFODIR=/nix/store/yd2q4kyrvpf9r6r86iaan1f5k6pawji3-libc++abi-11.0.0rc5/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/yd2q4kyrvpf9r6r86iaan1f5k6pawji3-libc++abi-11.0.0rc5/share/man -DCMAKE_INSTALL_OLDINCLUDEDIR=/nix/store/yd2q4kyrvpf9r6r86iaan1f5k6pawji3-libc++abi-11.0.0rc5/include -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/yd2q4kyrvpf9r6r86iaan1f5k6pawji3-libc++abi-11.0.0rc5/include -DCMAKE_INSTALL_SBINDIR=/nix/store/yd2q4kyrvpf9r6r86iaan1f5k6pawji3-libc++abi-11.0.0rc5/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/yd2q4kyrvpf9r6r86iaan1f5k6pawji3-libc++abi-11.0.0rc5/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/yd2q4kyrvpf9r6r86iaan1f5k6pawji3-libc++abi-11.0.0rc5/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_OSX_SYSROOT= -DCMAKE_OSX_ARCHITECTURES=x86_64 -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/p792j5f44l3f0xi7ai5jllwnxqwnka88-binutils-2.31.1/bin/strip -DCMAKE_RANLIB=/nix/store/p792j5f44l3f0xi7ai5jllwnxqwnka88-binutils-2.31.1/bin/ranlib -DCMAKE_AR=/nix/store/p792j5f44l3f0xi7ai5jllwnxqwnka88-binutils-2.31.1/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/yd2q4kyrvpf9r6r86iaan1f5k6pawji3-libc++abi-11.0.0rc5  -DLLVM_PATH=/build/llvm-11.0.0rc5.src -DLIBCXXABI_LIBCXX_PATH=/build/libcxx-11.0.0rc5.src 
CMake Error at CMakeLists.txt:4 (message):
  libc++abi now requires being built in a monorepo layout with libcxx
  available


-- Configuring incomplete, errors occurred!
builder for '/nix/store/ydwjfb2pb4pajw8xqknwg7v8aw2isi3g-libc++abi-11.0.0rc5.drv' failed with exit code 1
cannot build derivation '/nix/store/2pl2ras2k48dna2ca80qz09ihbd9g3cq-clang-wrapper-11.0.0rc5.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/wjwv41b1akmrwc6ik5n1j4a0why59820-stdenv-linux.drv': 1 dependencies couldn't be built
error: build of '/nix/store/wjwv41b1akmrwc6ik5n1j4a0why59820-stdenv-linux.drv' failed
```

(llvmPackages_10 instead of 11 produces the desired result.)

**Expected behavior**
libc++ with newer versions of clang should work.

**Notify maintainers**
@vlstill 

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.11.11-arch1-1, Arch Linux, noversion`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(itkachev): `"nixpkgs-21.05pre284073.abb55ca1315"`
 - nixpkgs: `/home/itkachev/.nix-defexpr/channels/nixpkgs`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/120727
