From: "Murazaki" <Murazaki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: UE5 (Unreal Engine 5 Game Engine)
Date: Thu, 04 Dec 2025 12:22:36 +0000
Message-ID: <124963.c3611979823@nixpkgs.nixlore.dev>
In-Reply-To: <124963@nixpkgs.nixlore.dev>
References: <124963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124963#issuecomment-3611979823
X-GitHub-Login: Murazaki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried running 5.7 with this but I get some graphical bugs and input issues. It might not be on our side but mostly Epic Games issues ?

Tell me if you tried on another distro.

There's also a bug with direnv and FHSEnv, it kinda loops on itself, so I try to force it to only start once.

.envrc
```nix
if [ "$FHS_CURRENT" != "$1" ]; then
  nix develop --impure
fi
```
shell.nix
```nix
{pkgs ? import <nixpkgs> {}}: let
  stdenv = pkgs.llvmPackages_20.stdenv;
  lib = pkgs.lib;
  dotnetPkg = with pkgs.dotnetCorePackages;
    combinePackages [
      sdk_8_0
    ];
  deps = with pkgs; [
    zlib
    zlib.dev
    openssl
    dotnetPkg
  ];
  # userEnv = lib.attrsets.mergeAttrsList ([] ++ (lib.optional (builtins.pathExists ./env.nix) (import ./env.nix)));
  currentShell = builtins.getEnv "SHELL";
  currentFHS = builtins.getEnv "FHS_CURRENT";
in
  (pkgs.buildFHSEnv {
    name = "UnrealEditor";

    targetPkgs = pkgs:
      (with pkgs; [
        udev
        alsa-lib
        mono
        dotnet-sdk
        stdenv
        clang_20
        icu
        openssl
        zlib
        sdl3
        sdl3.dev
        sdl3-image
        sdl3-ttf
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
        libgbm
        expat
        libdrm
        wayland
      ])
      ++ (with pkgs.xorg; [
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

    runScript = currentShell;

    NIX_LD_LIBRARY_PATH = lib.makeLibraryPath ([
        stdenv
      ]
      ++ deps);
    NIX_LD = "${stdenv.cc.libc_bin}/bin/ld.so";
    nativeBuildInputs = deps;

    profile = ''
      export FHS_CURRENT="${currentFHS}"
      export DOTNET_ROOT="${dotnetPkg}"
      export DOTNET_SYSTEM_GLOBALIZATION_INVARIANT=1
    ''; # + lib.strings.concatStrings (lib.attrsets.mapAttrsToList (name: value: ''export ${name}="${value}"'') userEnv);

  }).env

```
