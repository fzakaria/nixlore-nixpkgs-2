From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Surge-XT: unstable-2021-11-07 -> unstable-2021-12-11
Date: Mon, 28 Feb 2022 20:18:43 +0000
Message-ID: <149487.c1054627344@nixpkgs.nixlore.dev>
In-Reply-To: <149487@nixpkgs.nixlore.dev>
References: <149487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149487#issuecomment-1054627344
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@OPNA2608 Since you managed to fix the ``BadWindow`` crash in surge, maybe you want to take alook at my WIP for Fire.
Same error, but your fix doesn't help:

```nix
{ lib, stdenv, fetchFromGitHub, libGL, libX11, libXext, libXrender, libXrandr, libXinerama, libXcursor, freetype, alsa-lib, libjack2, curl, lv2, python, cmake, pkg-config, gcc-unwrapped }:
let
  readerwriterqueue = rec {
    version = "1.0.6";
    src = fetchFromGitHub {
      owner = "cameron314";
      repo = "readerwriterqueue";
      rev = "v${version}";
      sha256 = "sha256-g7NX7Ucl5GWw3u6TiUOITjhv7492ByTzACtWR0Ph2Jc=";
    };
  };
  Catch2 = rec {
    version = "2.13.7";
    src = fetchFromGitHub {
      owner = "catchorg";
      repo = "Catch2";
      rev = "v${version}";
      sha256 = "sha256-NhZ8Hh7dka7KggEKKZyEbIZahuuTYeCT7cYYSUvkPzI=";
    };
  };

in

stdenv.mkDerivation rec {
  pname = "Fire";
  version = "0.9.5";

  src = fetchFromGitHub {
    owner = "jerryuhoo";
    repo = pname;
    rev = "v${version}";
    sha256 = "sha256-7I7dezN2gR4rF+Qr6ULHsv2wRlJ/tMrzz0Z/jIm8bTg=";
    fetchSubmodules = true;
  };

  enableParallelBuilding = true;

  nativeBuildInputs = [ cmake pkg-config ];

  buildInputs = [
    libGL libX11 libXext libXrender libXrandr libXinerama libXcursor freetype alsa-lib libjack2 curl lv2 python
  ];

  cmakeFlags = [
    "-DCMAKE_AR=${gcc-unwrapped}/bin/gcc-ar"
    "-DCMAKE_RANLIB=${gcc-unwrapped}/bin/gcc-ranlib"
    "-DCMAKE_NM=${gcc-unwrapped}/bin/gcc-nm"
  ];

  # JUCE dlopen's these at runtime, crashes without them
  NIX_LDFLAGS = (toString [
    "-lXext"
    "-lX11"
    "-lXcursor"
    "-lXinerama"
    "-lXrender"
    "-lXrandr"
  ]);

  postPatch = ''
      cp -R --no-preserve=mode,ownership ${readerwriterqueue.src} readerwriterqueue
      cp -R --no-preserve=mode,ownership ${Catch2.src} Catch2
      sed -i '176, 181d' CMakeLists.txt
      sed -i '33, 46d' CMakeLists.txt
      sed -i '32 i add_subdirectory(JUCE)' CMakeLists.txt
      sed -i '32 i add_subdirectory(readerwriterqueue)' CMakeLists.txt
      sed -i '32 i add_subdirectory(Catch2)' CMakeLists.txt
      sed -i 's/COPY_PLUGIN_AFTER_BUILD TRUE/COPY_PLUGIN_AFTER_BUILD FALSE/' CMakeLists.txt # attempts to write to /homeless-shelter
      patchShebangs .
  '';

  installPhase = ''
    mkdir -p $out/lib/vst3
    cd Fire_artefacts/Release
    cp -r VST3/Fire.vst3 $out/lib/vst3
  '';

  meta = with lib; {
    homepage = "https://github.com/jerryuhoo/Fire";
    description = "This is a distortion plugin developed by Wings!";
    maintainers = [ maintainers.magnetophon ];
    platforms = platforms.linux;
    license = licenses.agpl3;
  };
}

```
