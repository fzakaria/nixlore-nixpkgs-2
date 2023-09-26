From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphviz: 8.1.0 -> 9.0.0
Date: Tue, 26 Sep 2023 21:53:26 +0000
Message-ID: <256066.c1736353076@nixpkgs.nixlore.dev>
In-Reply-To: <256066@nixpkgs.nixlore.dev>
References: <256066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256066#issuecomment-1736353076
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

so.... nixpkgs-review got stuck on
```
[3/22088/23866 built (122 failed), 34 copied (1320.9/1321.0 MiB), 857.2 MiB DL] building gi-adwaita-1.0.6 (configurePhase): (process:246): GLib-GObject-CRITICAL **: 21:00:41.214: g_type_add_interface_static: assertion 'G_TYPE_IS_INSTANTIA
```
i skimmed through failures and didn't spot anything related to graphviz
when i tried copying output my terminal crashed :-(

I also tried, using basic shell foo to build a list of direct dependents only  ( derivations  that have graphviz in its arguments )
here is build log from that

graphviz.sh
```sh
+ nix build .#moserial
+ nix build .#plantuml
+ nix build .#aptly
+ nix build .#sbomnix
+ nix build .#asciidoc
+ nix build .#tiscamera
+ nix build .#libinput
+ nix build .#libjxl
+ nix build .#opencv4
+ nix build .#opencv3
+ nix build .#open62541
+ nix build .#arpa2common
+ nix build .#gdal
error: builder for '/nix/store/nk5h0ipg8s5y57zsfa25kch7yvhlz2ch-proj-9.2.1.drv' failed with exit code 2;
       last 10 log lines:
       >
       >
       > 98% tests passed, 1 tests failed out of 60
       >
       > Total Test time (real) =  24.75 sec
       >
       > The following tests FAILED:
       >    54 - proj_test_cpp_api (Failed)
       > Errors while running CTest
       > make: *** [Makefile:91: test] Error 8
       For full logs, run 'nix log /nix/store/nk5h0ipg8s5y57zsfa25kch7yvhlz2ch-proj-9.2.1.drv'.
error (ignored): error: cannot unlink '/tmp/nix-build-openmpi-4.1.5.drv-1/openmpi-4.1.5': Directory not empty
error: 1 dependencies of derivation '/nix/store/6b4pyldggwh12ck713mhwhh0lg4d70yc-gdal-3.7.2.drv' failed to build
+ nix build .#fltk
+ nix build .#waylandpp
+ nix build .#libcamera
+ nix build .#drumstick
error: flake 'git+file:///home/kirillvr/nixpkgs' does not provide attribute 'packages.x86_64-linux.drumstick', 'legacyPackages.x86_64-linux.drumstick' or 'drumstick'
+ nix build .#tracker
+ nix build .#roctracer
+ nix build .#quickmem
+ nix build .#ftxui
+ nix build .#properties-cpp
+ nix build .#openzwave
+ nix build .#ns-3
+ nix build .#libsidplayfp
+ nix build .#rocdbgapi
+ nix build .#wayland
+ nix build .#presage
+ nix build .#libftdi
+ nix build .#pipewire
+ nix build .#alkimia
error: flake 'git+file:///home/kirillvr/nixpkgs' does not provide attribute 'packages.x86_64-linux.alkimia', 'legacyPackages.x86_64-linux.alkimia' or 'alkimia'
+ nix build .#ganv
+ nix build .#exiv2
+ nix build .#libnice
+ nix build .#quickder
+ nix build .#tora
+ nix build .#mathcomp
error: flake 'git+file:///home/kirillvr/nixpkgs' does not provide attribute 'packages.x86_64-linux.mathcomp', 'legacyPackages.x86_64-linux.mathcomp' or 'mathcomp'
+ nix build .#rdc
error: builder for '/nix/store/0s0ki5ylry7q5jliaxjlhjlsrxwf535k-rdc-5.4.2.drv' failed with exit code 2;
       last 10 log lines:
       >       |                                        ~~~~~~~~~~~~~~
       >  1002 |     });
       >       |     ~
       > /nix/store/7my8iqljjy5kfb7233ajqc7zr1zm1pw8-abseil-cpp-20230125.3/include/absl/strings/cord.h:1564:48: note:   initializing argument 1 of 'void absl::lts_20230125::Cord::ForEachChunk(int) const'
       >  1564 |     absl::FunctionRef<void(absl::string_view)> callback) const {
       >       |     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~
       > make[2]: *** [client/CMakeFiles/rdc_client_smi.dir/build.make:90: client/CMakeFiles/rdc_client_smi.dir/src/rdc_client_main.cc.o] Error 1
       > make[2]: *** [client/CMakeFiles/rdc_client_smi.dir/build.make:104: client/CMakeFiles/rdc_client_smi.dir/src/rdc_client_utils.cc.o] Error 1
       > make[1]: *** [CMakeFiles/Makefile2:830: client/CMakeFiles/rdc_client_smi.dir/all] Error 2
       > make: *** [Makefile:156: all] Error 2
       For full logs, run 'nix log /nix/store/0s0ki5ylry7q5jliaxjlhjlsrxwf535k-rdc-5.4.2.drv'.
+ nix build .#edb
+ nix build .#spin
+ nix build .#frama-c
error: flake 'git+file:///home/kirillvr/nixpkgs' does not provide attribute 'packages.x86_64-linux.frama-c', 'legacyPackages.x86_64-linux.frama-c' or 'frama-c'
       Did you mean framac?
+ nix build .#cutter
+ nix build .#schemaspy
+ nix build .#ikos
error:
       … in the condition of the assert statement

         at /nix/store/7krsnpa3rhgd8jxbai2qdrily0xjsk3c-source/lib/customisation.nix:222:17:

          221|     in commonAttrs // {
          222|       drvPath = assert condition; drv.drvPath;
             |                 ^
          223|       outPath = assert condition; drv.outPath;

       … while evaluating the attribute 'handled'

         at /nix/store/7krsnpa3rhgd8jxbai2qdrily0xjsk3c-source/pkgs/stdenv/generic/check-meta.nix:447:7:

          446|       # or, alternatively, just output a warning message.
          447|       handled =
             |       ^
          448|         {

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: Package ‘ikos-3.1’ in /nix/store/7krsnpa3rhgd8jxbai2qdrily0xjsk3c-source/pkgs/development/tools/analysis/ikos/default.nix:38 has an unfree license (‘nasa13’), refusing to evaluate.

       a) To temporarily allow unfree packages, you can use an environment variable
          for a single invocation of the nix tools.

            $ export NIXPKGS_ALLOW_UNFREE=1

        Note: For `nix shell`, `nix build`, `nix develop` or any other Nix 2.4+
        (Flake) command, `--impure` must be passed in order to read this
        environment variable.

       b) For `nixos-rebuild` you can set
         { nixpkgs.config.allowUnfree = true; }
       in configuration.nix to override this.

       Alternatively you can configure a predicate to allow specific packages:
         { nixpkgs.config.allowUnfreePredicate = pkg: builtins.elem (lib.getName pkg) [
             "ikos"
           ];
         }

       c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
         { allowUnfree = true; }
       to ~/.config/nixpkgs/config.nix.
+ nix build .#hip
+ nix build .#vala
+ nix build .#souffle
+ nix build .#factor98
error: flake 'git+file:///home/kirillvr/nixpkgs' does not provide attribute 'packages.x86_64-linux.factor98', 'legacyPackages.x86_64-linux.factor98' or 'factor98'
       Did you mean factorio?
+ nix build .#python3Packages.p4c
error: flake 'git+file:///home/kirillvr/nixpkgs' does not provide attribute 'packages.x86_64-linux.python3Packages.p4c', 'legacyPackages.x86_64-linux.python3Packages.p4c' or 'python3Packages.p4c'
       Did you mean one of crc, dvc, epc, irc or jc?
+ nix build .#python3Packages.tf2onnx
error:
       … while evaluating the attribute 'drvPath'

         at /nix/store/7krsnpa3rhgd8jxbai2qdrily0xjsk3c-source/lib/customisation.nix:222:7:

          221|     in commonAttrs // {
          222|       drvPath = assert condition; drv.drvPath;
             |       ^
          223|       outPath = assert condition; drv.outPath;

       … while evaluating the attribute 'drvPath'

         at /nix/store/7krsnpa3rhgd8jxbai2qdrily0xjsk3c-source/lib/customisation.nix:222:7:

          221|     in commonAttrs // {
          222|       drvPath = assert condition; drv.drvPath;
             |       ^
          223|       outPath = assert condition; drv.outPath;

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: Package ‘python3.10-tensorflow-2.11.1’ in /nix/store/7krsnpa3rhgd8jxbai2qdrily0xjsk3c-source/pkgs/development/python-modules/tensorflow/default.nix:446 is marked as broken, refusing to evaluate.

       a) To temporarily allow broken packages, you can use an environment variable
          for a single invocation of the nix tools.

            $ export NIXPKGS_ALLOW_BROKEN=1

        Note: For `nix shell`, `nix build`, `nix develop` or any other Nix 2.4+
        (Flake) command, `--impure` must be passed in order to read this
        environment variable.

       b) For `nixos-rebuild` you can set
         { nixpkgs.config.allowBroken = true; }
       in configuration.nix to override this.

       c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
         { allowBroken = true; }
       to ~/.config/nixpkgs/config.nix.
+ nix build .#python3Packages.sphinx-automodapi
+ nix build .#python3Packages.pytm
error: builder for '/nix/store/6adgh0hp6mw1dlgfs7p48whbs5v8hb6r-python3.10-scipy-1.11.2.drv' failed with exit code 1;
       last 10 log lines:
       >        -965.83653199, -147.15689989,  -29.64700054, -593.89349262,
       >        -114.06569874, -950.80985008])
       >         solver     = <function gcrotmk at 0x7ffff4134a60>
       >         tol        = 0.0
       >         tols       = array([0.e+00, 1.e-10, 1.e-08, 1.e-06, 1.e-04, 1.e-02, 1.e+00, 1.e+02,
       >           inf])
       >         x          = array([nan, nan, nan, nan, nan, nan, nan, nan, nan, nan])
       > =========================== short test summary info ============================
       > FAILED lib/python3.10/site-packages/scipy/sparse/linalg/_isolve/tests/test_iterative.py::test_atol[gcrotmk] - assert 389 == 0
       > = 1 failed, 42012 passed, 2820 skipped, 136 xfailed, 10 xpassed in 266.53s (0:04:26) =
       For full logs, run 'nix log /nix/store/6adgh0hp6mw1dlgfs7p48whbs5v8hb6r-python3.10-scipy-1.11.2.drv'.
error: 1 dependencies of derivation '/nix/store/ygjhwj2mr5qbpamrnh1wf08n1r6qglhi-python3.10-fonttools-4.38.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/6j3b5903yarark5p6g1abhwnqgjjmywf-python3.10-matplotlib-3.7.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ga84ngld63ivva2fj8kl2md3fqcz4pfj-python3.10-pytest-regressions-2.4.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/dj1psd92ycfyv93bw9f3fhy1wv7hibwd-python3.10-markdown-it-py-2.2.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/4cvbq1ncijyz2f86yyg5hwn1059hafi2-python3.10-rich-13.3.5.drv' failed to build
error: 1 dependencies of derivation '/nix/store/giqycxp6wqfrkzg5zl2f6gz5flp6w51v-python3.10-flask-limiter-3.3.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/slj2gynhgkr9d238c1nggwhwa8ks1mvd-python3.10-httpbin-0.7.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/rclksh93dpnzlf97yx482fg64wza1gb7-python3.10-pytest-httpbin-1.0.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/cvcll3wqip81ji476lkyyklsdgslmsir-python3.10-httpcore-0.17.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/q4izkrbi4h50sg3g50flsnk8rdvb2qkl-python3.10-httpx-0.24.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/l5gixv04c5i56j213b4xkzp1byjwv4qd-python3.10-mocket-3.11.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/mq9v3rv37avxcrislsf0ig189cwcapqm-python3.10-geoip2-4.7.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ac6fwwxzfb181ib63icp2nmkvnl66x3r-python3.10-Django-4.2.5.drv' failed to build
error: 1 dependencies of derivation '/nix/store/4r2i82lkrbf947a55328349x8fb3n6g8-python3.10-factory-boy-3.3.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/3py23b08cj6qr949ws7kanz0wbfxpzvx-python3.10-pytest-randomly-3.13.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/fq8gsylhr23ddz3m8ma47j6vzw6cc9jn-python3.10-httplib2-0.21.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/5kg6dvshg5z8ylx3h9h0lfjqz74yy4kx-python3.10-plantuml-0.3.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/8zykwm4m9lphijbm3y8zxsmjl7860xn0-python3.10-pytm-1.2.0.drv' failed to build
+ nix build .#python3Packages.mxnet
+ nix build .#python3Packages.pipdeptree
error: builder for '/nix/store/6adgh0hp6mw1dlgfs7p48whbs5v8hb6r-python3.10-scipy-1.11.2.drv' failed with exit code 1;
       last 10 log lines:
       >        -965.83653199, -147.15689989,  -29.64700054, -593.89349262,
       >        -114.06569874, -950.80985008])
       >         solver     = <function gcrotmk at 0x7ffff4130a60>
       >         tol        = 0.0
       >         tols       = array([0.e+00, 1.e-10, 1.e-08, 1.e-06, 1.e-04, 1.e-02, 1.e+00, 1.e+02,
       >           inf])
       >         x          = array([nan, nan, nan, nan, nan, nan, nan, nan, nan, nan])
       > =========================== short test summary info ============================
       > FAILED lib/python3.10/site-packages/scipy/sparse/linalg/_isolve/tests/test_iterative.py::test_atol[gcrotmk] - assert 389 == 0
       > = 1 failed, 42012 passed, 2820 skipped, 136 xfailed, 10 xpassed in 353.76s (0:05:53) =
       For full logs, run 'nix log /nix/store/6adgh0hp6mw1dlgfs7p48whbs5v8hb6r-python3.10-scipy-1.11.2.drv'.
error: 1 dependencies of derivation '/nix/store/ygjhwj2mr5qbpamrnh1wf08n1r6qglhi-python3.10-fonttools-4.38.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/6j3b5903yarark5p6g1abhwnqgjjmywf-python3.10-matplotlib-3.7.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/w9k49pznhkbc1wlana648nacnvsfr0in-python3.10-pint-0.22.drv' failed to build
error: 1 dependencies of derivation '/nix/store/x0rzdqx6ibv6h1b4sj2ik9k051gnwlpi-python3.10-vulture-2.7.drv' failed to build
error: 1 dependencies of derivation '/nix/store/jhiksgyixmps6ph2blk59x4l2s1vkxw3-python3.10-pylama-8.4.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/r7pg16b9shi1ajbn14fmfpxhj99hlvcm-python3.10-isort-5.12.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/18lqpak81pqmnfqb9xyxmafb05m4yqji-python3.10-pylint-2.17.5.drv' failed to build
error: 1 dependencies of derivation '/nix/store/vbhwkj3950njjmpbjg37dgh2yhl9d5n6-python3.10-diff-cover-7.7.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/2hqgcaavfgswvndaykjzsvwipxy9pa5a-python3.10-pipdeptree-2.13.0.drv' failed to build
+ nix build .#python3Packages.pygraphviz
+ nix build .#python3Packages.anytree
+ nix build .#python3Packages.dot2tex
+ nix build .#python3Packages.pyhepmc
+ nix build .#python3Packages.catboost
error: builder for '/nix/store/6adgh0hp6mw1dlgfs7p48whbs5v8hb6r-python3.10-scipy-1.11.2.drv' failed with exit code 1;
       last 10 log lines:
       >        -965.83653199, -147.15689989,  -29.64700054, -593.89349262,
       >        -114.06569874, -950.80985008])
       >         solver     = <function gcrotmk at 0x7ffff4130a60>
       >         tol        = 0.0
       >         tols       = array([0.e+00, 1.e-10, 1.e-08, 1.e-06, 1.e-04, 1.e-02, 1.e+00, 1.e+02,
       >           inf])
       >         x          = array([nan, nan, nan, nan, nan, nan, nan, nan, nan, nan])
       > =========================== short test summary info ============================
       > FAILED lib/python3.10/site-packages/scipy/sparse/linalg/_isolve/tests/test_iterative.py::test_atol[gcrotmk] - assert 389 == 0
       > = 1 failed, 42012 passed, 2820 skipped, 136 xfailed, 10 xpassed in 983.60s (0:16:23) =
       For full logs, run 'nix log /nix/store/6adgh0hp6mw1dlgfs7p48whbs5v8hb6r-python3.10-scipy-1.11.2.drv'.
error: 1 dependencies of derivation '/nix/store/rgp4fzb7sfmfcfvnfk01f5nhf98m84kh-python3.10-catboost-1.0.5.drv' failed to build
+ nix build .#python3Packages.xdot
+ nix build .#python3Packages.scapy
error: builder for '/nix/store/6adgh0hp6mw1dlgfs7p48whbs5v8hb6r-python3.10-scipy-1.11.2.drv' failed with exit code 1;
       last 10 log lines:
       >        -965.83653199, -147.15689989,  -29.64700054, -593.89349262,
       >        -114.06569874, -950.80985008])
       >         solver     = <function gcrotmk at 0x7ffff4130a60>
       >         tol        = 0.0
       >         tols       = array([0.e+00, 1.e-10, 1.e-08, 1.e-06, 1.e-04, 1.e-02, 1.e+00, 1.e+02,
       >           inf])
       >         x          = array([nan, nan, nan, nan, nan, nan, nan, nan, nan, nan])
       > =========================== short test summary info ============================
       > FAILED lib/python3.10/site-packages/scipy/sparse/linalg/_isolve/tests/test_iterative.py::test_atol[gcrotmk] - assert 389 == 0
       > = 1 failed, 42012 passed, 2820 skipped, 136 xfailed, 10 xpassed in 220.94s (0:03:40) =
       For full logs, run 'nix log /nix/store/6adgh0hp6mw1dlgfs7p48whbs5v8hb6r-python3.10-scipy-1.11.2.drv'.
error: 1 dependencies of derivation '/nix/store/ygjhwj2mr5qbpamrnh1wf08n1r6qglhi-python3.10-fonttools-4.38.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/6j3b5903yarark5p6g1abhwnqgjjmywf-python3.10-matplotlib-3.7.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/xf55ga3lx76ykq60cwjzrhgdkgbzc6fw-python3.10-scapy-2.5.0.drv' failed to build
+ nix build .#python3Packages.soco
+ nix build .#python3Packages.diagrams
+ nix build .#python3Packages.skidl
error: builder for '/nix/store/6adgh0hp6mw1dlgfs7p48whbs5v8hb6r-python3.10-scipy-1.11.2.drv' failed with exit code 1;
       last 10 log lines:
       >        -965.83653199, -147.15689989,  -29.64700054, -593.89349262,
       >        -114.06569874, -950.80985008])
       >         solver     = <function gcrotmk at 0x7ffff4134a60>
       >         tol        = 0.0
       >         tols       = array([0.e+00, 1.e-10, 1.e-08, 1.e-06, 1.e-04, 1.e-02, 1.e+00, 1.e+02,
       >           inf])
       >         x          = array([nan, nan, nan, nan, nan, nan, nan, nan, nan, nan])
       > =========================== short test summary info ============================
       > FAILED lib/python3.10/site-packages/scipy/sparse/linalg/_isolve/tests/test_iterative.py::test_atol[gcrotmk] - assert 389 == 0
       > = 1 failed, 42012 passed, 2820 skipped, 136 xfailed, 10 xpassed in 325.32s (0:05:25) =
       For full logs, run 'nix log /nix/store/6adgh0hp6mw1dlgfs7p48whbs5v8hb6r-python3.10-scipy-1.11.2.drv'.
error: 1 dependencies of derivation '/nix/store/x8n6djwqqjplr93y3ms255bcsi8zzqsl-python3.10-PySpice-1.5.drv' failed to build
error: 1 dependencies of derivation '/nix/store/nm15n62qj9p6izj88nql6f3gh4j635al-python3.10-skidl-1.0.0.drv' failed to build
+ nix build .#python3Packages.transitions
+ nix build .#python3Packages.pycflow2dot
+ nix build .#python3Packages.graphviz
+ nix build .#python3Packages.ibis-framework
error: builder for '/nix/store/6adgh0hp6mw1dlgfs7p48whbs5v8hb6r-python3.10-scipy-1.11.2.drv' failed with exit code 1;
       last 10 log lines:
       >        -965.83653199, -147.15689989,  -29.64700054, -593.89349262,
       >        -114.06569874, -950.80985008])
       >         solver     = <function gcrotmk at 0x7ffff4134a60>
       >         tol        = 0.0
       >         tols       = array([0.e+00, 1.e-10, 1.e-08, 1.e-06, 1.e-04, 1.e-02, 1.e+00, 1.e+02,
       >           inf])
       >         x          = array([nan, nan, nan, nan, nan, nan, nan, nan, nan, nan])
       > =========================== short test summary info ============================
       > FAILED lib/python3.10/site-packages/scipy/sparse/linalg/_isolve/tests/test_iterative.py::test_atol[gcrotmk] - assert 389 == 0
       > = 1 failed, 42012 passed, 2820 skipped, 136 xfailed, 10 xpassed in 306.52s (0:05:06) =
       For full logs, run 'nix log /nix/store/6adgh0hp6mw1dlgfs7p48whbs5v8hb6r-python3.10-scipy-1.11.2.drv'.
error: 1 dependencies of derivation '/nix/store/ygjhwj2mr5qbpamrnh1wf08n1r6qglhi-python3.10-fonttools-4.38.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/9pfhj017488mnkkgp4jcxskm5h23dg7i-python3.10-pyarrow-13.0.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/iicmgs0xf6xmpdgl39ng8433rd4cavwy-python3.10-ibis-framework-6.1.0.drv' failed to build
+ nix build .#python3Packages.bambi
error:
       … while evaluating the attribute 'drvPath'

         at /nix/store/7krsnpa3rhgd8jxbai2qdrily0xjsk3c-source/lib/customisation.nix:222:7:

          221|     in commonAttrs // {
          222|       drvPath = assert condition; drv.drvPath;
             |       ^
          223|       outPath = assert condition; drv.outPath;

       … while evaluating the attribute 'drvPath'

         at /nix/store/7krsnpa3rhgd8jxbai2qdrily0xjsk3c-source/lib/customisation.nix:222:7:

          221|     in commonAttrs // {
          222|       drvPath = assert condition; drv.drvPath;
             |       ^
          223|       outPath = assert condition; drv.outPath;

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: Package ‘python3.10-tensorflow-2.11.1’ in /nix/store/7krsnpa3rhgd8jxbai2qdrily0xjsk3c-source/pkgs/development/python-modules/tensorflow/default.nix:446 is marked as broken, refusing to evaluate.

       a) To temporarily allow broken packages, you can use an environment variable
          for a single invocation of the nix tools.

            $ export NIXPKGS_ALLOW_BROKEN=1

        Note: For `nix shell`, `nix build`, `nix develop` or any other Nix 2.4+
        (Flake) command, `--impure` must be passed in order to read this
        environment variable.

       b) For `nixos-rebuild` you can set
         { nixpkgs.config.allowBroken = true; }
       in configuration.nix to override this.

       c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
         { allowBroken = true; }
       to ~/.config/nixpkgs/config.nix.
+ nix build .#python3Packages.gprof2dot
+ nix build .#python3Packages.pydeps
+ nix build .#python3Packages.objgraph
+ nix build .#python3Packages.objgraph
+ nix build .#python3Packages.streamz
error: builder for '/nix/store/6adgh0hp6mw1dlgfs7p48whbs5v8hb6r-python3.10-scipy-1.11.2.drv' failed with exit code 1;
       last 10 log lines:
       >        -965.83653199, -147.15689989,  -29.64700054, -593.89349262,
       >        -114.06569874, -950.80985008])
       >         solver     = <function gcrotmk at 0x7ffff4130a60>
       >         tol        = 0.0
       >         tols       = array([0.e+00, 1.e-10, 1.e-08, 1.e-06, 1.e-04, 1.e-02, 1.e+00, 1.e+02,
       >           inf])
       >         x          = array([nan, nan, nan, nan, nan, nan, nan, nan, nan, nan])
       > =========================== short test summary info ============================
       > FAILED lib/python3.10/site-packages/scipy/sparse/linalg/_isolve/tests/test_iterative.py::test_atol[gcrotmk] - assert 389 == 0
       > = 1 failed, 42012 passed, 2820 skipped, 136 xfailed, 10 xpassed in 240.71s (0:04:00) =
       For full logs, run 'nix log /nix/store/6adgh0hp6mw1dlgfs7p48whbs5v8hb6r-python3.10-scipy-1.11.2.drv'.
error: 1 dependencies of derivation '/nix/store/ygjhwj2mr5qbpamrnh1wf08n1r6qglhi-python3.10-fonttools-4.38.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/9pfhj017488mnkkgp4jcxskm5h23dg7i-python3.10-pyarrow-13.0.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/mc46md5v30ipck95dfqwsfn7gvwrz8ry-python3.10-dask-2023.8.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/b85cf02j98w3ywlg5vf250450ypcla55-python3.10-distributed-2023.8.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/wsmmli4r5w90l1c6n0gvvj49j1hqyxqs-python3.10-streamz-0.6.4.drv' failed to build
+ nix build .#python3Packages.pyro-ppl
error: builder for '/nix/store/6adgh0hp6mw1dlgfs7p48whbs5v8hb6r-python3.10-scipy-1.11.2.drv' failed with exit code 1;
       last 10 log lines:
       >        -965.83653199, -147.15689989,  -29.64700054, -593.89349262,
       >        -114.06569874, -950.80985008])
       >         solver     = <function gcrotmk at 0x7ffff4130a60>
       >         tol        = 0.0
       >         tols       = array([0.e+00, 1.e-10, 1.e-08, 1.e-06, 1.e-04, 1.e-02, 1.e+00, 1.e+02,
       >           inf])
       >         x          = array([nan, nan, nan, nan, nan, nan, nan, nan, nan, nan])
       > =========================== short test summary info ============================
       > FAILED lib/python3.10/site-packages/scipy/sparse/linalg/_isolve/tests/test_iterative.py::test_atol[gcrotmk] - assert 389 == 0
       > = 1 failed, 42012 passed, 2820 skipped, 136 xfailed, 10 xpassed in 222.65s (0:03:42) =
       For full logs, run 'nix log /nix/store/6adgh0hp6mw1dlgfs7p48whbs5v8hb6r-python3.10-scipy-1.11.2.drv'.
error: 1 dependencies of derivation '/nix/store/ygjhwj2mr5qbpamrnh1wf08n1r6qglhi-python3.10-fonttools-4.38.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/6j3b5903yarark5p6g1abhwnqgjjmywf-python3.10-matplotlib-3.7.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ga84ngld63ivva2fj8kl2md3fqcz4pfj-python3.10-pytest-regressions-2.4.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/dj1psd92ycfyv93bw9f3fhy1wv7hibwd-python3.10-markdown-it-py-2.2.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/4cvbq1ncijyz2f86yyg5hwn1059hafi2-python3.10-rich-13.3.5.drv' failed to build
error: 1 dependencies of derivation '/nix/store/giqycxp6wqfrkzg5zl2f6gz5flp6w51v-python3.10-flask-limiter-3.3.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/fj22h95pc2jncvf4h9y424klgggypczd-python3.10-tqdm-4.64.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/1wbjhzr5h8rp11d2bf7627hzfwb5gjwi-python3.10-pyro-ppl-1.8.6.drv' failed to build
+ nix build .#python3Packages.pydot
+ nix build .#squashfs-tools-ng
+ nix build .#ceph
error: builder for '/nix/store/6adgh0hp6mw1dlgfs7p48whbs5v8hb6r-python3.10-scipy-1.11.2.drv' failed with exit code 1;
       last 10 log lines:
       >        -965.83653199, -147.15689989,  -29.64700054, -593.89349262,
       >        -114.06569874, -950.80985008])
       >         solver     = <function gcrotmk at 0x7ffff4130a60>
       >         tol        = 0.0
       >         tols       = array([0.e+00, 1.e-10, 1.e-08, 1.e-06, 1.e-04, 1.e-02, 1.e+00, 1.e+02,
       >           inf])
       >         x          = array([nan, nan, nan, nan, nan, nan, nan, nan, nan, nan])
       > =========================== short test summary info ============================
       > FAILED lib/python3.10/site-packages/scipy/sparse/linalg/_isolve/tests/test_iterative.py::test_atol[gcrotmk] - assert 389 == 0
       > = 1 failed, 42012 passed, 2820 skipped, 136 xfailed, 10 xpassed in 260.16s (0:04:20) =
       For full logs, run 'nix log /nix/store/6adgh0hp6mw1dlgfs7p48whbs5v8hb6r-python3.10-scipy-1.11.2.drv'.
error: 1 dependencies of derivation '/nix/store/z3l1d7g2yryqjarmh67138xk3np2n2j8-python3-3.10.12-env.drv' failed to build
error: 1 dependencies of derivation '/nix/store/qdhn1b0j0mw7qd9g0nqx56qx774vfrq3-ceph-18.2.0.drv' failed to build
+ nix build .#nix-du
+ nix build .#mdbook-graphviz
+ nix build .#freeorion
+ nix build .#widelands
+ nix build .#minetest
+ nix build .#hol
error: builder for '/nix/store/6adgh0hp6mw1dlgfs7p48whbs5v8hb6r-python3.10-scipy-1.11.2.drv' failed with exit code 1;
       last 10 log lines:
       >        -965.83653199, -147.15689989,  -29.64700054, -593.89349262,
       >        -114.06569874, -950.80985008])
       >         solver     = <function gcrotmk at 0x7ffff4130a60>
       >         tol        = 0.0
       >         tols       = array([0.e+00, 1.e-10, 1.e-08, 1.e-06, 1.e-04, 1.e-02, 1.e+00, 1.e+02,
       >           inf])
       >         x          = array([nan, nan, nan, nan, nan, nan, nan, nan, nan, nan])
       > =========================== short test summary info ============================
       > FAILED lib/python3.10/site-packages/scipy/sparse/linalg/_isolve/tests/test_iterative.py::test_atol[gcrotmk] - assert 389 == 0
       > = 1 failed, 42012 passed, 2820 skipped, 136 xfailed, 10 xpassed in 248.22s (0:04:08) =
       For full logs, run 'nix log /nix/store/6adgh0hp6mw1dlgfs7p48whbs5v8hb6r-python3.10-scipy-1.11.2.drv'.
error: 1 dependencies of derivation '/nix/store/ygjhwj2mr5qbpamrnh1wf08n1r6qglhi-python3.10-fonttools-4.38.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/dxb8ynvh5y5iw1y3iwjp5pbkv70ykgqs-liberation-fonts-2.1.5.drv' failed to build
error: 1 dependencies of derivation '/nix/store/n56amzn404icsc8d5zphlz83l77098w4-hol4-k.14.drv' failed to build
+ nix build .#tamarin-prover
+ nix build .#R
+ nix build .#singular
+ nix build .#hal-hardware-analyzer
error: builder for '/nix/store/6adgh0hp6mw1dlgfs7p48whbs5v8hb6r-python3.10-scipy-1.11.2.drv' failed with exit code 1;
       last 10 log lines:
       >        -965.83653199, -147.15689989,  -29.64700054, -593.89349262,
       >        -114.06569874, -950.80985008])
       >         solver     = <function gcrotmk at 0x7ffff4130a60>
       >         tol        = 0.0
       >         tols       = array([0.e+00, 1.e-10, 1.e-08, 1.e-06, 1.e-04, 1.e-02, 1.e+00, 1.e+02,
       >           inf])
       >         x          = array([nan, nan, nan, nan, nan, nan, nan, nan, nan, nan])
       > =========================== short test summary info ============================
       > FAILED lib/python3.10/site-packages/scipy/sparse/linalg/_isolve/tests/test_iterative.py::test_atol[gcrotmk] - assert 389 == 0
       > = 1 failed, 42012 passed, 2820 skipped, 136 xfailed, 10 xpassed in 269.98s (0:04:29) =
       For full logs, run 'nix log /nix/store/6adgh0hp6mw1dlgfs7p48whbs5v8hb6r-python3.10-scipy-1.11.2.drv'.
error: 1 dependencies of derivation '/nix/store/ygjhwj2mr5qbpamrnh1wf08n1r6qglhi-python3.10-fonttools-4.38.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/dxb8ynvh5y5iw1y3iwjp5pbkv70ykgqs-liberation-fonts-2.1.5.drv' failed to build
error: 1 dependencies of derivation '/nix/store/7r04czgym2a79lrk1pr7ra4fl8bfmvm4-openjdk-8u362-ga.drv' failed to build
error: 1 dependencies of derivation '/nix/store/rw7b5m8qns2f2lrwj75vvs464gmvgmhb-fop-2.8.drv' failed to build
error: 1 dependencies of derivation '/nix/store/3idfrgi90gnq1amnb0pgrj3xix264i29-igraph-0.9.10.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ldicmwyik93sx21irdx7r2z5vp6ziv5w-hal-hardware-analyzer-4.2.0.drv' failed to build
+ nix build .#gplates
error: builder for '/nix/store/nk5h0ipg8s5y57zsfa25kch7yvhlz2ch-proj-9.2.1.drv' failed with exit code 2;
       last 10 log lines:
       >
       >
       > 98% tests passed, 1 tests failed out of 60
       >
       > Total Test time (real) =  12.87 sec
       >
       > The following tests FAILED:
       >    54 - proj_test_cpp_api (Failed)
       > Errors while running CTest
       > make: *** [Makefile:91: test] Error 8
       For full logs, run 'nix log /nix/store/nk5h0ipg8s5y57zsfa25kch7yvhlz2ch-proj-9.2.1.drv'.
error (ignored): error: cannot unlink '/tmp/nix-build-openmpi-4.1.5.drv-2/openmpi-4.1.5': Directory not empty
error: 1 dependencies of derivation '/nix/store/7dq9pryz23nd6r635dx907c6n8xvfxzx-gplates-2.3.0.drv' failed to build
+ nix build .#kmymoney
error: builder for '/nix/store/6adgh0hp6mw1dlgfs7p48whbs5v8hb6r-python3.10-scipy-1.11.2.drv' failed with exit code 1;
       last 10 log lines:
       >        -965.83653199, -147.15689989,  -29.64700054, -593.89349262,
       >        -114.06569874, -950.80985008])
       >         solver     = <function gcrotmk at 0x7ffff4130a60>
       >         tol        = 0.0
       >         tols       = array([0.e+00, 1.e-10, 1.e-08, 1.e-06, 1.e-04, 1.e-02, 1.e+00, 1.e+02,
       >           inf])
       >         x          = array([nan, nan, nan, nan, nan, nan, nan, nan, nan, nan])
       > =========================== short test summary info ============================
       > FAILED lib/python3.10/site-packages/scipy/sparse/linalg/_isolve/tests/test_iterative.py::test_atol[gcrotmk] - assert 389 == 0
       > = 1 failed, 42012 passed, 2820 skipped, 136 xfailed, 10 xpassed in 217.11s (0:03:37) =
       For full logs, run 'nix log /nix/store/6adgh0hp6mw1dlgfs7p48whbs5v8hb6r-python3.10-scipy-1.11.2.drv'.
error: 1 dependencies of derivation '/nix/store/ygjhwj2mr5qbpamrnh1wf08n1r6qglhi-python3.10-fonttools-4.38.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/6j3b5903yarark5p6g1abhwnqgjjmywf-python3.10-matplotlib-3.7.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ga84ngld63ivva2fj8kl2md3fqcz4pfj-python3.10-pytest-regressions-2.4.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/dj1psd92ycfyv93bw9f3fhy1wv7hibwd-python3.10-markdown-it-py-2.2.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/4cvbq1ncijyz2f86yyg5hwn1059hafi2-python3.10-rich-13.3.5.drv' failed to build
error: 1 dependencies of derivation '/nix/store/7yzs6p26ijvi5p7lfl6d7c7v8sbdx4aa-python3.10-woob-3.6.drv' failed to build
error: 1 dependencies of derivation '/nix/store/7ihkgfvgaks2fsvp89dy906q1j2bwa2i-kmymoney-5.1.3.drv' failed to build
+ nix build .#ardour
+ nix build .#flac
+ nix build .#git-big-picture
+ nix build .#zrythm
+ nix build .#smallwm
+ nix build .#kgraphviewer
+ nix build .#graphicsmagick
+ nix build .#digikam
+ nix build .#qvge
+ nix build .#genesys
+ nix build .#glom
+ nix build .#gramps
+ nix build .#aeon
```
@7c6f434c what do you think ? I would rather not add graphviz_8 preemtively, given that removing it involved adding it to aliases etc
