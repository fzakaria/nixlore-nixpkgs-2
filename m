From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages.cudatoolkit: switch to autoPatchelf
Date: Mon, 27 Jun 2022 23:46:29 +0000
Message-ID: <178440.c1168043178@nixpkgs.nixlore.dev>
In-Reply-To: <178440@nixpkgs.nixlore.dev>
References: <178440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178440#issuecomment-1168043178
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here are the errors:
```
error: builder for '/nix/store/iw6f89qja74akzqv9gl22vi26qpdrqlz-ethminer-0.19.0.drv' failed with exit code 2;
       last 10 log lines:
       > /nix/store/bv8qjsgd8ngjbazj3h5swfwb0sydy14n-cli11-2.2.0/include/CLI/App.hpp:594:35: note:   no known conversion for argument 2 from 'unsigned int' to 'CLI::callback_t' {aka 'std::function<bool(const std::vector<std::__cxx11::basic_string<char> >&)>'}
       >   594 |                        callback_t option_callback,
       >       |                        ~~~~~~~~~~~^~~~~~~~~~~~~~~
       > /nix/store/bv8qjsgd8ngjbazj3h5swfwb0sydy14n-cli11-2.2.0/include/CLI/App.hpp:701:13: note: candidate: 'CLI::Option* CLI::App::add_option(std::string)'
       >   701 |     Option *add_option(std::string option_name) {
       >       |             ^~~~~~~~~~
       > /nix/store/bv8qjsgd8ngjbazj3h5swfwb0sydy14n-cli11-2.2.0/include/CLI/App.hpp:701:13: note:   candidate expects 1 argument, 4 provided
       > make[2]: *** [ethminer/CMakeFiles/ethminer.dir/build.make:76: ethminer/CMakeFiles/ethminer.dir/main.cpp.o] Error 1
       > make[1]: *** [CMakeFiles/Makefile2:516: ethminer/CMakeFiles/ethminer.dir/all] Error 2
       > make: *** [Makefile:156: all] Error 2
       For full logs, run 'nix log /nix/store/iw6f89qja74akzqv9gl22vi26qpdrqlz-ethminer-0.19.0.drv'.
error: builder for '/nix/store/qli4pxxmhqbqic19qa0hwr3i3ixvc58a-cudatoolkit-10.1.243.drv' failed with exit code 1;
       last 10 log lines:
       > auto-patchelf: 7 dependencies could not be satisfied
       > warn: auto-patchelf ignoring missing libcuda.so.1 wanted by /nix/store/242ijwn14sjvpsl3694jk5j8fbc8hbpv-cudatoolkit-10.1.243/targets/x86_64-linux/lib/libcuinj64.so.10.1.243
       > error: auto-patchelf could not satisfy dependency libGLU.so.1 wanted by /nix/store/242ijwn14sjvpsl3694jk5j8fbc8hbpv-cudatoolkit-10.1.243/extras/demo_suite/oceanFFT
       > error: auto-patchelf could not satisfy dependency libglut.so.3 wanted by /nix/store/242ijwn14sjvpsl3694jk5j8fbc8hbpv-cudatoolkit-10.1.243/extras/demo_suite/oceanFFT
       > error: auto-patchelf could not satisfy dependency libGLU.so.1 wanted by /nix/store/242ijwn14sjvpsl3694jk5j8fbc8hbpv-cudatoolkit-10.1.243/extras/demo_suite/randomFog
       > error: auto-patchelf could not satisfy dependency libglut.so.3 wanted by /nix/store/242ijwn14sjvpsl3694jk5j8fbc8hbpv-cudatoolkit-10.1.243/extras/demo_suite/randomFog
       > error: auto-patchelf could not satisfy dependency libGLU.so.1 wanted by /nix/store/242ijwn14sjvpsl3694jk5j8fbc8hbpv-cudatoolkit-10.1.243/extras/demo_suite/nbody
       > error: auto-patchelf could not satisfy dependency libglut.so.3 wanted by /nix/store/242ijwn14sjvpsl3694jk5j8fbc8hbpv-cudatoolkit-10.1.243/extras/demo_suite/nbody
       > auto-patchelf failed to find all the required dependencies.
       > Add the missing dependencies to --libs or use `--ignore-missing="foo.so.1 bar.so etc.so"`.
       For full logs, run 'nix log /nix/store/qli4pxxmhqbqic19qa0hwr3i3ixvc58a-cudatoolkit-10.1.243.drv'.
error: 1 dependencies of derivation '/nix/store/d0dsn8qz3ym77lfg43ksi13wp9qxyb9c-cudatoolkit-10-cudnn-7.6.5.drv' failed to build
error: 2 dependencies of derivation '/nix/store/d4j3zxg2rgvp290bxs3swcfdqkda6k2s-caffe-1.0.drv' failed to build
error: 2 dependencies of derivation '/nix/store/db9d8zi0jvnm0kh90ml6m9b06qg5zsyb-caffe-1.0.drv' failed to build
error: builder for '/nix/store/61qxgja8gs96d78kw1bzlrr6fk3ygdpp-cudatoolkit-10.2.89.drv' failed with exit code 1;
       last 10 log lines:
       > error: auto-patchelf could not satisfy dependency libQt5WebEngineCore.so.5 wanted by /nix/store/n9xpr40wamx3iswvixvglixc8sl5d5pv-cudatoolkit-10.2.89/nsight-compute-2019.5.0/host/linux-desktop-glibc_2_11_3-x64/libexec/QtWebEngineProcess
       > warn: auto-patchelf ignoring missing libcuda.so.1 wanted by /nix/store/n9xpr40wamx3iswvixvglixc8sl5d5pv-cudatoolkit-10.2.89/targets/x86_64-linux/lib/libcuinj64.so.10.2.89
       > error: auto-patchelf could not satisfy dependency libGLU.so.1 wanted by /nix/store/n9xpr40wamx3iswvixvglixc8sl5d5pv-cudatoolkit-10.2.89/extras/demo_suite/oceanFFT
       > error: auto-patchelf could not satisfy dependency libglut.so.3 wanted by /nix/store/n9xpr40wamx3iswvixvglixc8sl5d5pv-cudatoolkit-10.2.89/extras/demo_suite/oceanFFT
       > error: auto-patchelf could not satisfy dependency libGLU.so.1 wanted by /nix/store/n9xpr40wamx3iswvixvglixc8sl5d5pv-cudatoolkit-10.2.89/extras/demo_suite/randomFog
       > error: auto-patchelf could not satisfy dependency libglut.so.3 wanted by /nix/store/n9xpr40wamx3iswvixvglixc8sl5d5pv-cudatoolkit-10.2.89/extras/demo_suite/randomFog
       > error: auto-patchelf could not satisfy dependency libGLU.so.1 wanted by /nix/store/n9xpr40wamx3iswvixvglixc8sl5d5pv-cudatoolkit-10.2.89/extras/demo_suite/nbody
       > error: auto-patchelf could not satisfy dependency libglut.so.3 wanted by /nix/store/n9xpr40wamx3iswvixvglixc8sl5d5pv-cudatoolkit-10.2.89/extras/demo_suite/nbody
       > auto-patchelf failed to find all the required dependencies.
       > Add the missing dependencies to --libs or use `--ignore-missing="foo.so.1 bar.so etc.so"`.
       For full logs, run 'nix log /nix/store/61qxgja8gs96d78kw1bzlrr6fk3ygdpp-cudatoolkit-10.2.89.drv'.
error: 1 dependencies of derivation '/nix/store/v7ymn5dd6m2z9lg96dn6vqr9r4hc162i-gpu-screen-recorder-1.0.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/c3gac5rhf14272mqnwy7xszglq8gg3ag-gpu-screen-recorder-gtk-0.1.0.drv' failed to build
error: 5 dependencies of derivation '/nix/store/jby3dh2knf5wrinpjb8zr3m3xwr24pmq-review-shell.drv' failed to build
```
Looks like cudatoolkit 10.1 and 10.2 are broken. Not sure if we're still trying to keep those working? I assume a number of packages still rely on them though.
