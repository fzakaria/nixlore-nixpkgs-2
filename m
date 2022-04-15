From: "fedoranvar" <fedoranvar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hyprland compositor / wayland window manager
Date: Fri, 15 Apr 2022 17:08:50 +0000
Message-ID: <168392.c1100235432@nixpkgs.nixlore.dev>
In-Reply-To: <168392@nixpkgs.nixlore.dev>
References: <168392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/168392#issuecomment-1100235432
X-GitHub-Login: fedoranvar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

was able to build it on my local machine

will leave derivation file,, (lately will edit it)

```nix
{ stdenv
, lib
, fetchFromGitHub
, pkg-config
, ninja
, cmake
, wayland
, wayland-protocols
, cairo
, glm
, libevdev
, freetype
, libinput
, pixman
, libxkbcommon
, libdrm
, libjpeg
, libpng
, libGL
, mesa
, libcap

, xcbutilerrors
, xcbutilwm

, libxml2
, libuuid
, seatd
, xorg
, xwayland
, doctest
, pango
, vulkan-headers
, vulkan-loader
, glslang
, buildDocs ? true
, my
, unstable
, pkgs
}:

let
  metadata = import ./metadata.nix;
in
stdenv.mkDerivation rec {
  pname = "hyprland";
  version = metadata.rev;
  name = "${pname}-${version}";

  src = fetchFromGitHub {
    owner = "vaxerski";
    repo = "Hyprland";
    rev = version;
    sha256 = metadata.sha256;
    fetchSubmodules = true;
  };

  nativeBuildInputs = [
    pkg-config
    ninja
    cmake
    doctest
  ];
  buildInputs = [
    xorg.xcbutilerrors
    xorg.xcbutilwm
    xorg.xcbutilrenderutil
    xorg.libX11.dev
    xorg.libXft
    xorg.xcbutil
    xorg.libXfixes
    wayland
    wayland-protocols
    cairo
    glm
    libevdev
    freetype
    libinput
    pixman
    libxkbcommon
    libdrm
    libjpeg
    libpng
    libGL
    mesa
    libcap
    libxml2
    libuuid
    seatd
    xwayland
    doctest
    pango
    vulkan-headers
    vulkan-loader
    glslang
    my.wlroots
    unstable.wlr-protocols
    # my.wlr-protocols
  ];


  patches = [ ./build.patch ];

  buildPhase = "
    make config
    # make release
    make legacyrenderer
    cd ./hyprctl && make all && cd ..
  ";
  installPhase = "
    mkdir -p $out/bin
    cp ./build/Hyprland $out/bin
    cp ./hyprctl/hyprctl $out/bin
  ";

  hardeningDisable = [ "all" ];

  dontUseCmakeConfigure = true;
  # mesonBuildType = "release";
  enableParallelBuilding = true;

  meta = with lib; {
    description = "3D wayland compositor";
    homepage = "https://wayfire.org/";
    license = licenses.mit;
    platforms = platforms.linux;
    maintainers = with maintainers; [ colemickens ];
  };
}

```
