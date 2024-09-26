From: "martiege" <martiege@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Open3D
Date: Thu, 26 Sep 2024 15:47:10 +0000
Message-ID: <115218.c2377338880@nixpkgs.nixlore.dev>
In-Reply-To: <115218@nixpkgs.nixlore.dev>
References: <115218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115218#issuecomment-2377338880
X-GitHub-Login: martiege
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have anyone tried to get the C++ version of open3d to work? It is virtually impossible to build it from source, as open3d loves to download different third party dependencies over the internet through cmake, so I have this messy derivation: 

```nix
{ stdenv
, cmake
, ninja
, autoPatchelfHook
, xorg
, assimp
, curl
, curlpp
, eigen
, embree
, fmt
, glew
, glfw
, gtest
, imgui
, libjpeg
, jsoncpp
, msgpack
, nanoflann
, openssl
, boringssl
, libpng
, qhull
, tbb
, tinyobjloader
, vtk
, zeromq
, libcxx
, libGL
, mesa
, libusb
, libtensorflow
, binutils
, libudev-zero
, libudev0-shim
, udev
, systemd
# , pytorchWithCuda
# , libtensorflow-bin
# , cudaPackages
, lib
}:
stdenv.mkDerivation rec {
  pname = "Open3D";
  version = "0.18.0";

  src = builtins.fetchTarball {
    url = "https://github.com/isl-org/Open3D/releases/download/v${version}/open3d-devel-linux-x86_64-cxx11-abi-${version}.tar.xz";
    sha256 = "sha256:0da7xw7gvc458s6jgsflkdkh54fj4gq5qxy1s0b8ls37hi80g5fy";
    # sha256 = lib.fakeHash;
  };

  installPhase = ''
    runHook preInstall
    mkdir -p $out
    cp -r $src/* $out
    runHook postInstall
  '';

  preFixup = let
    # we prepare our library path in the let clause to avoid it become part of the input of mkDerivation
    libPath = lib.makeLibraryPath [
      stdenv.cc.cc.lib  # libstdc++.so.6
      libudev-zero
      libudev0-shim
      udev
      systemd
      xorg.libX11
      libcxx
      libGL
    ];
    # --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
  in ''
    patchelf \
      --set-rpath "${libPath}" \
      --add-needed libudev.so \
      --add-needed libudev.so.1 \
      $out/lib/libOpen3D.so
  '';

  nativeBuildInputs = [
    autoPatchelfHook
  ];


  buildInputs = [
    xorg.libX11
    xorg.libXrandr
    xorg.libXinerama
    xorg.libXcursor

    assimp
    curl
    curlpp
    eigen
    embree
    fmt
    glew
    glfw
    gtest
    imgui
    libjpeg
    jsoncpp
    msgpack
    nanoflann
    openssl
    boringssl
    libpng
    qhull
    tbb
    tinyobjloader
    vtk
    zeromq

    libcxx
    libGL
    mesa

    stdenv.cc.cc.lib
    libusb.out
    libtensorflow
    binutils
      libudev-zero
      libudev0-shim
      udev
      systemd
    # pytorchWithCuda
    # libtensorflow-bin
    # cudaPackages.cudatoolkit_10_1.lib
  ];
}
```

This builds fine, but I get "undefined reference" errors regarding a bunch of `libudev` functions when I try to use this in my own C+++ project...
