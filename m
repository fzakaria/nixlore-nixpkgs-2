From: "Murazaki" <Murazaki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: UE5 (Unreal Engine 5 Game Engine)
Date: Thu, 31 Oct 2024 15:22:28 +0000
Message-ID: <124963.c2450157604@nixpkgs.nixlore.dev>
In-Reply-To: <124963@nixpkgs.nixlore.dev>
References: <124963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124963#issuecomment-2450157604
X-GitHub-Login: Murazaki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Edit: Updated the shell.nix

Finally found a proper way to use it.

I have vscode (non-FHS) installed, with direnv.

I installed the zipped binaries of ue5.5 preview linux version from Unreal Engine website : https://www.unrealengine.com/en-US/linux

I run vscode on my project, with this shell.nix (change the shell to your preference) :
``` nix
{ pkgs ? import <nixpkgs> {} }: let
  stdenv = pkgs.llvmPackages_18.stdenv;
  dotnetPkg = (with pkgs.dotnetCorePackages; combinePackages [
      sdk_9_0
    ]);
  deps = (with pkgs; [
    zlib
    zlib.dev
    openssl
    dotnetPkg
  ]);
in
(pkgs.buildFHSEnv {
  name = "UnrealEditor";

  targetPkgs = pkgs: (with pkgs;
  [ udev
    alsa-lib
    mono
    dotnet-sdk
    stdenv
    clang_18
    icu
    openssl
    zlib
    SDL2
    SDL2.dev
    SDL2 SDL2_image SDL2_ttf SDL2_mixer
    vulkan-loader
    vulkan-tools
    vulkan-validation-layers
    glib
    libxkbcommon
    nss
    nspr
    atk
    mesa
    dbus
    pango
    cairo
    libpulseaudio
    libGL
    expat
    libdrm
    wayland
  ]) ++ (with pkgs.xorg;
  [ 
    libICE
    libSM
    libX11
    libxcb
    libXcomposite
    libXcursor
    libXdamage
    libXext
    libXfixes
    libXi
    libXrandr
    libXrender
    libXScrnSaver
    libxshmfence
    libXtst
  ]);

  # runScript = "zsh";

  NIX_LD_LIBRARY_PATH = pkgs.lib.makeLibraryPath ([
    stdenv
  ] ++ deps);
  NIX_LD = "${stdenv.cc.libc_bin}/bin/ld.so";
  nativeBuildInputs = [ 
  ] ++ deps;

  shellHook = ''
    DOTNET_ROOT="${dotnetPkg}";
    DOTNET_SYSTEM_GLOBALIZATION_INVARIANT=1;
  '';
}).env

```
and an .envrc for direnv (FHS did not work with a flake for me so I run the shell directly) :
```
use nix
```
you can now generate your vscode project :
``` bash
dotnet <PathToEngine>/Engine/Binaries/DotNET/UnrealBuildTool/UnrealBuildTool.dll -ProjectFiles "<PathToProject>/<YourProject>.uproject" -VSCode
```
build your project (for me it seems Makefile tools generated a Makefile from the workspace) :
``` bash
make <YourProject>Editor

# this should run a similar command, if you don't have it
"<PathToEngine>/Engine/Build/BatchFiles/RunUBT.sh" <YourProject>Editor Linux Development  -Project="<PathToProject>/<YourProject>.uproject"
```
Run Unreal Editor :
``` bash
<PathToEngine>/Engine/Binaries/Linux/UnrealEditor -Project="<PathToProject>/<YourProject>.uproject"
```
You can also make sure that any scripts uses #!/usr/bin/env shebang in Unreal, I personally just batch modified them.

You will have some bugs around Vulkan, for me this solves most of the situation but I still have memory allocation issues :
Add this to your DefaultEngine.ini :
```ini
[/Script/LinuxTargetPlatform.LinuxTargetSettings]
-TargetedRHIs=SF_VULKAN_SM5
+TargetedRHIs=SF_VULKAN_SM5
+TargetedRHIs=SF_VULKAN_SM6

[SystemSettings]
r.Vulkan.EnableDefrag=0
r.Vulkan.WaitForIdleOnSubmit=1
```
