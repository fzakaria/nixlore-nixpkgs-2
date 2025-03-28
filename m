From: "Naitrate" <Naitrate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsCross.mingw32.stdenv.cc provides slightly incomplete linking environment: `cannot find -lmcfgthread`
Date: Fri, 28 Mar 2025 02:59:22 +0000
Message-ID: <156343.c2760053369@nixpkgs.nixlore.dev>
In-Reply-To: <156343@nixpkgs.nixlore.dev>
References: <156343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156343#issuecomment-2760053369
X-GitHub-Login: Naitrate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I'm trying to get a MinGW project to compile on Nix, and while the release build seems to compile fine, it has problems statically linking the debug build. I've tried quite a few things here, but it's still giving me an issue with libstdc++, even if I've confirmed that no other version of it is in my development environment. What's weird is that this compiles just fine on a Distrobox container.

I'm unsure if this is related to this specific issue, but I figured I'd bring it up here in case anyone would happen to know what the issue is.
```
> [87/87] Linking CXX shared library /build/Project/Binaries/Windows/Project.asi.cpp.objobj
       > FAILED: /build/Project/Binaries/Windows/Project.asi /build/Project/Binaries/Windows/libProject.dll.a
       > : && /nix/store/b5bkhvxw5wm7mbqfvls6x1qc9jiqkfp5-x86_64-w64-mingw32-gcc-wrapper-14-20241116/bin/x86_64-w64-mingw32-g++ -O0 -DDEBUG -ggdb3  -static-libgcc -static-libstdc++ -static -municode -Wl,--file-alignment=4096 -shared -o /build/Project/Binaries/Windows/Project.asi -Wl,--out-implib,/build/Project/Binaries/Windows/libProject.dll.a -Wl,--major-image-version,0,--minor-image-version,0 CMakeFiles/Project.dir/Source/dllmain.cpp.obj CMakeFiles/Project.dir/Source/Localization/Localization.cpp.obj CMakeFiles/Project.dir/Source/Managers/ConfigManager.cpp.obj CMakeFiles/Project.dir/Source/Managers/FramerateManager.cpp.obj CMakeFiles/Project.dir/Source/Managers/HookManager.cpp.obj CMakeFiles/Project.dir/Source/Managers/PatchManager.cpp.obj CMakeFiles/Project.dir/Source/Managers/PluginManager.cpp.obj CMakeFiles/Project.dir/Source/Managers/RenderManager.cpp.obj CMakeFiles/Project.dir/Source/Managers/UIManager.cpp.obj CMakeFiles/Project.dir/Source/Settings/PlayerSettings.cpp.obj CMakeFiles/Project.dir/Source/Plugins/Plugin_DERQ.cpp.obj CMakeFiles/Project.dir/Source/Utilities/UITextureLoader.cpp.obj CMakeFiles/Project.dir/Source/Utilities/MemoryHelper.cpp.obj CMakeFiles/Project.dir/Source/Managers/LogManager.cpp.obj CMakeFiles/Project.dir/Source/Utilities/DisplayHelper.cpp.obj CMakeFiles/Project.dir/Source/Utilities/JsonHelper.cpp.obj CMakeFiles/Project.dir/Source/Utilities/FOVHelper.cpp.obj CMakeFiles/Project.dir/Source/Utilities/ColorHelper.cpp.obj CMakeFiles/Project.dir/Resources/Resources.rc.res  -ld3dcompiler  /build/Project/Binaries/Windows/libimgui.a  /build/Project/Binaries/Windows/libkiero.a  /build/Project/Binaries/Windows/libsafetyhook.a  /build/Project/Binaries/Windows/libspdlogd.a  /build/Project/Binaries/Windows/libstb.a  /build/Project/Binaries/Windows/libimguibackends.a  -ld3dcompiler  -ldwmapi  /build/Project/Binaries/Windows/minhook.x64d.a  /build/Project/Binaries/Windows/libZydis.a  /build/Project/Binaries/Windows/libZycore.a  -lkernel32 -luser32 -lgdi32 -lwinspool -lshell32 -lole32 -loleaut32 -luuid -lcomdlg32 -ladvapi32 && :
       > /nix/store/z2h4v7d7mrslcnxmpq195czvjiwd9vgv-x86_64-w64-mingw32-binutils-2.43.1/bin/x86_64-w64-mingw32-ld: /nix/store/1nyv07jn5hj04f5j10gwzyafh07fr2p6-x86_64-w64-mingw32-gcc-14-20241116/lib/gcc/x86_64-w64-mingw32/14.2.1/../../../../x86_64-w64-mingw32/lib/../lib/libstdc++.a(tinfo.o):(.text$_ZNKSt9type_infoeqERKS_+0x0): multiple definition of `std::type_info::operator==(std::type_info const&) const'; CMakeFiles/Project.dir/Source/Managers/ConfigManager.cpp.obj:/nix/store/1nyv07jn5hj04f5j10gwzyafh07fr2p6-x86_64-w64-mingw32-gcc-14-20241116/include/c++/14-20241116/typeinfo:193: first defined here
       > collect2: error: ld returned 1 exit status
       > ninja: build stopped: subcommand failed.
       For full logs, run 'nix log /nix/store/bgr6f90kyshvv63xnkdwhih6sya0vd9h-build-Debug-x86_64-w64-mingw32.drv'.
```
Here's my current default.nix if that helps out any, I've tried the mcfgthreads override without much luck:
```
{ pkgs ? import <nixpkgs> {} , buildType ? "Debug" }:

let
  # Import the cross compilation environment for mingw-w64 targeting 64-bit Windows
  pkgsCross = import <nixpkgs> {
    crossSystem = { config = "x86_64-w64-mingw32"; };
  };

  stdenvCross = pkgsCross.stdenv;  # Reference stdenv from pkgsCross
in
stdenvCross.mkDerivation rec {
  name = "build-${buildType}";

  src = ./.;  # Use the current directory as the source

  buildInputs = [
    pkgs.pkgsCross.mingwW64.buildPackages.gcc
    (pkgs.pkgsCross.mingwW64.windows.mcfgthreads.overrideAttrs {
      dontDisableStatic = true;
    })
    pkgs.boost
    pkgs.nasm
  ];

  nativeBuildInputs = with pkgs; [
    cmake
    ninja
    git
    meson
  ];

  configurePhase = "
    rm -rf Intermediate
    export ASM_NASM=${pkgs.nasm}/bin/nasm
    cmake -B Intermediate/${buildType} -G Ninja -DCMAKE_BUILD_TYPE=${buildType}
  ";

  buildPhase = ''
    cd Intermediate/${buildType} && ninja
  '';

  installPhase = ''
    mkdir -p $out
    cp -r /build/Project/Binaries/Windows $out/
  '';

  meta = with pkgsCross.lib; {  # Use pkgsCross.lib here
    description = "Description";
    license = licenses.mit;
    maintainers = [ "KingKrouch" ];
    platforms = platforms.windows;
  };
}
```
