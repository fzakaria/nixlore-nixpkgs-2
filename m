From: "PassiveLemon" <PassiveLemon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: stl-thumb
Date: Fri, 31 Jan 2025 04:00:04 +0000
Message-ID: <233835.c2626247268@nixpkgs.nixlore.dev>
In-Reply-To: <233835@nixpkgs.nixlore.dev>
References: <233835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/233835#issuecomment-2626247268
X-GitHub-Login: PassiveLemon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently what I've put together based on pieces from this thread:
```nix
{ lib
, rustPlatform
, fetchFromGitHub
, cmake
, fontconfig
, libGL
, libXcursor
, libXrandr
, libXi
, pkg-config
, wayland
, xorg
}:
rustPlatform.buildRustPackage rec {
  pname = "stl-thumb";
  version = "0.5.0";

  src = fetchFromGitHub {
    owner = "unlimitedbacon";
    repo = "stl-thumb";
    rev = "v${version}";
    hash = "sha256-sMgYrVQAtyVTfQyuTb/8OtRuDpagNQpt5YoF9lGIMHg=";
  };

  useFetchCargoVendor = true;
  cargoHash = "sha256-3FdtwMmGGGt64UQLrA+INacFHK/jTyJ4MH8N7P9Y5yw=";

  nativeBuildInputs = [
    cmake
    pkg-config
  ];

  buildInputs = [
    fontconfig
  ];

  propagatedBuildInputs = [
    libXcursor
    libXrandr
    libXi
    wayland
    xorg.libX11
  ];

  doCheck = false;

  postFixup = ''
    patchelf \
      --add-needed ${libGL}/lib/libEGL.so \
      --add-needed ${wayland}/lib/libwayland-client.so \
      --add-needed ${xorg.libX11}/lib/libX11.so \
      $out/bin/stl-thumb
  '';

  postInstall = ''
    mkdir $out/include
    mkdir -p $out/share/thumbnailers
    mkdir -p $out/mime/packages

    cp libstl_thumb.h $out/include
    cp stl-thumb.thumbnailer $out/share/thumbnailers/stl-thumb.thumbnailer
    cp stl-thumb-mime.xml $out/mime/packages/stl-thumb-mime.xml
  '';
}
```
It builds, however when attempting to use it, it fails:
```
thread 'main' panicked at /build/stl-thumb-0.5.0-vendor/glium-0.31.0/src/texture/get_format.rs:135:25:
internal error: entered unreachable code
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
```
