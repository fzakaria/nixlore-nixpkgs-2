From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging request: MikTeX
Date: Wed, 19 Mar 2025 11:19:50 +0000
Message-ID: <167847.c2736270249@nixpkgs.nixlore.dev>
In-Reply-To: <167847@nixpkgs.nixlore.dev>
References: <167847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167847#issuecomment-2736270249
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

update 2025.03.19
```
{
  lib,
  stdenv,
  fetchFromGitHub,
  bison,
  cmake,
  flex,
  fop,
  libxslt,
  pkg-config,
  boost,

  # buildInputs
  apr,
  aprutil,
  bzip2,
  cairo,
  expat,
  fontconfig,
  freetype,
  fribidi,
  gd,
  gmp,
  graphite2,
  harfbuzzFull,
  hunspell,
  libjpeg,
  log4cxx,
  xz,
  mpfr,
  mpfi,
  libmspack,
  libressl,
  pixman,
  libpng,
  poppler,
  popt,
  uriparser,
  zziplib,
  kdePackages,
}:

stdenv.mkDerivation (finalAttrs: {
  pname = "miktex";
  version = "25.2";

  src = fetchFromGitHub {
    owner = "miktex";
    repo = "miktex";
    tag = finalAttrs.version;
    hash = "sha256-egN9+BRO/EAcbrn/jZac4Lb79H5N/LEjReMPGHVM/yM=";
  };

  patches = lib.optionals (stdenv.hostPlatform.isAarch64 && stdenv.hostPlatform.isLinux) [
    ./unsigned-char.patch
  ];

  postPatch = ''
    find . -type f \( -name "*.h" -o -name "*.c" \) -exec \
      sed -i 's|log4cxx/rollingfileappender.h|log4cxx/rolling/rollingfileappender.h|g' {} +

    substitute cmake/modules/FindPOPPLER_QT5.cmake \
      cmake/modules/FindPOPPLER_QT6.cmake \
      --replace-fail "QT5" "QT6" \
      --replace-fail "qt5" "qt6"

    substituteInPlace Programs/TeXAndFriends/omega/otps/source/outocp.c \
      --replace 'fprintf(stderr, s);' 'fprintf(stderr, "%s", s);'
  '';

  nativeBuildInputs = [
    bison
    cmake
    flex
    fop
    libxslt
    pkg-config
    kdePackages.wrapQtAppsHook
    kdePackages.qttools
    kdePackages.qt5compat
    boost
  ];

  buildInputs = [
    apr
    aprutil
    bzip2
    cairo
    expat
    fontconfig
    freetype
    fribidi
    gd
    gmp
    graphite2
    harfbuzzFull
    hunspell
    libjpeg
    log4cxx
    xz
    mpfr
    mpfi
    libmspack
    libressl
    pixman
    libpng
    popt
    uriparser
    zziplib
    kdePackages.poppler
  ];

  cmakeFlags = [
    (lib.cmakeFeature "MIKTEX_RELEASE_STATE" "0")
    (lib.cmakeBool "WITH_BOOTSTRAPPING" false)
    (lib.cmakeBool "USE_SYSTEM_POPPLER" true)
    (lib.cmakeBool "USE_SYSTEM_POPPLER_QT" true)
  ];

  preBuild =
    let
      system = "${stdenv.hostPlatform.parsed.kernel.name}-${stdenv.hostPlatform.parsed.cpu.name}";
    in
    ''
      export HOME=$(mktemp -d)
      export LD_LIBRARY_PATH=$LD_LIBRARY_PATH:$(pwd)/sandbox/miktex/bin/${system}
    '';

  # doCheck = true;

  # dontWrapQtApps = true;

  meta = with lib; {
    description = "A modern TeX distribution";
    homepage = "https://miktex.org";
    platforms = platforms.lunix;
    license = licenses.gpl2Plus;
  };
})
```

This recipe can build miktex on  x86_64-linux and aarch64-linux platform.
However the generated main program miktex-console miktexsetup stuck at some point and does not showup a UI.
