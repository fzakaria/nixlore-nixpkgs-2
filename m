From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sfizz: 0.4.0 -> 0.5.1
Date: Wed, 24 Mar 2021 15:05:06 +0000
Message-ID: <117460.c805898786@nixpkgs.nixlore.dev>
In-Reply-To: <117460@nixpkgs.nixlore.dev>
References: <117460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117460#issuecomment-805898786
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With some [help](https://github.com/sfztools/sfizz/issues/505) of the upstream devs I was able to get it working, at least for the latest git version:
``` nix
{ lib, stdenv, fetchFromGitHub
, libjack2, libsndfile, xorg, freetype, libxkbcommon
, cairo, glib, gnome3, flac, libogg, libvorbis, libopus
, cmake, pkg-config, pcre, pango, mount
}:

stdenv.mkDerivation rec {
  pname = "sfizz";
  version = "unstable-2021-03-24";

  src = fetchFromGitHub {
    owner = "sfztools";
    repo = pname;
    rev = "9386ed2f09b1320229777620d48489dad30f61cf";
    sha256 = "1lgnvhfwhd64gr1lgsr7ryf8283j422ah9d5w3jdinp10km4m76s";
    fetchSubmodules = true;
  };

  buildInputs = [
    libjack2
    libsndfile
    flac
    libogg
    libvorbis
    libopus
    xorg.libX11
    xorg.libxcb
    xorg.libXau
    xorg.libXdmcp
    xorg.xcbutil
    xorg.xcbutilcursor
    xorg.xcbutilrenderutil
    xorg.xcbutilkeysyms
    xorg.xcbutilimage
    libxkbcommon
    cairo
    glib
    gnome3.zenity
    freetype
    pcre
    pango
    mount
  ];
  nativeBuildInputs = [ cmake pkg-config ];

  cmakeFlags = [
    "-DCMAKE_BUILD_TYPE=Release"
    "-DSFIZZ_TESTS=ON"
  ];

  postPatch = ''
  substituteInPlace plugins/editor/src/editor/NativeHelpers.cpp --replace '"/usr/bin/zenity' '"${gnome3.zenity}/bin/zenity'
  substituteInPlace plugins/editor/external/vstgui4/vstgui/lib/platform/linux/x11fileselector.cpp --replace '"/usr/bin/zenity' '"${gnome3.zenity}/bin/zenity'
  '';

  meta = with lib; {
    homepage = "https://github.com/sfztools/sfizz";
    description = "SFZ jack client and LV2 plugin";
    license = licenses.bsd2;
    maintainers = [ maintainers.magnetophon ];
    platforms = platforms.all;
    badPlatforms = platforms.darwin;
  };
}
```
