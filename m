From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] yaml-cpp: 0.7.0 -> 0.8.0
Date: Fri, 18 Aug 2023 21:26:03 +0000
Message-ID: <249947.c1684451194@nixpkgs.nixlore.dev>
In-Reply-To: <249947@nixpkgs.nixlore.dev>
References: <249947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249947#issuecomment-1684451194
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Breaks `opencolorio`, which in turn breaks `blender`, `olive-editor`, `krita` etc:
```
CMake Error at share/cmake/modules/Findyaml-cpp.cmake:37 (get_target_property):
  get_target_property() called with non-existent target "yaml-cpp".
Call Stack (most recent call first):
  share/cmake/modules/FindExtPackages.cmake:33 (find_package)
  CMakeLists.txt:261 (include)


CMake Error at /nix/store/p6nyqsw5qbg114gprcj4ci8j4nx9nhnb-cmake-3.26.4/share/cmake-3.26/Modules/FindPackageHandleStandardArgs.cmake:230 (message):
  Could NOT find yaml-cpp (missing: yaml-cpp_LIBRARY) (found suitable version
  "0.8.0", minimum required is "0.7.0")
Call Stack (most recent call first):
  /nix/store/p6nyqsw5qbg114gprcj4ci8j4nx9nhnb-cmake-3.26.4/share/cmake-3.26/Modules/FindPackageHandleStandardArgs.cmake:600 (_FPHSA_FAILURE_MESSAGE)
  share/cmake/modules/Findyaml-cpp.cmake:114 (find_package_handle_standard_args)
  share/cmake/modules/FindExtPackages.cmake:33 (find_package)
  CMakeLists.txt:261 (include)
```
---

Full report:

Result of `nixpkgs-review pr 249947` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- linuxKernel.packages.hardkernel_4_14.sysdig
- linuxPackages_hardkernel_latest.sysdig
- python311Packages.n3fit
- python311Packages.n3fit.dist

  17 packages failed to build:

- blender
- blender-hip
- embree
- embree2
- krita
- linuxPackages_4_14_hardened.sysdig (linuxKernel.packages.linux_4_14_hardened.sysdig) <https://github.com/NixOS/nixpkgs/files/12384344/linuxPackages_4_14_hardened.sysdig.log>
- linuxPackages_4_19_hardened.sysdig (linuxKernel.packages.linux_4_19_hardened.sysdig) <https://github.com/NixOS/nixpkgs/files/12384365/linuxPackages_4_19_hardened.sysdig.log>
- linuxPackages_5_4_hardened.sysdig (linuxKernel.packages.linux_5_4_hardened.sysdig) <https://github.com/NixOS/nixpkgs/files/12384366/linuxPackages_5_4_hardened.sysdig.log>
- olive-editor
- opencolorio <https://github.com/NixOS/nixpkgs/files/12384368/opencolorio.log>
- openimageio
- openimageio.bin
- openimageio.dev
- openimageio.doc
- osl
- qtcreator <https://github.com/NixOS/nixpkgs/files/12384369/qtcreator.log>
- redpanda-server <https://github.com/NixOS/nixpkgs/files/12384372/redpanda-server.log>

  73 packages built:

- ashuffle
- brise
- calamares
- calamares-nixos
- contour
- coreboot-configurator
- d-seams
- dcgm
- ebpf-verifier
- emacsPackages.rime
- facter
- fcitx5-rime
- huggle
- ibus-engines.rime
- interception-tools
- ip2unix
- jami
- librime
- linuxKernel.packages.linux_4_14.sysdig
- linuxKernel.packages.linux_4_19.sysdig
- linuxKernel.packages.linux_5_10.sysdig
- linuxPackages_5_10_hardened.sysdig (linuxKernel.packages.linux_5_10_hardened.sysdig)
- linuxKernel.packages.linux_5_15.sysdig
- linuxPackages_5_15_hardened.sysdig (linuxKernel.packages.linux_5_15_hardened.sysdig)
- linuxKernel.packages.linux_5_4.sysdig
- linuxPackages.sysdig (linuxKernel.packages.linux_6_1.sysdig)
- linuxPackages_hardened.sysdig (linuxPackages_6_1_hardened.sysdig)
- linuxPackages_latest.sysdig (linuxKernel.packages.linux_6_4.sysdig)
- linuxPackages_6_4_hardened.sysdig (linuxKernel.packages.linux_6_4_hardened.sysdig)
- linuxPackages_latest-libre.sysdig (linuxKernel.packages.linux_latest_libre.sysdig)
- linuxPackages-libre.sysdig (linuxKernel.packages.linux_libre.sysdig)
- linuxPackages_lqx.sysdig (linuxKernel.packages.linux_lqx.sysdig)
- linuxPackages_testing_bcachefs.sysdig (linuxKernel.packages.linux_testing_bcachefs.sysdig)
- linuxPackages_xanmod.sysdig (linuxKernel.packages.linux_xanmod.sysdig)
- linuxPackages_xanmod_latest.sysdig (linuxKernel.packages.linux_xanmod_latest.sysdig ,linuxPackages_xanmod_stable.sysdig)
- linuxPackages_zen.sysdig (linuxKernel.packages.linux_zen.sysdig)
- lomiri.deviceinfo
- lomiri.deviceinfo.bin
- lomiri.deviceinfo.dev
- luaformatter
- micromamba
- mir
- mir.dev
- mir.doc
- miriway
- mongodb (mongodb-6_0)
- mongodb-4_4
- mongodb-5_0
- nnpdf (python310Packages.nnpdf)
- openloco
- openxcom
- pdns
- prometheus-dcgm-exporter
- python310Packages.n3fit
- python310Packages.n3fit.dist
- validphys2 (python310Packages.validphys2)
- validphys2.dist (python310Packages.validphys2.dist)
- python311Packages.nnpdf
- python311Packages.validphys2
- python311Packages.validphys2.dist
- qdmr
- rime-data
- rstudio
- rstudio-server
- rstudioServerWrapper
- rstudioWrapper
- sysdig
- thinkfan
- timeloop
- torrenttools
- way-displays
- xfitter
- yaml-cpp
