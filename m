From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cc-wrapper: deunify clang/gcc treatment of -isystem
Date: Sat, 08 Apr 2023 17:56:52 +0000
Message-ID: <225220.c1500944637@nixpkgs.nixlore.dev>
In-Reply-To: <225220@nixpkgs.nixlore.dev>
References: <225220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225220#issuecomment-1500944637
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:heavy_check_mark: This PR is ready.  @vcunat @trofi please consider merging this.

It contains two commits, and **both** are needed.  If you omit either one of them, `scikit-learn` will fail to build (although the failure might be different, or one of its dependencies might fail before it even starts building).

-----

Got it!  To fix `scikit-learn` you need *both* [trofi's suggestion](https://github.com/NixOS/nixpkgs/commit/4bdc817f052c1140897f20736735f183622d1563) *and also* the change to `-isystem`.

Proof:
```
nix@moore:/git/work/fix/scikit/with-trofi-idea$ git rev-parse HEAD
de7cbf714b8562d4dddbe284a205e5d92f7b7bf7
nix@moore:/git/work/fix/scikit/with-trofi-idea$ nix-instantiate . -A python3Packages.scikit-learn
warning: you did not specify '--add-root'; the result might be removed by the garbage collector
/nix/store/j9jd3mad0624pfhn9vlmc17rvk9017a2-python3.10-scikit-learn-1.2.1.drv
nix@moore:/git/work/fix/scikit/with-trofi-idea$ nix-build . -A python3Packages.scikit-learn
/nix/store/z3fxmiam657acwl10jwkhygvvgda44ll-python3.10-scikit-learn-1.2.1
```
`scipy` fails to build if you omit `cc-wrapper: deunify clang/gcc treatment of -isystem`
`
nix@moore:/git/work/fix/scikit/with-trofi-idea$ git log | head -n 8
commit 9d5d1f7cb3aa329b2029b0cdf97334b26b4118e9
Author: Adam Joseph <adam@westernsemico.com>
Date:   Sat Apr 8 10:54:19 2023 -0700

    Revert "cc-wrapper: deunify clang/gcc treatment of -isystem"

    This reverts commit de7cbf714b8562d4dddbe284a205e5d92f7b7bf7.

nix@moore:/git/work/fix/scikit/with-trofi-idea$ nix build -f . -L python3Packages.scikit-learn
...
python3.10-scipy>   g++ -Iscipy/special/_ufuncs_cxx.cpython-310-x86_64-linux-gnu.so.p -Iscipy/special -I../../scipy/special -I/nix/store/15ln23q9jqphzp2py537819y5p4hs4rl-python3.10-numpy-1.24.2/lib/python3.10/site-packages/numpy/core/include -I../../scipy/_lib/boost -Iscipy/_lib -I../../scipy/_lib -I../../scipy/_build_utils/src -I/nix/store/aaqc8qslczqpjbyl9l3djrcaylm0kxlk-python3-3.10.11/include/python3.10 -fvisibility=hidden -fvisibility-inlines-hidden -fdiagnostics-color=always -D_FILE_OFFSET_BITS=64 -Wall -Winvalid-pch -std=c++14 -O2 -fPIC -Wno-cpp -MD -MQ scipy/special/_ufuncs_cxx.cpython-310-x86_64-linux-gnu.so.p/wright.cc.o -MF scipy/special/_ufuncs_cxx.cpython-310-x86_64-linux-gnu.so.p/wright.cc.o.d -o scipy/special/_ufuncs_cxx.cpython-310-x86_64-linux-gnu.so.p/wright.cc.o -c ../../scipy/special/wright.cc
python3.10-scipy>   In file included from ../../scipy/special/_round.h:53,
python3.10-scipy>                    from ../../scipy/special/wright.cc:79:
python3.10-scipy>   /nix/store/g69llwf0yh385r5gr545zckkfz7g0fq0-gcc-12.2.0/include/c++/12.2.0/fenv.h:58:11: error: ‘fenv_t’ has not been declared in ‘::’
python3.10-scipy>      58 |   using ::fenv_t;
python3.10-scipy>         |           ^~~~~~
python3.10-scipy>   /nix/store/g69llwf0yh385r5gr545zckkfz7g0fq0-gcc-12.2.0/include/c++/12.2.0/fenv.h:59:11: error: ‘fexcept_t’ has not been declared in ‘::’
python3.10-scipy>      59 |   using ::fexcept_t;
python3.10-scipy>         |           ^~~~~~~~~
python3.10-scipy>   /nix/store/g69llwf0yh385r5gr545zckkfz7g0fq0-gcc-12.2.0/include/c++/12.2.0/fenv.h:62:11: error: ‘feclearexcept’ has not been declared in ‘::’
python3.10-scipy>      62 |   using ::feclearexcept;
python3.10-scipy>         |           ^~~~~~~~~~~~~
python3.10-scipy>   /nix/store/g69llwf0yh385r5gr545zckkfz7g0fq0-gcc-12.2.0/include/c++/12.2.0/fenv.h:63:11: error: ‘fegetexceptflag’ has not been declared in ‘::’
python3.10-scipy>      63 |   using ::fegetexceptflag;
python3.10-scipy>         |           ^~~~~~~~~~~~~~~
python3.10-scipy>   /nix/store/g69llwf0yh385r5gr545zckkfz7g0fq0-gcc-12.2.0/include/c++/12.2.0/fenv.h:64:11: error: ‘feraiseexcept’ has not been declared in ‘::’
python3.10-scipy>      64 |   using ::feraiseexcept;
python3.10-scipy>         |           ^~~~~~~~~~~~~
python3.10-scipy>   /nix/store/g69llwf0yh385r5gr545zckkfz7g0fq0-gcc-12.2.0/include/c++/12.2.0/fenv.h:65:11: error: ‘fesetexceptflag’ has not been declared in ‘::’
python3.10-scipy>      65 |   using ::fesetexceptflag;
python3.10-scipy>         |           ^~~~~~~~~~~~~~~
python3.10-scipy>   /nix/store/g69llwf0yh385r5gr545zckkfz7g0fq0-gcc-12.2.0/include/c++/12.2.0/fenv.h:66:11: error: ‘fetestexcept’ has not been declared in ‘::’
python3.10-scipy>      66 |   using ::fetestexcept;
python3.10-scipy>         |           ^~~~~~~~~~~~
python3.10-scipy>   /nix/store/g69llwf0yh385r5gr545zckkfz7g0fq0-gcc-12.2.0/include/c++/12.2.0/fenv.h:68:11: error: ‘fegetround’ has not been declared in ‘::’
python3.10-scipy>      68 |   using ::fegetround;
python3.10-scipy>         |           ^~~~~~~~~~
python3.10-scipy>   /nix/store/g69llwf0yh385r5gr545zckkfz7g0fq0-gcc-12.2.0/include/c++/12.2.0/fenv.h:69:11: error: ‘fesetround’ has not been declared in ‘::’
python3.10-scipy>      69 |   using ::fesetround;
python3.10-scipy>         |           ^~~~~~~~~~
python3.10-scipy>   /nix/store/g69llwf0yh385r5gr545zckkfz7g0fq0-gcc-12.2.0/include/c++/12.2.0/fenv.h:71:11: error: ‘fegetenv’ has not been declared in ‘::’
python3.10-scipy>      71 |   using ::fegetenv;
python3.10-scipy>         |           ^~~~~~~~
python3.10-scipy>   /nix/store/g69llwf0yh385r5gr545zckkfz7g0fq0-gcc-12.2.0/include/c++/12.2.0/fenv.h:72:11: error: ‘feholdexcept’ has not been declared in ‘::’
python3.10-scipy>      72 |   using ::feholdexcept;
python3.10-scipy>         |           ^~~~~~~~~~~~
python3.10-scipy>   /nix/store/g69llwf0yh385r5gr545zckkfz7g0fq0-gcc-12.2.0/include/c++/12.2.0/fenv.h:73:11: error: ‘fesetenv’ has not been declared in ‘::’
python3.10-scipy>      73 |   using ::fesetenv;
python3.10-scipy>         |           ^~~~~~~~
python3.10-scipy>   /nix/store/g69llwf0yh385r5gr545zckkfz7g0fq0-gcc-12.2.0/include/c++/12.2.0/fenv.h:74:11: error: ‘feupdateenv’ has not been declared in ‘::’
python3.10-scipy>      74 |   using ::feupdateenv;
python3.10-scipy>         |           ^~~~~~~~~~~
...
python3.10-scipy>   ninja: build stopped: subcommand failed.
python3.10-scipy>   INFO: autodetecting backend as ninja
python3.10-scipy>   INFO: calculating backend command to run: /nix/store/z13jdpnmh5qb7w2k3hb86d7nnrvz322c-ninja-1.11.1/bin/ninja
python3.10-scipy>   + meson setup --prefix=/nix/store/aaqc8qslczqpjbyl9l3djrcaylm0kxlk-python3-3.10.11 /build/scipy-1.10.1 /build/scipy-1.10.1/.mesonpy-1dniauw0/build --native-file=/build/scipy-1.10.1/.mesonpy-native-file.ini -Ddebug=false -Doptimization=2
python3.10-scipy>   + meson compile
python3.10-scipy>   error: subprocess-exited-with-error
python3.10-scipy>   × Preparing metadata (pyproject.toml) did not run successfully.
python3.10-scipy>   │ exit code: 1
python3.10-scipy>   ╰─> See above for output.
python3.10-scipy>   note: This error originates from a subprocess, and is likely not a problem with pip.
python3.10-scipy>   full command: /nix/store/aaqc8qslczqpjbyl9l3djrcaylm0kxlk-python3-3.10.11/bin/python3.10 /nix/store/9mc17h3wsdrb2gfflr6a0475dx7vy6mz-python3.10-pip-23.0.1/lib/python3.10/site-packages/pip/_vendor/pyproject_hooks/_in_process/_in_process.py prepare_metadata_for_build_wheel /build/tmp_lylr9n5
python3.10-scipy>   cwd: /build/scipy-1.10.1
python3.10-scipy>   Preparing metadata (pyproject.toml) ... error
python3.10-scipy> error: metadata-generation-failed
python3.10-scipy> × Encountered error while generating package metadata.
python3.10-scipy> ╰─> See above for output.
python3.10-scipy> note: This is an issue with the package mentioned above, not pip.
python3.10-scipy> hint: See above for details.
error: build of '/nix/store/djx1wxzwdy7hn2r50i5rrrdwlw0maqyp-python3.10-scipy-1.10.1.drv' on 'ssh://root@192.168.22.102' failed: builder for '/nix/store/djx1wxzwdy7hn2r50i5rrrdwlw0maqyp-python3.10-scipy-1.10.1.drv' failed with exit code 1
error: builder for '/nix/store/djx1wxzwdy7hn2r50i5rrrdwlw0maqyp-python3.10-scipy-1.10.1.drv' failed with exit code 1;
       last 10 log lines:
       >   full command: /nix/store/aaqc8qslczqpjbyl9l3djrcaylm0kxlk-python3-3.10.11/bin/python3.10 /nix/store/9mc17h3wsdrb2gfflr6a0475dx7vy6mz-python3.10-pip-23.0.1/lib/python3.10/site-packages/pip/_vendor/pyproject_hooks/_in_process/_in_process.py prepare_metadata_for_build_wheel /build/tmp_lylr9n5
       >   cwd: /build/scipy-1.10.1
       >   Preparing metadata (pyproject.toml) ... error
       > error: metadata-generation-failed
       >
       > × Encountered error while generating package metadata.
       > ╰─> See above for output.
       >
       > note: This is an issue with the package mentioned above, not pip.
       > hint: See above for details.
       For full logs, run 'nix log /nix/store/djx1wxzwdy7hn2r50i5rrrdwlw0maqyp-python3.10-scipy-1.10.1.drv'.
error: 1 dependencies of derivation '/nix/store/zwc76q4cjq1jd1pzsbyvz63la57dlf14-python3.10-scikit-learn-1.2.1.drv' failed to build

`

`scikit-learn` fails to build if you omit `gcc: never disableBootstrap for gfortran`
<pre>
nix@moore:/git/work/fix/scikit/with-trofi-idea$ git reset --hard de7cbf714b8562d4dddbe284a205e5d92f7b7bf7
HEAD is now at de7cbf714b85 cc-wrapper: deunify clang/gcc treatment of -isystem
nix@moore:/git/work/fix/scikit/with-trofi-idea$ git revert HEAD^
[with-trofi-idea 797d9b6aaad1] Revert "gcc: never disableBootstrap for gfortran"
 1 file changed, 1 insertion(+), 4 deletions(-)
nix@moore:/git/work/fix/scikit/with-trofi-idea$ nix-build . -A python3Packages.scikit-learn
...
       > gcc -shared -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.2.13/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.5.0/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.4.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-3.4.4/lib -L/nix/store/2scdlrgd8sqmm1sgsg9b7sjnwlmr9s1p-libxcrypt-4.4.33/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.23/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.41.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-8.2p1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.4/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-3.0.8/lib -L/nix/store/1whrncscgc90j7dh08wcyvygjgzcjkgm-tzdata-2023c/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.2.13/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.5.0/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.4.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-3.4.4/lib -L/nix/store/2scdlrgd8sqmm1sgsg9b7sjnwlmr9s1p-libxcrypt-4.4.33/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.23/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.41.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-8.2p1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.4/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-3.0.8/lib -L/nix/store/1whrncscgc90j7dh08wcyvygjgzcjkgm-tzdata-2023c/lib build/temp.linux-x86_64-cpython-310/sklearn/_loss/_loss.o -L/nix/store/xasxsk7n57j3mx50vz848gd04i95kj4v-python3-3.10.11/lib -Lbuild/temp.linux-x86_64-cpython-310 -lm -llibsvm-skl -lliblinear-skl -o build/lib.linux-x86_64-cpython-310/sklearn/_loss/_loss.cpython-310-x86_64-linux-gnu.so -fopenmp
       > error: command '/nix/store/02nzdnalvzi8mf6p2l8svl6swy9bp5by-gfortran-wrapper-12.2.0/bin/gcc' failed with exit code 1
       > /nix/store/fqvpf04307g05fibxjg287z5cga3pcd9-stdenv-linux/setup: line 1594: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/0khrvashssrr1rr7z0cyx8b77xjiyy7a-python3.10-scikit-learn-1.2.1.drv'.
</pre>
