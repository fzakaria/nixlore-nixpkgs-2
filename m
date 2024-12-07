From: "ardijanr" <ardijanr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: msbuild fails in custom derivation with fontconfig and CSC errors
Date: Sat, 07 Dec 2024 13:03:09 +0000
Message-ID: <211666.c2525106793@nixpkgs.nixlore.dev>
In-Reply-To: <211666@nixpkgs.nixlore.dev>
References: <211666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211666#issuecomment-2525106793
X-GitHub-Login: ardijanr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

made @souxd's fix into a flake.

Which works, as for the patch, I would just apply that with a git patch.

```
{
  description = "Ultimate Doom Builder";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = { self, nixpkgs, flake-utils }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = import nixpkgs { inherit system; };
        systemPackages = with pkgs; [
          stdenv
          lib
          callPackage
          fetchFromGitHub
          makeWrapper
          msbuild
          mono
          libGL
          libpng
          xorg.libX11
          gtk2-x11
        ];
        zdbsp = pkgs.stdenv.mkDerivation rec {
          pname = "zdbsp";
          version = "v1.19";

          src = pkgs.fetchFromGitHub {
            owner = "rheit";
            repo = pname;
            rev = version;
            hash = "sha256-G5ohIn4XAF92G8BbstUEMMZ3SSDNpww9B47ZlRUr/bs=";
          };

            nativeBuildInputs = [ pkgs.cmake ];

            buildInputs = [ pkgs.zlib ];

            installPhase = ''
            runHook preinstall
            install -D zdbsp $out/bin/zdbsp
            runHook postInstall
            '';
        };

        zt-bcc = pkgs.stdenv.mkDerivation rec {
          pname = "zt-bcc";
          version = "0.9.0";

          src = pkgs.fetchFromGitHub {
            owner = "zeta-group";
            repo = pname;
            rev = version;
            hash = "sha256-dY4Q9gJ+I7ySEMFllRmJ7G/EzNwQpf7J95lL5mx3zxA=";
          };

          prePatch = ''
            substituteInPlace Makefile \
              --replace -Werror -Wno-error
          '';

          installPhase = ''
            runHook preInstall
            install -D zt-bcc $out/bin/zt-bcc
            runHook postInstall
          '';
        };


        udb_proj = pkgs.stdenv.mkDerivation {
          version = "2023-12-15T23";
          pname = "udb_proj";

          src = pkgs.fetchFromGitHub {
            owner = "jewalky";
            repo = "UltimateDoomBuilder";
            rev = "39be7a722c7beca1a2bb8f52222a14db43f6cf97";
            hash = "sha256-o1YVPQiIAyItCOqHo3LXxrsH37L0mDxOkpD48tLc+BM=";
          };

          nativeBuildInputs = [
            pkgs.makeWrapper
          ];

          buildInputs = [
            pkgs.libGL
            pkgs.libpng
            pkgs.xorg.libX11
            pkgs.gtk2-x11
            pkgs.msbuild
            pkgs.mono
          ];

          buildPhase = ''
            runHook preBuild

            # Won't compile without windows codepage identifier for UTF-8

            msbuild /nologo /verbosity:minimal -p:Configuration=Release /p:codepage=65001 ./BuilderMono.sln
            cp builder.sh Build/builder
            chmod +x Build/builder
            g++ -std=c++14 -O2 --shared -g3 -o Build/libBuilderNative.so -fPIC -I Source/Native Source/Native/*.cpp Source/Native/OpenGL/*.cpp Source/Native/OpenGL/gl_load/*.c -lX11 -ldl
            runHook postBuild
          '';

          installPhase = ''
            mkdir -p $out/bin
            mkdir -p $out/opt

            cp -r Build $out/opt/UltimateDoomBuilder

            substituteInPlace $out/opt/UltimateDoomBuilder/builder --replace-warn mono ${pkgs.mono}/bin/mono
            substituteInPlace $out/opt/UltimateDoomBuilder/builder --replace-warn Builder.exe $out/opt/UltimateDoomBuilder/Builder.exe
            substituteInPlace $out/opt/UltimateDoomBuilder/Compilers/Nodebuilders/zdbsp.cfg --replace-warn zdbsp.exe ${zdbsp}/bin/zdbsp
            substituteInPlace $out/opt/UltimateDoomBuilder/Compilers/BCC/bcc.cfg --replace-warn bcc.exe ${zt-bcc}/bin/zt-bcc

            wrapProgram $out/opt/UltimateDoomBuilder/builder \
              --prefix LD_LIBRARY_PATH : "${pkgs.lib.makeLibraryPath [ pkgs.gtk2-x11 pkgs.libGL pkgs.libpng pkgs.xorg.libX11 ]}"

            ln -s $out/opt/UltimateDoomBuilder/builder $out/bin/builder
          '';
        };
      in rec {
        devShell = pkgs.mkShell {
          buildInputs = systemPackages;
        };
        packages.default = udb_proj;

        apps.default = {
          type = "app";
          drv = udb_proj;
          program = "${udb_proj}/bin/builder";
        };
      });
}

```
