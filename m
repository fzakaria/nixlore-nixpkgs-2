From: "matthewpi" <matthewpi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cc-wrapper: deunify clang/gcc handling of `-B` flag
Date: Thu, 13 Apr 2023 21:01:22 +0000
Message-ID: <225846.c1507604801@nixpkgs.nixlore.dev>
In-Reply-To: <225846@nixpkgs.nixlore.dev>
References: <225846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225846#issuecomment-1507604801
X-GitHub-Login: matthewpi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverting https://github.com/NixOS/nixpkgs/commit/d0bb9ed674a258ef8bd6a787d8d1ad0f2164cfdd caused `rocm-thunk` to fail with the same error again.  I'm building my NixOS config using this PR at commit `e2340a5b8595d40b93e4463d24992f34974bdc91` and so far I have the following build errors.

![image](https://user-images.githubusercontent.com/26559841/231881591-c5251ebc-fe83-4fdc-abdc-99b2935de6a1.png)

Apologies for the image, I cannot copy text from the output without cancelling the remaining rebuilds.

---

Edit: after building the branch over the past two days, I am left with the following failures.
```
nixos-config on master [!] 
❯ nix build .\#nixosConfigurations.matthew-desktop.config.system.build.toplevel --keep-going --keep-failed                          
warning: Git tree '/home/matthew/code/matthewpi/nixos-config' is dirty
warning: Git tree '/home/matthew/code/matthewpi/nixos-config' is dirty
note: keeping build directory '/tmp/nix-build-rocm-thunk-5.4.4.drv-2'
error: builder for '/nix/store/qz4qp88qhfhd0ksvn6sf17r8cq216cf6-rocm-thunk-5.4.4.drv' failed with exit code 1;
       last 10 log lines:
       > -- Checking for module 'libdrm'
       > --   Found libdrm, version 2.4.115
       > -- Checking for module 'libdrm_amdgpu'
       > --   Found libdrm_amdgpu, version 2.4.115
       > CMake Error at CMakeLists.txt:191 (find_library):
       >   Could not find LIBGCC using the following names: libgcc_s.so.1
       >
       > 
       > -- Configuring incomplete, errors occurred!
       > See also "/build/source/build/CMakeFiles/CMakeOutput.log".
       For full logs, run 'nix log /nix/store/qz4qp88qhfhd0ksvn6sf17r8cq216cf6-rocm-thunk-5.4.4.drv'.
error: 1 dependencies of derivation '/nix/store/42hjrci9c9ymrr9wmrlivclh22vspxfd-rocm-runtime-5.4.3.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ighbsjqns1bsyp4gs21yi8jpd40lvppd-rocm-opencl-runtime-5.4.4.drv' failed to build
error: 1 dependencies of derivation '/nix/store/2hmylj8a7kvir51x5i6w4qd1mnn8hcns-rocm-opencl-icd-5.4.4.drv' failed to build
error: 2 dependencies of derivation '/nix/store/wbnlhlbrwjdi58j9m618d7if1k6zxg86-opengl-drivers.drv' failed to build
error: 1 dependencies of derivation '/nix/store/p1xld12pfnalqbiqyz118wzvkard13wn-nixos-tmpfiles.d.drv' failed to build
error: 1 dependencies of derivation '/nix/store/yigjd1akncjzlq0yc53jz5143vmrzfia-tmpfiles.d.drv' failed to build
note: keeping build directory '/tmp/nix-build-mangohud-0.6.8.drv-2'
error: builder for '/nix/store/9r4vwggxggpnq1vb11vli3h9yil4qdyn-mangohud-0.6.8.drv' failed with exit code 1;
       last 10 log lines:
       >       |                                                                                 ^~~~
       >       |                                                                                 ;
       > [46/66] Compiling C++ object src/libMangoHud.so.p/overlay.cpp.o
       > [47/66] Compiling C++ object src/libMangoHud.so.p/battery.cpp.o
       > [48/66] Compiling C++ object src/libMangoHud.so.p/gamepad.cpp.o
       > [49/66] Compiling C++ object subprojects/imgui-1.81/libimgui.a.p/imgui_widgets.cpp.o
       > [50/66] Compiling C++ object subprojects/spdlog-1.8.5/src/libspdlog.a.p/fmt.cpp.o
       > [51/66] Compiling C++ object subprojects/imgui-1.81/libimgui.a.p/imgui.cpp.o
       > [52/66] Compiling C++ object subprojects/spdlog-1.8.5/src/libspdlog.a.p/spdlog.cpp.o
       > ninja: build stopped: subcommand failed.
       For full logs, run 'nix log /nix/store/9r4vwggxggpnq1vb11vli3h9yil4qdyn-mangohud-0.6.8.drv'.
error: 1 dependencies of derivation '/nix/store/mgjrmr46svs28svhmawrhnyf6g200jg1-opengl32-nix-workaround.patch.drv' failed to build
error: 2 dependencies of derivation '/nix/store/yy0g9q16zaggbjn34jw75r9p2h181lgx-mangohud-0.6.8.drv' failed to build
error: 1 dependencies of derivation '/nix/store/62jy9jmnknk65dl650zns8r4bkqls5rr-bottles-unwrapped-51.5.drv' failed to build
error: 1 dependencies of derivation '/nix/store/h33ikl48hr4qrl4zm744xd1rlk8z1xd5-bottles-cli-usr-target.drv' failed to build
error: 1 dependencies of derivation '/nix/store/xz091yxhbk9qb1m5yimwp4amjjfgjwnz-bottles-usr-target.drv' failed to build
error: 1 dependencies of derivation '/nix/store/gd6sviywva5bmhdlg4xjbmnzzfiqqd2z-bottles-cli-fhs.drv' failed to build
error: 1 dependencies of derivation '/nix/store/fb6knqlb7rdka27jvf1sy5cv6hn4djpl-bottles-fhs.drv' failed to build
error: 1 dependencies of derivation '/nix/store/lg070b9zm88d787ia86va5rh65dlnxgm-bottles-bwrap.drv' failed to build
error: 1 dependencies of derivation '/nix/store/43a0x5db9r8lyjky2s7m55qzhnv90d67-bottles-cli-bwrap.drv' failed to build
error: 1 dependencies of derivation '/nix/store/blzklmjj0hq31l32p2fdfws20d4bsv16-bottles-cli.drv' failed to build
error: 1 dependencies of derivation '/nix/store/yfnkp593whw8387fvcsmcix0vhwkjmyg-bottles.drv' failed to build
error: 3 dependencies of derivation '/nix/store/zg7l64xgl9rlgm5j88wdkx7815k7dx79-bottles.drv' failed to build
error: 2 dependencies of derivation '/nix/store/xpngmbqmswaiyd8mciiihbm831k0clmm-home-manager-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/8bsvhx5z5164svdzrn2lnbmih671446j-hm_fontconfigconf.d10hmfonts.conf.drv' failed to build
error: 1 dependencies of derivation '/nix/store/y78bqjmiy58bb6z87p0dvml7rkiawk79-user-environment.drv' failed to build
error: 1 dependencies of derivation '/nix/store/25727hq7ilqdg5y8n6qhs32c89l4zi52-home-manager-files.drv' failed to build
error: 2 dependencies of derivation '/nix/store/klkwzq2f71vyfllxbzz2zjdcycgqamlr-home-manager-generation.drv' failed to build
error: 1 dependencies of derivation '/nix/store/xndx1c9f9fl8hdc9hx224dw8279qyrql-unit-home-manager-matthew.service.drv' failed to build
error: 1 dependencies of derivation '/nix/store/svggi2biq3z9zm94kzszywirq7xix3p3-system-units.drv' failed to build
error: 3 dependencies of derivation '/nix/store/0p9l78g3qdwzicj5z2j3llghliv637fw-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/yl7xrs7w111nnplvfbrycwvcn7y1ypp7-nixos-system-matthew-desktop-23.05.20230412.e2340a5.drv' failed to build
```
Full build logs for failing derivations https://gist.github.com/matthewpi/647099ecaa6083abe64e11eef2506417
