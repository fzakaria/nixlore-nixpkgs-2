From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bespokesynth: possible license violation in the derivation
Date: Fri, 12 Nov 2021 15:56:21 +0000
Message-ID: <145607.c967223619@nixpkgs.nixlore.dev>
In-Reply-To: <145607@nixpkgs.nixlore.dev>
References: <145607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/145607#issuecomment-967223619
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is really stupid law, especially considering that the creator of BespokeSynth does have such license. Maybe we could create two packages:
- one, marked as non-free, which is not cached by Hydra but that contains the VST2 SDK
- one cached by Hydra without VST2 support (the latest version do have VST3 support though, but won't be compatible with VST2)
For the second program, I made a derivation for the VST3 plugin [Ildaeil](https://github.com/DISTRHO/Ildaeil) that can load LV2 plugins:
![image](https://user-images.githubusercontent.com/2164118/141495314-199567a2-c14e-4de7-bf3b-a52731382788.png)

Note however the the author [said that the package is too young to be officially packaged](https://github.com/DISTRHO/Ildaeil/issues/3). For it to work, you also need to have all your plugins in `~/.lv2` (it's [not reading `$LV2_PATH`](https://github.com/DISTRHO/Ildaeil/issues/4)).

```
{ lib
, stdenv
, fetchFromGitHub
, cmake
, pkg-config
# Not sure which one I should keep (at least libGL for sure)
, liblo
, freetype, libX11, libXrandr, libXinerama, libXext, libXcursor, libGL
, gtk2, gtk3
, libjack2, alsa-lib, alsa-tools
}:

stdenv.mkDerivation rec {
  pname = "Ildaeil";
  version = "unstable-b1b71590";

  src = fetchFromGitHub {
    owner = "DISTRHO";
    repo = pname;
    rev = "b1b71590af50a8dcffb83eaeee832115fbe5baab";
    sha256 = "sha256-YSdGucOhHVL8E49f0GgayvgP9aqV5B68zrOHmBa6GT0=";
    fetchSubmodules = true;
  };

  nativeBuildInputs = [
    # cmake
    pkg-config
  ];
  buildInputs = [
    liblo
    freetype
    libX11 libXrandr libXinerama libXext libXcursor libGL
    gtk2 gtk3
    libjack2 alsa-lib alsa-tools
  ];

  buildPhase = ''
    patchShebangs dpf/utils/generate-ttl.sh
    make
  '';

  # No VST2 available?
  installPhase = ''
    mkdir -p $out/lib/{vst3,lv2,}
    cp -r bin/*.lv2 $out/lib/lv2
    cp -r bin/*.vst3 $out/lib/vst3
  '';
}
```
