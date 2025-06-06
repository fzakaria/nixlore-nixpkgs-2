From: "tuxy" <tuxy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Xenia(Xbox 360 emulator)
Date: Fri, 06 Jun 2025 01:08:33 +0000
Message-ID: <108212.c2947506106@nixpkgs.nixlore.dev>
In-Reply-To: <108212@nixpkgs.nixlore.dev>
References: <108212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108212#issuecomment-2947506106
X-GitHub-Login: tuxy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@balintbarna I have been trying to create a package for Xenia-canary and have passed xenia-build setup, but errors on build `error: invalid conversion from ‘const __m128i*’ to ‘__m128i*’ [-fpermissive]`. Here is the current draft default.nix, with a few elements copied from this thread:
```nix
{
  lib,
  pkgs,
  stdenv,
  fetchFromGitHub,
}:

stdenv.mkDerivation rec {
  pname = "xenia-canary";
  version = "15008cc";

  src = fetchFromGitHub {
    owner = "xenia-canary";
    repo = "xenia-canary";
    fetchSubmodules = true;
    rev = version;
    hash = "sha256-Uu8duWuhtXGa7irnTF+a02S9S5oIqZWy2lvlRCM6Bwc=";
  };

  NIX_CFLAGS_COMPILE = [
    "-Wno-error=unused-result"
    "-fno-lto"
  ];

  nativeBuildInputs = with pkgs; [
    python3
    premake
    pkg-config
    ninja
    cmake
    libuuid
    llvmPackages_18.clang
    llvmPackages_18.clang-tools
    llvmPackages_18.libllvm
    libgcc
    git
  ];

  buildInputs = with pkgs; [
    gtk3
    lz4
    SDL2
    libpthread-stubs
    vulkan-headers
    vulkan-loader
  ];

  dontConfigure = true;

  buildPhase = ''
    python3 xenia-build setup
    python3 xenia-build build --config=release -j $NIX_BUILD_CORES
  '';

  installPhase = ''
    mkdir -p $out/bin
    ls
  '';

  postFixup = ''
    patchelf --add-rpath ${pkgs.vulkan-loader}/lib $out/bin/xenia
  '';

  meta = {
    description = "Xbox 360 Emulator Research Project";
    homepage = "https://github.com/xenia-canary/xenia-canary";
    license = lib.licenses.bsd3;
    maintainers = with lib.maintainers; [ ];
    mainProgram = "xenia-canary";
    platforms = lib.platforms.all;
  };
}
```
@KingKrouch I have also tried the pre-built binaries in the package, but an FHS environment is needed. I have not tested the older xenia-project builds. If anyone could help me fix the error that would be great, currently trying to add -fpermissive.
