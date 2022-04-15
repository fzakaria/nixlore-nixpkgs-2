From: "wozeparrot" <wozeparrot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hyprland compositor / wayland window manager
Date: Fri, 15 Apr 2022 17:20:58 +0000
Message-ID: <168392.c1100241847@nixpkgs.nixlore.dev>
In-Reply-To: <168392@nixpkgs.nixlore.dev>
References: <168392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/168392#issuecomment-1100241847
X-GitHub-Login: wozeparrot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also did an attempt at building it. Had to work around the makefile a bit, and it also requires wlroots git.

```nix
{ lib
, stdenv
, fetchFromGitHub
, cmake
, pkg-config
, libdrm
, libinput
, libxcb
, libxkbcommon
, mesa
, pango
, wayland
, wayland-protocols
, wlroots
}:

stdenv.mkDerivation rec {
  pname = "hyprland";
  version = "unstable-12-04-2022";

  src = fetchFromGitHub {
    owner = "vaxerski";
    repo = pname;
    rev = "277b899e0e6a619a3d20a7bde2ad4c6a5ae43989";
    sha256 = "sha256-VYwEGqtZgL4rM3h0XF889IgOA2KONanerUi2XSQ6YoM=";
  };

  nativeBuildInputs = [
    cmake
    pkg-config

    wayland
  ];

  buildInputs = [
    libdrm
    libinput
    libxcb
    libxkbcommon
    mesa
    pango
    wayland-protocols
    wlroots
  ];

  postPatch = ''
    make config
  '';

  postBuild = ''
    pushd ../hyprctl
    g++ -std=c++20 -w ./main.cpp -o ./hyprctl
    popd
  '';

  installPhase = ''
    mkdir -p $out/bin
    install Hyprland $out/bin
    install -m755 ../hyprctl/hyprctl $out/bin
  '';

  meta = with lib; {
    homepage = "https://github.com/vaxerski/Hyprland";
    description = "A dynamic tiling Wayland compositor that doesn't sacrifice on its looks.";
    license = licenses.bsd3;
    platforms = platforms.linux;
    maintainers = with maintainers; [ wozeparrot ];
  };
}
```
