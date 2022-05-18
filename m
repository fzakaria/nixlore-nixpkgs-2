From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.pkgconfig: fix pkg-config not always being in PATH
Date: Wed, 18 May 2022 20:52:15 +0000
Message-ID: <171270.c1130535367@nixpkgs.nixlore.dev>
In-Reply-To: <171270@nixpkgs.nixlore.dev>
References: <171270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171270#issuecomment-1130535367
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding `propagatedNativeBuildInputs = [ pkg-config ];` back to `pkgs/development/python-modules/pkgconfig/default.nix` is enough to fix the Sage problem. Apologies if anyone saw a now-deleted comment that said the opposite. Below are some output logs which may or may not be useful.

On commit 242efdc5a5aff8222c1152c0e4b9262bd02915b6:

```
$ nix-build --pure -E 'with (import ./. {}); sage.with-env' # add with-env = sage-with-env; to sage.nix's passthru
/nix/store/yw0r9fl571h817ymp30l0w6kq0bnyf4c-sage-with-env-9.6

$ nix-shell --pure -E 'with (import ./. {}); sage.doc'

[nix-shell:~/nixpkgs]$ NIX_DEBUG=7 /nix/store/yw0r9fl571h817ymp30l0w6kq0bnyf4c-sage-with-env-9.6/bin/sage
┌────────────────────────────────────────────────────────────────────┐
│ SageMath version 9.6, Release Date: 2022-05-15                     │
│ Using Python 3.9.12. Type "help()" for help.                       │
└────────────────────────────────────────────────────────────────────┘
sage: os.getenv('PKG_CONFIG_PATH')
'/nix/store/l29i9k8xmdx8k3s47c7jn6dblnid17pr-singular-4.3.0/lib/pkgconfig:/nix/store/12jymwmaapqwyaxv5957y26r2bk2ibj6-blas-3-dev/lib/pkgconfig:/nix/store/ybdpj997b2ssdm0vx4gnp2gp6dx0jwpj-lapack-3-dev/lib/pkgconfig:/nix/store/nrbw7zvmr5yw5cvp9kihx8h00iznparq-fflas-ffpack-2.5.0/lib/pkgconfig:/nix/store/38r3gv68xw39q8f7avl4s084c1109ywh-givaro-4.2.0/lib/pkgconfig:/nix/store/yjf6vw0mckdhb4zlrnzmr2fs7lh8qh7x-gd-2.3.3-dev/lib/pkgconfig:/nix/store/da9yq93sg2wb6c6shnj2dqzi2wy61m3n-libpng-apng-1.6.37-dev/lib/pkgconfig:/nix/store/38ryqbjx5i1hir1a3sfk4za1yq5fbkpd-zlib-1.2.12-dev/lib/pkgconfig:/nix/store/3bazka6xkpsn44bl97dilzrhngy7skqp-gsl-2.7.1/lib/pkgconfig:/nix/store/ja9qns58fr8syqnv3nhh7lcwfxv61fvj-linbox-1.7.0/lib/pkgconfig:/nix/store/y4r25h1b5lzs9zkc13x3s2p540khk0ls-m4ri-20200125/lib/pkgconfig'
sage: import subprocess
sage: subprocess.call("/nix/store/prn4gvr4ljmrwnnm508i7m7qh7nfh7gz-pkg-config-wrapper-0.29.2/bin/pkg-config --cflags gdlib".split())
+ source /nix/store/prn4gvr4ljmrwnnm508i7m7qh7nfh7gz-pkg-config-wrapper-0.29.2/nix-support/utils.bash
+ '[' -z '' ']'
+ source /nix/store/prn4gvr4ljmrwnnm508i7m7qh7nfh7gz-pkg-config-wrapper-0.29.2/nix-support/add-flags.sh
++ var_templates_list=(PKG_CONFIG_PATH)
++ accumulateRoles
++ role_suffixes=()
++ declare -ga role_suffixes
++ '[' '' ']'
++ '[' '' ']'
++ '[' 1 ']'
++ role_suffixes+=('_FOR_TARGET')
++ for var in "${var_templates_list[@]}"
++ mangleVarListGeneric : PKG_CONFIG_PATH _FOR_TARGET
++ local sep=:
++ shift
++ local var=PKG_CONFIG_PATH
++ shift
++ role_suffixes=('_FOR_TARGET')
++ local -a role_suffixes
++ local outputVar=PKG_CONFIG_PATH_x86_64_unknown_linux_gnu
++ declare -gx PKG_CONFIG_PATH_x86_64_unknown_linux_gnu+=
++ for suffix in "${role_suffixes[@]}"
++ local inputVar=PKG_CONFIG_PATH_FOR_TARGET
++ '[' -v PKG_CONFIG_PATH_FOR_TARGET ']'
++ export PKG_CONFIG_PATH_x86_64_unknown_linux_gnu+=/nix/store/wnrc4daqbd6v5ifqlxsj75ky8556zy0p-python3-3.9.12/lib/pkgconfig:/nix/store/842akkfxvrhvsa3mwamzbzxsdbvyi37c-libffi-3.4.2-dev/lib/pkgconfig:/nix/store/5rh2bz76ldjpp3q7ncicriqz2m6cz16v-gmp-with-cxx-6.2.1-dev/lib/pkgconfig:/nix/store/57zv6v6z2iha7rv1zgxdyri9zjj676dd-mpfr-4.1.0-dev/lib/pkgconfig:/nix/store/jpi5v2iqfxzzbn117vqi8vfxl7zhy2h7-boehm-gc-8.0.6-dev/lib/pkgconfig:/nix/store/x6llhvgy2x7bbhci331zj0bpfwbv0pmk-eclib-20210625/lib/pkgconfig:/nix/store/nrbw7zvmr5yw5cvp9kihx8h00iznparq-fflas-ffpack-2.5.0/lib/pkgconfig:/nix/store/38r3gv68xw39q8f7avl4s084c1109ywh-givaro-4.2.0/lib/pkgconfig:/nix/store/3bazka6xkpsn44bl97dilzrhngy7skqp-gsl-2.7.1/lib/pkgconfig:/nix/store/q2k4yvcij4pkmq8kj6h5vxzak6akpqcy-lcalc-2.0.5/lib/pkgconfig:/nix/store/ywym84gjpc9n1dlwrb6qnwi8akcgaps7-linbox-1.7.0/lib/pkgconfig:/nix/store/y4r25h1b5lzs9zkc13x3s2p540khk0ls-m4ri-20200125/lib/pkgconfig:/nix/store/25f06zrhbfk8l9wjnqnwwzlrssjv4sy8-m4rie-20200115/lib/pkgconfig:/nix/store/12jymwmaapqwyaxv5957y26r2bk2ibj6-blas-3-dev/lib/pkgconfig:/nix/store/ybdpj997b2ssdm0vx4gnp2gp6dx0jwpj-lapack-3-dev/lib/pkgconfig:/nix/store/l29i9k8xmdx8k3s47c7jn6dblnid17pr-singular-4.3.0/lib/pkgconfig:/nix/store/d5gfff3xawqk8b7ajkvq1893x3nnhbz1-sqlite-3.38.5-dev/lib/pkgconfig:/nix/store/9b2h32xzn5rwkla4cggigc337rzdkflx-freetype-2.12.0-dev/lib/pkgconfig:/nix/store/38ryqbjx5i1hir1a3sfk4za1yq5fbkpd-zlib-1.2.12-dev/lib/pkgconfig:/nix/store/dfb6xjxpn6dm47n2skban07hjad57gx0-bzip2-1.0.6.0.2-dev/lib/pkgconfig:/nix/store/da9yq93sg2wb6c6shnj2dqzi2wy61m3n-libpng-apng-1.6.37-dev/lib/pkgconfig:/nix/store/n0slsk9mwd19p7s6bl0cvha5h9vpc9cv-qhull-2020.2/lib/pkgconfig:/nix/store/i8f6bk7kj29pi4ryfnmyd8q7sjad7scf-libX11-1.7.2-dev/lib/pkgconfig:/nix/store/azhv91y4h9k2hvnplxyk6vcz3kva1agr-xorgproto-2021.5/share/pkgconfig:/nix/store/a8r4za0cgyg8b0c2zh1hffigrbb6f7hq-libxcb-1.14-dev/lib/pkgconfig:/nix/store/lhmifdfv8r8d6rfpwa88sld97k5wv5h8-tcl-8.6.11/lib/pkgconfig:/nix/store/nmb2yyf3zsjblcxkgz0gaghwahgf7xyb-tk-8.6.11-dev/lib/pkgconfig:/nix/store/c48xzmgd4shfwr5kljj7v3w95x1ba46h-libXft-2.3.4-dev/lib/pkgconfig:/nix/store/950yfgvbpx7ijkifv08x9vrvqnl4bkr5-libXrender-0.9.10-dev/lib/pkgconfig:/nix/store/ihp3bmblz952achbn548zqjm0jw9b4dl-fontconfig-2.13.94-dev/lib/pkgconfig:/nix/store/2qdgxgxyrxxsihn65zgxqamsyvghynni-cddlib-0.94m/lib/pkgconfig
++ PKG_CONFIG_PATH_x86_64_unknown_linux_gnu+=/nix/store/wnrc4daqbd6v5ifqlxsj75ky8556zy0p-python3-3.9.12/lib/pkgconfig:/nix/store/842akkfxvrhvsa3mwamzbzxsdbvyi37c-libffi-3.4.2-dev/lib/pkgconfig:/nix/store/5rh2bz76ldjpp3q7ncicriqz2m6cz16v-gmp-with-cxx-6.2.1-dev/lib/pkgconfig:/nix/store/57zv6v6z2iha7rv1zgxdyri9zjj676dd-mpfr-4.1.0-dev/lib/pkgconfig:/nix/store/jpi5v2iqfxzzbn117vqi8vfxl7zhy2h7-boehm-gc-8.0.6-dev/lib/pkgconfig:/nix/store/x6llhvgy2x7bbhci331zj0bpfwbv0pmk-eclib-20210625/lib/pkgconfig:/nix/store/nrbw7zvmr5yw5cvp9kihx8h00iznparq-fflas-ffpack-2.5.0/lib/pkgconfig:/nix/store/38r3gv68xw39q8f7avl4s084c1109ywh-givaro-4.2.0/lib/pkgconfig:/nix/store/3bazka6xkpsn44bl97dilzrhngy7skqp-gsl-2.7.1/lib/pkgconfig:/nix/store/q2k4yvcij4pkmq8kj6h5vxzak6akpqcy-lcalc-2.0.5/lib/pkgconfig:/nix/store/ywym84gjpc9n1dlwrb6qnwi8akcgaps7-linbox-1.7.0/lib/pkgconfig:/nix/store/y4r25h1b5lzs9zkc13x3s2p540khk0ls-m4ri-20200125/lib/pkgconfig:/nix/store/25f06zrhbfk8l9wjnqnwwzlrssjv4sy8-m4rie-20200115/lib/pkgconfig:/nix/store/12jymwmaapqwyaxv5957y26r2bk2ibj6-blas-3-dev/lib/pkgconfig:/nix/store/ybdpj997b2ssdm0vx4gnp2gp6dx0jwpj-lapack-3-dev/lib/pkgconfig:/nix/store/l29i9k8xmdx8k3s47c7jn6dblnid17pr-singular-4.3.0/lib/pkgconfig:/nix/store/d5gfff3xawqk8b7ajkvq1893x3nnhbz1-sqlite-3.38.5-dev/lib/pkgconfig:/nix/store/9b2h32xzn5rwkla4cggigc337rzdkflx-freetype-2.12.0-dev/lib/pkgconfig:/nix/store/38ryqbjx5i1hir1a3sfk4za1yq5fbkpd-zlib-1.2.12-dev/lib/pkgconfig:/nix/store/dfb6xjxpn6dm47n2skban07hjad57gx0-bzip2-1.0.6.0.2-dev/lib/pkgconfig:/nix/store/da9yq93sg2wb6c6shnj2dqzi2wy61m3n-libpng-apng-1.6.37-dev/lib/pkgconfig:/nix/store/n0slsk9mwd19p7s6bl0cvha5h9vpc9cv-qhull-2020.2/lib/pkgconfig:/nix/store/i8f6bk7kj29pi4ryfnmyd8q7sjad7scf-libX11-1.7.2-dev/lib/pkgconfig:/nix/store/azhv91y4h9k2hvnplxyk6vcz3kva1agr-xorgproto-2021.5/share/pkgconfig:/nix/store/a8r4za0cgyg8b0c2zh1hffigrbb6f7hq-libxcb-1.14-dev/lib/pkgconfig:/nix/store/lhmifdfv8r8d6rfpwa88sld97k5wv5h8-tcl-8.6.11/lib/pkgconfig:/nix/store/nmb2yyf3zsjblcxkgz0gaghwahgf7xyb-tk-8.6.11-dev/lib/pkgconfig:/nix/store/c48xzmgd4shfwr5kljj7v3w95x1ba46h-libXft-2.3.4-dev/lib/pkgconfig:/nix/store/950yfgvbpx7ijkifv08x9vrvqnl4bkr5-libXrender-0.9.10-dev/lib/pkgconfig:/nix/store/ihp3bmblz952achbn548zqjm0jw9b4dl-fontconfig-2.13.94-dev/lib/pkgconfig:/nix/store/2qdgxgxyrxxsihn65zgxqamsyvghynni-cddlib-0.94m/lib/pkgconfig
++ export NIX_PKG_CONFIG_WRAPPER_FLAGS_SET_x86_64_unknown_linux_gnu=1
++ NIX_PKG_CONFIG_WRAPPER_FLAGS_SET_x86_64_unknown_linux_gnu=1
+ set -- --cflags gdlib
+ ((  1 > 0  ))
+ PKG_CONFIG_PATH=/nix/store/wnrc4daqbd6v5ifqlxsj75ky8556zy0p-python3-3.9.12/lib/pkgconfig:/nix/store/842akkfxvrhvsa3mwamzbzxsdbvyi37c-libffi-3.4.2-dev/lib/pkgconfig:/nix/store/5rh2bz76ldjpp3q7ncicriqz2m6cz16v-gmp-with-cxx-6.2.1-dev/lib/pkgconfig:/nix/store/57zv6v6z2iha7rv1zgxdyri9zjj676dd-mpfr-4.1.0-dev/lib/pkgconfig:/nix/store/jpi5v2iqfxzzbn117vqi8vfxl7zhy2h7-boehm-gc-8.0.6-dev/lib/pkgconfig:/nix/store/x6llhvgy2x7bbhci331zj0bpfwbv0pmk-eclib-20210625/lib/pkgconfig:/nix/store/nrbw7zvmr5yw5cvp9kihx8h00iznparq-fflas-ffpack-2.5.0/lib/pkgconfig:/nix/store/38r3gv68xw39q8f7avl4s084c1109ywh-givaro-4.2.0/lib/pkgconfig:/nix/store/3bazka6xkpsn44bl97dilzrhngy7skqp-gsl-2.7.1/lib/pkgconfig:/nix/store/q2k4yvcij4pkmq8kj6h5vxzak6akpqcy-lcalc-2.0.5/lib/pkgconfig:/nix/store/ywym84gjpc9n1dlwrb6qnwi8akcgaps7-linbox-1.7.0/lib/pkgconfig:/nix/store/y4r25h1b5lzs9zkc13x3s2p540khk0ls-m4ri-20200125/lib/pkgconfig:/nix/store/25f06zrhbfk8l9wjnqnwwzlrssjv4sy8-m4rie-20200115/lib/pkgconfig:/nix/store/12jymwmaapqwyaxv5957y26r2bk2ibj6-blas-3-dev/lib/pkgconfig:/nix/store/ybdpj997b2ssdm0vx4gnp2gp6dx0jwpj-lapack-3-dev/lib/pkgconfig:/nix/store/l29i9k8xmdx8k3s47c7jn6dblnid17pr-singular-4.3.0/lib/pkgconfig:/nix/store/d5gfff3xawqk8b7ajkvq1893x3nnhbz1-sqlite-3.38.5-dev/lib/pkgconfig:/nix/store/9b2h32xzn5rwkla4cggigc337rzdkflx-freetype-2.12.0-dev/lib/pkgconfig:/nix/store/38ryqbjx5i1hir1a3sfk4za1yq5fbkpd-zlib-1.2.12-dev/lib/pkgconfig:/nix/store/dfb6xjxpn6dm47n2skban07hjad57gx0-bzip2-1.0.6.0.2-dev/lib/pkgconfig:/nix/store/da9yq93sg2wb6c6shnj2dqzi2wy61m3n-libpng-apng-1.6.37-dev/lib/pkgconfig:/nix/store/n0slsk9mwd19p7s6bl0cvha5h9vpc9cv-qhull-2020.2/lib/pkgconfig:/nix/store/i8f6bk7kj29pi4ryfnmyd8q7sjad7scf-libX11-1.7.2-dev/lib/pkgconfig:/nix/store/azhv91y4h9k2hvnplxyk6vcz3kva1agr-xorgproto-2021.5/share/pkgconfig:/nix/store/a8r4za0cgyg8b0c2zh1hffigrbb6f7hq-libxcb-1.14-dev/lib/pkgconfig:/nix/store/lhmifdfv8r8d6rfpwa88sld97k5wv5h8-tcl-8.6.11/lib/pkgconfig:/nix/store/nmb2yyf3zsjblcxkgz0gaghwahgf7xyb-tk-8.6.11-dev/lib/pkgconfig:/nix/store/c48xzmgd4shfwr5kljj7v3w95x1ba46h-libXft-2.3.4-dev/lib/pkgconfig:/nix/store/950yfgvbpx7ijkifv08x9vrvqnl4bkr5-libXrender-0.9.10-dev/lib/pkgconfig:/nix/store/ihp3bmblz952achbn548zqjm0jw9b4dl-fontconfig-2.13.94-dev/lib/pkgconfig:/nix/store/2qdgxgxyrxxsihn65zgxqamsyvghynni-cddlib-0.94m/lib/pkgconfig
+ exec /nix/store/my48mw5m1qwdkc6vmxrxdf5wn9g5pqp0-pkg-config-0.29.2/bin/pkg-config --cflags gdlib
Package gdlib was not found in the pkg-config search path.
Perhaps you should add the directory containing `gdlib.pc'
to the PKG_CONFIG_PATH environment variable
No package 'gdlib' found
1
```

On 242efdc5a5aff8222c1152c0e4b9262bd02915b6 + revert of d5beaa1a93ea679bc855ac89197d8cbacb60438d (this PR), or on 242efdc5a5aff8222c1152c0e4b9262bd02915b6 + adding `propagatedNativeBuildInputs = [ pkg-config ];` back to `pkgs/development/python-modules/pkgconfig/default.nix`:

```
$ nix-build --pure -E 'with (import ./. {}); sage.with-env' # add with-env = sage-with-env; to sage.nix's passthru
/nix/store/x3lqa1ikr1i31xjbs1rjwasgyzfgdaz9-sage-with-env-9.6

$ nix-shell --pure -E 'with (import ./. {}); sage.doc'

[nix-shell:~/nixpkgs]$ NIX_DEBUG=7 /nix/store/x3lqa1ikr1i31xjbs1rjwasgyzfgdaz9-sage-with-env-9.6/bin/sage
┌────────────────────────────────────────────────────────────────────┐
│ SageMath version 9.6, Release Date: 2022-05-15                     │
│ Using Python 3.9.12. Type "help()" for help.                       │
└────────────────────────────────────────────────────────────────────┘
sage: os.getenv('PKG_CONFIG_PATH')
'/nix/store/l29i9k8xmdx8k3s47c7jn6dblnid17pr-singular-4.3.0/lib/pkgconfig:/nix/store/12jymwmaapqwyaxv5957y26r2bk2ibj6-blas-3-dev/lib/pkgconfig:/nix/store/ybdpj997b2ssdm0vx4gnp2gp6dx0jwpj-lapack-3-dev/lib/pkgconfig:/nix/store/nrbw7zvmr5yw5cvp9kihx8h00iznparq-fflas-ffpack-2.5.0/lib/pkgconfig:/nix/store/38r3gv68xw39q8f7avl4s084c1109ywh-givaro-4.2.0/lib/pkgconfig:/nix/store/yjf6vw0mckdhb4zlrnzmr2fs7lh8qh7x-gd-2.3.3-dev/lib/pkgconfig:/nix/store/da9yq93sg2wb6c6shnj2dqzi2wy61m3n-libpng-apng-1.6.37-dev/lib/pkgconfig:/nix/store/38ryqbjx5i1hir1a3sfk4za1yq5fbkpd-zlib-1.2.12-dev/lib/pkgconfig:/nix/store/3bazka6xkpsn44bl97dilzrhngy7skqp-gsl-2.7.1/lib/pkgconfig:/nix/store/ja9qns58fr8syqnv3nhh7lcwfxv61fvj-linbox-1.7.0/lib/pkgconfig:/nix/store/y4r25h1b5lzs9zkc13x3s2p540khk0ls-m4ri-20200125/lib/pkgconfig'
sage: import subprocess
sage: subprocess.call("/nix/store/prn4gvr4ljmrwnnm508i7m7qh7nfh7gz-pkg-config-wrapper-0.29.2/bin/pkg-config --cflags gdlib".split())
+ source /nix/store/prn4gvr4ljmrwnnm508i7m7qh7nfh7gz-pkg-config-wrapper-0.29.2/nix-support/utils.bash
+ '[' -z '' ']'
+ source /nix/store/prn4gvr4ljmrwnnm508i7m7qh7nfh7gz-pkg-config-wrapper-0.29.2/nix-support/add-flags.sh
++ var_templates_list=(PKG_CONFIG_PATH)
++ accumulateRoles
++ role_suffixes=()
++ declare -ga role_suffixes
++ '[' '' ']'
++ '[' 1 ']'
++ role_suffixes+=('')
++ '[' 1 ']'
++ role_suffixes+=('_FOR_TARGET')
++ for var in "${var_templates_list[@]}"
++ mangleVarListGeneric : PKG_CONFIG_PATH '' _FOR_TARGET
++ local sep=:
++ shift
++ local var=PKG_CONFIG_PATH
++ shift
++ role_suffixes=('' '_FOR_TARGET')
++ local -a role_suffixes
++ local outputVar=PKG_CONFIG_PATH_x86_64_unknown_linux_gnu
++ declare -gx PKG_CONFIG_PATH_x86_64_unknown_linux_gnu+=
++ for suffix in "${role_suffixes[@]}"
++ local inputVar=PKG_CONFIG_PATH
++ '[' -v PKG_CONFIG_PATH ']'
++ export PKG_CONFIG_PATH_x86_64_unknown_linux_gnu+=/nix/store/l29i9k8xmdx8k3s47c7jn6dblnid17pr-singular-4.3.0/lib/pkgconfig:/nix/store/12jymwmaapqwyaxv5957y26r2bk2ibj6-blas-3-dev/lib/pkgconfig:/nix/store/ybdpj997b2ssdm0vx4gnp2gp6dx0jwpj-lapack-3-dev/lib/pkgconfig:/nix/store/nrbw7zvmr5yw5cvp9kihx8h00iznparq-fflas-ffpack-2.5.0/lib/pkgconfig:/nix/store/38r3gv68xw39q8f7avl4s084c1109ywh-givaro-4.2.0/lib/pkgconfig:/nix/store/yjf6vw0mckdhb4zlrnzmr2fs7lh8qh7x-gd-2.3.3-dev/lib/pkgconfig:/nix/store/da9yq93sg2wb6c6shnj2dqzi2wy61m3n-libpng-apng-1.6.37-dev/lib/pkgconfig:/nix/store/38ryqbjx5i1hir1a3sfk4za1yq5fbkpd-zlib-1.2.12-dev/lib/pkgconfig:/nix/store/3bazka6xkpsn44bl97dilzrhngy7skqp-gsl-2.7.1/lib/pkgconfig:/nix/store/ja9qns58fr8syqnv3nhh7lcwfxv61fvj-linbox-1.7.0/lib/pkgconfig:/nix/store/y4r25h1b5lzs9zkc13x3s2p540khk0ls-m4ri-20200125/lib/pkgconfig
++ PKG_CONFIG_PATH_x86_64_unknown_linux_gnu+=/nix/store/l29i9k8xmdx8k3s47c7jn6dblnid17pr-singular-4.3.0/lib/pkgconfig:/nix/store/12jymwmaapqwyaxv5957y26r2bk2ibj6-blas-3-dev/lib/pkgconfig:/nix/store/ybdpj997b2ssdm0vx4gnp2gp6dx0jwpj-lapack-3-dev/lib/pkgconfig:/nix/store/nrbw7zvmr5yw5cvp9kihx8h00iznparq-fflas-ffpack-2.5.0/lib/pkgconfig:/nix/store/38r3gv68xw39q8f7avl4s084c1109ywh-givaro-4.2.0/lib/pkgconfig:/nix/store/yjf6vw0mckdhb4zlrnzmr2fs7lh8qh7x-gd-2.3.3-dev/lib/pkgconfig:/nix/store/da9yq93sg2wb6c6shnj2dqzi2wy61m3n-libpng-apng-1.6.37-dev/lib/pkgconfig:/nix/store/38ryqbjx5i1hir1a3sfk4za1yq5fbkpd-zlib-1.2.12-dev/lib/pkgconfig:/nix/store/3bazka6xkpsn44bl97dilzrhngy7skqp-gsl-2.7.1/lib/pkgconfig:/nix/store/ja9qns58fr8syqnv3nhh7lcwfxv61fvj-linbox-1.7.0/lib/pkgconfig:/nix/store/y4r25h1b5lzs9zkc13x3s2p540khk0ls-m4ri-20200125/lib/pkgconfig
++ for suffix in "${role_suffixes[@]}"
++ local inputVar=PKG_CONFIG_PATH_FOR_TARGET
++ '[' -v PKG_CONFIG_PATH_FOR_TARGET ']'
++ export PKG_CONFIG_PATH_x86_64_unknown_linux_gnu+=:/nix/store/wnrc4daqbd6v5ifqlxsj75ky8556zy0p-python3-3.9.12/lib/pkgconfig:/nix/store/842akkfxvrhvsa3mwamzbzxsdbvyi37c-libffi-3.4.2-dev/lib/pkgconfig:/nix/store/5rh2bz76ldjpp3q7ncicriqz2m6cz16v-gmp-with-cxx-6.2.1-dev/lib/pkgconfig:/nix/store/57zv6v6z2iha7rv1zgxdyri9zjj676dd-mpfr-4.1.0-dev/lib/pkgconfig:/nix/store/jpi5v2iqfxzzbn117vqi8vfxl7zhy2h7-boehm-gc-8.0.6-dev/lib/pkgconfig:/nix/store/x6llhvgy2x7bbhci331zj0bpfwbv0pmk-eclib-20210625/lib/pkgconfig:/nix/store/nrbw7zvmr5yw5cvp9kihx8h00iznparq-fflas-ffpack-2.5.0/lib/pkgconfig:/nix/store/38r3gv68xw39q8f7avl4s084c1109ywh-givaro-4.2.0/lib/pkgconfig:/nix/store/3bazka6xkpsn44bl97dilzrhngy7skqp-gsl-2.7.1/lib/pkgconfig:/nix/store/q2k4yvcij4pkmq8kj6h5vxzak6akpqcy-lcalc-2.0.5/lib/pkgconfig:/nix/store/ywym84gjpc9n1dlwrb6qnwi8akcgaps7-linbox-1.7.0/lib/pkgconfig:/nix/store/y4r25h1b5lzs9zkc13x3s2p540khk0ls-m4ri-20200125/lib/pkgconfig:/nix/store/25f06zrhbfk8l9wjnqnwwzlrssjv4sy8-m4rie-20200115/lib/pkgconfig:/nix/store/12jymwmaapqwyaxv5957y26r2bk2ibj6-blas-3-dev/lib/pkgconfig:/nix/store/ybdpj997b2ssdm0vx4gnp2gp6dx0jwpj-lapack-3-dev/lib/pkgconfig:/nix/store/l29i9k8xmdx8k3s47c7jn6dblnid17pr-singular-4.3.0/lib/pkgconfig:/nix/store/d5gfff3xawqk8b7ajkvq1893x3nnhbz1-sqlite-3.38.5-dev/lib/pkgconfig:/nix/store/9b2h32xzn5rwkla4cggigc337rzdkflx-freetype-2.12.0-dev/lib/pkgconfig:/nix/store/38ryqbjx5i1hir1a3sfk4za1yq5fbkpd-zlib-1.2.12-dev/lib/pkgconfig:/nix/store/dfb6xjxpn6dm47n2skban07hjad57gx0-bzip2-1.0.6.0.2-dev/lib/pkgconfig:/nix/store/da9yq93sg2wb6c6shnj2dqzi2wy61m3n-libpng-apng-1.6.37-dev/lib/pkgconfig:/nix/store/n0slsk9mwd19p7s6bl0cvha5h9vpc9cv-qhull-2020.2/lib/pkgconfig:/nix/store/i8f6bk7kj29pi4ryfnmyd8q7sjad7scf-libX11-1.7.2-dev/lib/pkgconfig:/nix/store/azhv91y4h9k2hvnplxyk6vcz3kva1agr-xorgproto-2021.5/share/pkgconfig:/nix/store/a8r4za0cgyg8b0c2zh1hffigrbb6f7hq-libxcb-1.14-dev/lib/pkgconfig:/nix/store/lhmifdfv8r8d6rfpwa88sld97k5wv5h8-tcl-8.6.11/lib/pkgconfig:/nix/store/nmb2yyf3zsjblcxkgz0gaghwahgf7xyb-tk-8.6.11-dev/lib/pkgconfig:/nix/store/c48xzmgd4shfwr5kljj7v3w95x1ba46h-libXft-2.3.4-dev/lib/pkgconfig:/nix/store/950yfgvbpx7ijkifv08x9vrvqnl4bkr5-libXrender-0.9.10-dev/lib/pkgconfig:/nix/store/ihp3bmblz952achbn548zqjm0jw9b4dl-fontconfig-2.13.94-dev/lib/pkgconfig:/nix/store/2qdgxgxyrxxsihn65zgxqamsyvghynni-cddlib-0.94m/lib/pkgconfig
++ PKG_CONFIG_PATH_x86_64_unknown_linux_gnu+=:/nix/store/wnrc4daqbd6v5ifqlxsj75ky8556zy0p-python3-3.9.12/lib/pkgconfig:/nix/store/842akkfxvrhvsa3mwamzbzxsdbvyi37c-libffi-3.4.2-dev/lib/pkgconfig:/nix/store/5rh2bz76ldjpp3q7ncicriqz2m6cz16v-gmp-with-cxx-6.2.1-dev/lib/pkgconfig:/nix/store/57zv6v6z2iha7rv1zgxdyri9zjj676dd-mpfr-4.1.0-dev/lib/pkgconfig:/nix/store/jpi5v2iqfxzzbn117vqi8vfxl7zhy2h7-boehm-gc-8.0.6-dev/lib/pkgconfig:/nix/store/x6llhvgy2x7bbhci331zj0bpfwbv0pmk-eclib-20210625/lib/pkgconfig:/nix/store/nrbw7zvmr5yw5cvp9kihx8h00iznparq-fflas-ffpack-2.5.0/lib/pkgconfig:/nix/store/38r3gv68xw39q8f7avl4s084c1109ywh-givaro-4.2.0/lib/pkgconfig:/nix/store/3bazka6xkpsn44bl97dilzrhngy7skqp-gsl-2.7.1/lib/pkgconfig:/nix/store/q2k4yvcij4pkmq8kj6h5vxzak6akpqcy-lcalc-2.0.5/lib/pkgconfig:/nix/store/ywym84gjpc9n1dlwrb6qnwi8akcgaps7-linbox-1.7.0/lib/pkgconfig:/nix/store/y4r25h1b5lzs9zkc13x3s2p540khk0ls-m4ri-20200125/lib/pkgconfig:/nix/store/25f06zrhbfk8l9wjnqnwwzlrssjv4sy8-m4rie-20200115/lib/pkgconfig:/nix/store/12jymwmaapqwyaxv5957y26r2bk2ibj6-blas-3-dev/lib/pkgconfig:/nix/store/ybdpj997b2ssdm0vx4gnp2gp6dx0jwpj-lapack-3-dev/lib/pkgconfig:/nix/store/l29i9k8xmdx8k3s47c7jn6dblnid17pr-singular-4.3.0/lib/pkgconfig:/nix/store/d5gfff3xawqk8b7ajkvq1893x3nnhbz1-sqlite-3.38.5-dev/lib/pkgconfig:/nix/store/9b2h32xzn5rwkla4cggigc337rzdkflx-freetype-2.12.0-dev/lib/pkgconfig:/nix/store/38ryqbjx5i1hir1a3sfk4za1yq5fbkpd-zlib-1.2.12-dev/lib/pkgconfig:/nix/store/dfb6xjxpn6dm47n2skban07hjad57gx0-bzip2-1.0.6.0.2-dev/lib/pkgconfig:/nix/store/da9yq93sg2wb6c6shnj2dqzi2wy61m3n-libpng-apng-1.6.37-dev/lib/pkgconfig:/nix/store/n0slsk9mwd19p7s6bl0cvha5h9vpc9cv-qhull-2020.2/lib/pkgconfig:/nix/store/i8f6bk7kj29pi4ryfnmyd8q7sjad7scf-libX11-1.7.2-dev/lib/pkgconfig:/nix/store/azhv91y4h9k2hvnplxyk6vcz3kva1agr-xorgproto-2021.5/share/pkgconfig:/nix/store/a8r4za0cgyg8b0c2zh1hffigrbb6f7hq-libxcb-1.14-dev/lib/pkgconfig:/nix/store/lhmifdfv8r8d6rfpwa88sld97k5wv5h8-tcl-8.6.11/lib/pkgconfig:/nix/store/nmb2yyf3zsjblcxkgz0gaghwahgf7xyb-tk-8.6.11-dev/lib/pkgconfig:/nix/store/c48xzmgd4shfwr5kljj7v3w95x1ba46h-libXft-2.3.4-dev/lib/pkgconfig:/nix/store/950yfgvbpx7ijkifv08x9vrvqnl4bkr5-libXrender-0.9.10-dev/lib/pkgconfig:/nix/store/ihp3bmblz952achbn548zqjm0jw9b4dl-fontconfig-2.13.94-dev/lib/pkgconfig:/nix/store/2qdgxgxyrxxsihn65zgxqamsyvghynni-cddlib-0.94m/lib/pkgconfig
++ export NIX_PKG_CONFIG_WRAPPER_FLAGS_SET_x86_64_unknown_linux_gnu=1
++ NIX_PKG_CONFIG_WRAPPER_FLAGS_SET_x86_64_unknown_linux_gnu=1
+ set -- --cflags gdlib
+ ((  2 > 0  ))
+ PKG_CONFIG_PATH=/nix/store/l29i9k8xmdx8k3s47c7jn6dblnid17pr-singular-4.3.0/lib/pkgconfig:/nix/store/12jymwmaapqwyaxv5957y26r2bk2ibj6-blas-3-dev/lib/pkgconfig:/nix/store/ybdpj997b2ssdm0vx4gnp2gp6dx0jwpj-lapack-3-dev/lib/pkgconfig:/nix/store/nrbw7zvmr5yw5cvp9kihx8h00iznparq-fflas-ffpack-2.5.0/lib/pkgconfig:/nix/store/38r3gv68xw39q8f7avl4s084c1109ywh-givaro-4.2.0/lib/pkgconfig:/nix/store/yjf6vw0mckdhb4zlrnzmr2fs7lh8qh7x-gd-2.3.3-dev/lib/pkgconfig:/nix/store/da9yq93sg2wb6c6shnj2dqzi2wy61m3n-libpng-apng-1.6.37-dev/lib/pkgconfig:/nix/store/38ryqbjx5i1hir1a3sfk4za1yq5fbkpd-zlib-1.2.12-dev/lib/pkgconfig:/nix/store/3bazka6xkpsn44bl97dilzrhngy7skqp-gsl-2.7.1/lib/pkgconfig:/nix/store/ja9qns58fr8syqnv3nhh7lcwfxv61fvj-linbox-1.7.0/lib/pkgconfig:/nix/store/y4r25h1b5lzs9zkc13x3s2p540khk0ls-m4ri-20200125/lib/pkgconfig:/nix/store/wnrc4daqbd6v5ifqlxsj75ky8556zy0p-python3-3.9.12/lib/pkgconfig:/nix/store/842akkfxvrhvsa3mwamzbzxsdbvyi37c-libffi-3.4.2-dev/lib/pkgconfig:/nix/store/5rh2bz76ldjpp3q7ncicriqz2m6cz16v-gmp-with-cxx-6.2.1-dev/lib/pkgconfig:/nix/store/57zv6v6z2iha7rv1zgxdyri9zjj676dd-mpfr-4.1.0-dev/lib/pkgconfig:/nix/store/jpi5v2iqfxzzbn117vqi8vfxl7zhy2h7-boehm-gc-8.0.6-dev/lib/pkgconfig:/nix/store/x6llhvgy2x7bbhci331zj0bpfwbv0pmk-eclib-20210625/lib/pkgconfig:/nix/store/nrbw7zvmr5yw5cvp9kihx8h00iznparq-fflas-ffpack-2.5.0/lib/pkgconfig:/nix/store/38r3gv68xw39q8f7avl4s084c1109ywh-givaro-4.2.0/lib/pkgconfig:/nix/store/3bazka6xkpsn44bl97dilzrhngy7skqp-gsl-2.7.1/lib/pkgconfig:/nix/store/q2k4yvcij4pkmq8kj6h5vxzak6akpqcy-lcalc-2.0.5/lib/pkgconfig:/nix/store/ywym84gjpc9n1dlwrb6qnwi8akcgaps7-linbox-1.7.0/lib/pkgconfig:/nix/store/y4r25h1b5lzs9zkc13x3s2p540khk0ls-m4ri-20200125/lib/pkgconfig:/nix/store/25f06zrhbfk8l9wjnqnwwzlrssjv4sy8-m4rie-20200115/lib/pkgconfig:/nix/store/12jymwmaapqwyaxv5957y26r2bk2ibj6-blas-3-dev/lib/pkgconfig:/nix/store/ybdpj997b2ssdm0vx4gnp2gp6dx0jwpj-lapack-3-dev/lib/pkgconfig:/nix/store/l29i9k8xmdx8k3s47c7jn6dblnid17pr-singular-4.3.0/lib/pkgconfig:/nix/store/d5gfff3xawqk8b7ajkvq1893x3nnhbz1-sqlite-3.38.5-dev/lib/pkgconfig:/nix/store/9b2h32xzn5rwkla4cggigc337rzdkflx-freetype-2.12.0-dev/lib/pkgconfig:/nix/store/38ryqbjx5i1hir1a3sfk4za1yq5fbkpd-zlib-1.2.12-dev/lib/pkgconfig:/nix/store/dfb6xjxpn6dm47n2skban07hjad57gx0-bzip2-1.0.6.0.2-dev/lib/pkgconfig:/nix/store/da9yq93sg2wb6c6shnj2dqzi2wy61m3n-libpng-apng-1.6.37-dev/lib/pkgconfig:/nix/store/n0slsk9mwd19p7s6bl0cvha5h9vpc9cv-qhull-2020.2/lib/pkgconfig:/nix/store/i8f6bk7kj29pi4ryfnmyd8q7sjad7scf-libX11-1.7.2-dev/lib/pkgconfig:/nix/store/azhv91y4h9k2hvnplxyk6vcz3kva1agr-xorgproto-2021.5/share/pkgconfig:/nix/store/a8r4za0cgyg8b0c2zh1hffigrbb6f7hq-libxcb-1.14-dev/lib/pkgconfig:/nix/store/lhmifdfv8r8d6rfpwa88sld97k5wv5h8-tcl-8.6.11/lib/pkgconfig:/nix/store/nmb2yyf3zsjblcxkgz0gaghwahgf7xyb-tk-8.6.11-dev/lib/pkgconfig:/nix/store/c48xzmgd4shfwr5kljj7v3w95x1ba46h-libXft-2.3.4-dev/lib/pkgconfig:/nix/store/950yfgvbpx7ijkifv08x9vrvqnl4bkr5-libXrender-0.9.10-dev/lib/pkgconfig:/nix/store/ihp3bmblz952achbn548zqjm0jw9b4dl-fontconfig-2.13.94-dev/lib/pkgconfig:/nix/store/2qdgxgxyrxxsihn65zgxqamsyvghynni-cddlib-0.94m/lib/pkgconfig
+ exec /nix/store/my48mw5m1qwdkc6vmxrxdf5wn9g5pqp0-pkg-config-0.29.2/bin/pkg-config --cflags gdlib
-I/nix/store/yjf6vw0mckdhb4zlrnzmr2fs7lh8qh7x-gd-2.3.3-dev/include
0
```
[Line 19 of the wrapper](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/pkg-config-wrapper/pkg-config-wrapper.sh#L19) gets executed in both cases. But previously it effectively appended stuff to [Sage's `PKG_CONFIG_PATH`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/science/math/sage/sage-env.nix#L106): `PKG_CONFIG_PATH_x86_64_unknown_linux_gnu` was the concatenation of our `PKG_CONFIG_PATH` and `PKG_CONFIG_PATH_FOR_TARGET` (since `''` and `_FOR_TARGET` were both elements of `role_suffixes`), and then `PKG_CONFIG_PATH` was set to `PKG_CONFIG_PATH_x86_64_unknown_linux_gnu`. Therefore, Sage's changes to `PKG_CONFIG_PATH` were preserved. Now, since `''` is not in `role_suffixes`, `PKG_CONFIG_PATH` is effectively clobbered and replaced by `PKG_CONFIG_PATH_FOR_TARGET`, which we don't set.
