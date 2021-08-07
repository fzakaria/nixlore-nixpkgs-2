From: "critbase" <critbase@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: yabridge 32-bit bitbridge support
Date: Sat, 07 Aug 2021 03:52:15 +0000
Message-ID: <132935.c894599769@nixpkgs.nixlore.dev>
In-Reply-To: <132935@nixpkgs.nixlore.dev>
References: <132935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132935#issuecomment-894599769
X-GitHub-Login: critbase
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry to leave so many comments in a row, but I got it working and pretty much no ugly hacks too. I'll just paste my definition verbatim.

Pretty much all i did was replace `stdenv` with `multiStdenv` (unsure if necessary, probably is), add the bitbridge flag, and replace all references to `wine` with `wineWowPackages.stable` (this was the reason for the linking issues at the end).
Then i just added a wildcard to the installPhase to get the 32 bit stuff in $out/bin.

There are a few lines where I don't know if they're actually necessary; once it worked i stopped testing.

I'm also unsure of how to handle referring to pkgsi686Linux, or if there's even a better/more specific way rather than just including pkgsi686Linux as an input.

EDIT: I can also open a PR tomorrow if these changes look fine.

``` nix
{ lib, multiStdenv, fetchFromGitHub, substituteAll, meson, ninja, pkg-config
, wineWowPackages, boost, libxcb, pkgsi686Linux }:

let
  # Derived from subprojects/bitsery.wrap
  bitsery = rec {
    version = "5.2.0";
    src = fetchFromGitHub {
      owner = "fraillt";
      repo = "bitsery";
      rev = "v${version}";
      hash = "sha256-Bxdtjn2v2lP2lCnvjzmct6QHT7FpwmXoSZtd2oEFS4w=";
    };
  };

  # Derived from subprojects/function2.wrap
  function2 = rec {
    version = "4.1.0";
    src = fetchFromGitHub {
      owner = "Naios";
      repo = "function2";
      rev = version;
      hash = "sha256-JceZU8ZvtYhFheh8BjMvjjZty4hcYxHEK+IIo5X4eSk=";
    };
  };

  # Derived from subprojects/tomlplusplus.wrap
  tomlplusplus = rec {
    version = "2.1.0";
    src = fetchFromGitHub {
      owner = "marzer";
      repo = "tomlplusplus";
      rev = "v${version}";
      hash = "sha256-i6yAEqwkinkPEzzb6ynXytS1SEOUDwi8SixMf62NVzs=";
    };
  };

  # Derived from vst3.wrap
  vst3 = rec {
    version = "3.7.2_build_28-patched";
    src = fetchFromGitHub {
      owner = "robbert-vdh";
      repo = "vst3sdk";
      rev = "v${version}";
      fetchSubmodules = true;
      sha256 = "sha256-39pvfcg4fvf7DAbAPzEHA1ja1LFL6r88nEwNYwaDC8w=";
    };
  };
in multiStdenv.mkDerivation rec {
  pname = "yabridge";
  version = "3.3.1";

  # NOTE: Also update yabridgectl's cargoHash when this is updated
  src = fetchFromGitHub {
    owner = "robbert-vdh";
    repo = pname;
    rev = version;
    hash = "sha256-3B+6YuCWVJljqdyGpePjPf5JDwLSWFNgOCeLt8e4mO8=";
  };

  # Unpack subproject sources
  postUnpack = ''
    (
        cd "$sourceRoot/subprojects"
        cp -R --no-preserve=mode,ownership ${bitsery.src} bitsery-${bitsery.version}
        tar -xf bitsery-patch-${bitsery.version}.tar.xz
        cp -R --no-preserve=mode,ownership ${function2.src} function2-${function2.version}
        tar -xf function2-patch-${function2.version}.tar.xz
        cp -R --no-preserve=mode,ownership ${tomlplusplus.src} tomlplusplus
        cp -R --no-preserve=mode,ownership ${vst3.src} vst3
      )'';

  patches = [
    # Hard code wine path so wine version is correct in logs
    (substituteAll {
      src = ./hardcode-wine.patch;
      inherit (wineWowPackages.stable)
      ;
    })
  ];

  postPatch = ''
    patchShebangs .
  '';

  nativeBuildInputs = [ meson ninja pkg-config wineWowPackages.stable ];

  buildInputs = [ boost libxcb ];

  # Meson is no longer able to pick up Boost automatically.
  # https://github.com/NixOS/nixpkgs/issues/86131
  BOOST_INCLUDEDIR = "${lib.getDev boost}/include";
  BOOST_LIBRARYDIR = "${lib.getLib boost}/lib";

  mesonFlags = [
    "--cross-file"
    "cross-wine.conf"
    "-Dwith-bitbridge=true"
    # not sure if these 4 lines below are necessary
    "-Dbuild.cpp_link_args='-I${lib.getLib boost}/lib'"
    "-Dbuild.cpp_link_args='-I${lib.getLib pkgsi686Linux.boost}/lib'"
    "-Dbuild.cpp_link_args='-I${lib.getLib libxcb}/lib'"
    "-Dbuild.cpp_link_args='-I${lib.getLib pkgsi686Linux.xorg.libxcb}/lib'"

    # Requires CMake and is unnecessary
    "-Dtomlplusplus:GENERATE_CMAKE_CONFIG=disabled"

    # tomlplusplus examples and tests don't build with winegcc
    "-Dtomlplusplus:BUILD_EXAMPLES=disabled"
    "-Dtomlplusplus:BUILD_TESTS=disabled"
  ];

  preConfigure = ''
    sed -i "601s|xcb.*|xcb_32bit_dep = winegcc.find_library('xcb', dirs: [ '${
      lib.getLib pkgsi686Linux.xorg.libxcb
    }/lib', ])|" meson.build
    sed -i "589 i '${lib.getLib pkgsi686Linux.boost}/lib'," meson.build
  '';

  installPhase = ''
    runHook preInstall
    mkdir -p "$out/bin" "$out/lib"
    cp yabridge-group*.exe{,.so} "$out/bin"
    cp yabridge-host*.exe{,.so} "$out/bin"
    cp libyabridge-vst2.so "$out/lib"
    cp libyabridge-vst3.so "$out/lib"
    runHook postInstall
  '';

  # Hard code wine path in wrapper scripts generated by winegcc
  postFixup = ''
    for exe in "$out"/bin/*.exe; do
      substituteInPlace "$exe" \
        --replace 'WINELOADER="wine"' 'WINELOADER="${wineWowPackages.stable}/bin/wine"'
    done
  '';

  meta = with lib; {
    description =
      "Yet Another VST bridge, run Windows VST2 plugins under Linux";
    homepage = "https://github.com/robbert-vdh/yabridge";
    license = licenses.gpl3Plus;
    maintainers = with maintainers; [ kira-bruneau ];
    platforms = [ "x86_64-linux" ];
  };
}
```
