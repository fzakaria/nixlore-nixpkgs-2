From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: VirtualBox does not compiles with enableExtensionPack
Date: Mon, 17 May 2021 12:54:16 +0000
Message-ID: <123362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123362
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
On latest unstable (83d907fd760) I can't install Virtualbox with `enableExtensionPack` (to get access to usb...).

**To Reproduce**
Steps to reproduce the behavior:
1. Add in your `configuration.nix`:
```
virtualisation.virtualbox.host.enable = true;
virtualisation.virtualbox.host.enableExtensionPack = true;
```
2. Build your system, for instance with `sudo nixos-rebuild switch`. Observe the errors:
```
[...]
In file included from Forms/VolumeCreationProgressWizardPage.cpp:14:
/build/src/Main/GraphicUserInterface.h:135:3: warning: 'template<class> class std::auto_ptr' is deprecated [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations8;;]
  135 |   auto_ptr <wxSingleInstanceChecker> SingleInstanceChecker;
      |   ^~~~~~~~
In file included from /nix/store/q8rv03yvqsfipnxwyj0sb6lqs50y5b3q-gcc-10.2.0/include/c++/10.2.0/memory:83,
                 from /build/src/Platform/PlatformBase.h:19,
                 from /build/src/Platform/Platform.h:16,
                 from /build/src/Main/Main.h:17,
                 from /build/src/Main/GraphicUserInterface.h:18,
                 from Forms/VolumeCreationProgressWizardPage.cpp:14:
/nix/store/q8rv03yvqsfipnxwyj0sb6lqs50y5b3q-gcc-10.2.0/include/c++/10.2.0/bits/unique_ptr.h:57:28: note: declared here
   57 |   template<typename> class auto_ptr;
      |                            ^~~~~~~~
In file included from Forms/VolumeCreationProgressWizardPage.cpp:15:
Forms/VolumeCreationProgressWizardPage.h:51:3: warning: 'template<class> class std::auto_ptr' is deprecated [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations8;;]
   51 |   auto_ptr <wxTimer> RandomPoolTimer;
      |   ^~~~~~~~
In file included from /nix/store/q8rv03yvqsfipnxwyj0sb6lqs50y5b3q-gcc-10.2.0/include/c++/10.2.0/memory:83,
                 from /build/src/Platform/PlatformBase.h:19,
                 from /build/src/Platform/Platform.h:16,
                 from /build/src/Main/Main.h:17,
                 from /build/src/Main/GraphicUserInterface.h:18,
                 from Forms/VolumeCreationProgressWizardPage.cpp:14:
/nix/store/q8rv03yvqsfipnxwyj0sb6lqs50y5b3q-gcc-10.2.0/include/c++/10.2.0/bits/unique_ptr.h:57:28: note: declared here
   57 |   template<typename> class auto_ptr;
      |                            ^~~~~~~~
kBuild: Compiling DisasmR3Static - /build/VirtualBox-6.1.18/src/VBox/Disassembler/Disasm.cpp
kBuild: Compiling DisasmR3 - /build/VirtualBox-6.1.18/src/VBox/Disassembler/DisasmTables.cpp
kBuild: Compiling DisasmR3Static - /build/VirtualBox-6.1.18/src/VBox/Disassembler/DisasmTablesX64.cpp
kBuild: Compiling DisasmR3Static - /build/VirtualBox-6.1.18/src/VBox/Disassembler/DisasmTables.cpp
kBuild: Compiling DisasmR3 - /build/VirtualBox-6.1.18/src/VBox/Disassembler/DisasmReg.cpp
kBuild: Compiling DisasmR3Static - /build/VirtualBox-6.1.18/src/VBox/Disassembler/DisasmFormatBytes.cpp
kBuild: Compiling DisasmR3Static - /build/VirtualBox-6.1.18/src/VBox/Disassembler/DisasmReg.cpp
Compiling VolumeCreationWizard.cpp
kBuild: Compiling DisasmR3Static - /build/VirtualBox-6.1.18/src/VBox/Disassembler/DisasmCore.cpp
make[2]: *** [libdiscover/backends/FlatpakBackend/CMakeFiles/flatpak-backend.dir/build.make:160: libdiscover/backends/FlatpakBackend/CMakeFiles/flatpak-backend.dir/FlatpakTransactionThread.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:1042: libdiscover/backends/FlatpakBackend/CMakeFiles/flatpak-backend.dir/all] Error 2
make: *** [Makefile:149: all] Error 2
kBuild: Compiling DisasmR3 - /build/VirtualBox-6.1.18/src/VBox/Disassembler/DisasmCore.cpp
error: builder for '/nix/store/drsmzyfnpqxy8b9fi4x3lrg3a1wb30sq-discover-5.21.3.drv' failed with exit code 2
error: 1 dependencies of derivation '/nix/store/3wm5q343yh88gik2prmcp5c4lqhzgq8b-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/qf6anhaxh8nyf5jvvkmy4y5plc73bbih-nixos-system-bestos-21.05pre-git.drv' failed to build
```
**Notify maintainers**
@sander @cdepillabout

---
GitHub: https://github.com/NixOS/nixpkgs/issues/123362
