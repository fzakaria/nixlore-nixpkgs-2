From: "mxmlnkn" <mxmlnkn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ratarmount: init at 0.14.0
Date: Wed, 06 Sep 2023 22:36:43 +0000
Message-ID: <253711.c1709214932@nixpkgs.nixlore.dev>
In-Reply-To: <253711@nixpkgs.nixlore.dev>
References: <253711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253711#issuecomment-1709214932
X-GitHub-Login: mxmlnkn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I got most of it to work, except for `indexed_zstd`. I am failing to get it to find zstd.h:
```
nix-build -A ratarmount
these 3 derivations will be built:
  /nix/store/k1q12d6fqk0p36m7z27n8v2mh5ka0jsd-python3.10-indexed_zstd-1.6.0.drv
  /nix/store/b2h2hh5szjx9yw5w6zry4hq37v99wxw2-python3.10-ratarmountcore-0.6.0.drv
  /nix/store/1bhf0pip529628rm1rkj9q8blyk6lk0r-python3.10-ratarmount-0.14.0.drv
building '/nix/store/k1q12d6fqk0p36m7z27n8v2mh5ka0jsd-python3.10-indexed_zstd-1.6.0.drv'...
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing setuptools-build-hook
Using setuptoolsBuildPhase
Using setuptoolsShellHook
Sourcing pypa-install-hook
Using pypaInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing setuptools-check-hook
Using setuptoolsCheckPhase
unpacking sources
unpacking source archive /nix/store/54pdkz91x042bhigrjzsy0gd1zmlyhck-indexed_zstd-1.6.0.tar.gz
source root is indexed_zstd-1.6.0
setting SOURCE_DATE_EPOCH to timestamp 1678224484 of file indexed_zstd-1.6.0/setup.cfg
patching sources
updateAutotoolsGnuConfigScriptsPhase
configuring
no configure script, doing nothing
building
Executing setuptoolsBuildPhase
running bdist_wheel
running build
running build_py
file indexed_zstd.py (for module indexed_zstd) not found
file indexed_zstd.py (for module indexed_zstd) not found
running build_clib
building 'zstd_zeek' library
creating build
creating build/temp.linux-x86_64-cpython-310
creating build/temp.linux-x86_64-cpython-310/indexed_zstd
creating build/temp.linux-x86_64-cpython-310/indexed_zstd/libzstd-seek
gcc -Wno-unused-result -Wsign-compare -DNDEBUG -g -fwrapv -O3 -Wall -I/nix/store/sc0qpb0gw229ajw5zbi6n3v858dy7l9i-libxcrypt-4.4.36/include -fPIC -I. -c indexed_zstd/libzstd-seek/zstd-seek.c -o build/temp.linux-x86_64-cpython-310/indexed_zstd/libzstd-seek/zstd-seek.o
In file included from indexed_zstd/libzstd-seek/zstd-seek.c:18:
indexed_zstd/libzstd-seek/zstd-seek.h:20:10: fatal error: zstd.h: No such file or directory
   20 | #include <zstd.h>
      |          ^~~~~~~~
compilation terminated.
error: command '/nix/store/8qaaj3pxlydk8mibyw39ibbz4jx7bd0p-gcc-wrapper-12.3.0/bin/gcc' failed with exit code 1
/nix/store/z73zk0ligj5i3zda4n1kvgj34hdrw03j-stdenv-linux/setup: line 1596: pop_var_context: head of shell_variables not a function context
error: builder for '/nix/store/k1q12d6fqk0p36m7z27n8v2mh5ka0jsd-python3.10-indexed_zstd-1.6.0.drv' failed with exit code 1
error: 1 dependencies of derivation '/nix/store/1bhf0pip529628rm1rkj9q8blyk6lk0r-python3.10-ratarmount-0.14.0.drv' failed to build
```
Can anyone help? Maybe @dmadisetti or @hyperfekt ?

Maybe the `zstd` listed in `nativeBuildInputs` in `indexed_zstd/default.nix` actually references the zstd Python package instead of the system installation of something akin to libzstd-dev, which is installed in the [`indexed_zstd` Github actions](https://github.com/martinellimarco/indexed_zstd/blob/dd6899b7cc9cb75684c55084b8ee74610bdfce34/.github/workflows/test.yml#L34)?
