From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: packaging request: Appimagelauncher
Date: Thu, 01 Jun 2023 19:21:40 +0000
Message-ID: <199452.c1572647767@nixpkgs.nixlore.dev>
In-Reply-To: <199452@nixpkgs.nixlore.dev>
References: <199452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199452#issuecomment-1572647767
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```Nix
{ lib
, stdenv
, fetchFromGitHub
, cmake
, git
, pkg-config
, automake
, autoconf
, libtool
, unixtools
, desktop-file-utils
, python3
, wrapQtAppsHook
, openssl
, curl
, wget
, glib
, zlib
, cairo
, pcre
, pcre2
, librsvg
, util-linux
, xorg
, libselinux
, libsepol
, xz
, fuse
, libarchive
, squashfuse
, xdg-utils
, glibc_multi
, appimagekit
, qt5
}:

stdenv.mkDerivation rec {
  pname = "appimagelauncher";
  version = "3.0.0-alpha-1";

  src = fetchFromGitHub {
    owner = "TheAssassin";
    repo = pname;
    rev = "v${version}";
    fetchSubmodules = true;
    leaveDotGit = true;
    hash = "sha256-/LrqYBEKzmiKd8532H0+NIQQ5NMHIX1XNOuJ2nXk+qA=";
  };

  nativeBuildInputs = [
    cmake
    git
    pkg-config
    automake
    autoconf
    libtool
    unixtools.xxd
    desktop-file-utils
    python3
    wrapQtAppsHook
  ];

  buildInputs = [
    openssl
    curl
    wget
    glib
    zlib
    cairo
    pcre
    pcre2
    librsvg
    util-linux
    xorg.libXdmcp
    libselinux
    libsepol
    xz
    fuse
    libarchive
    squashfuse
    xdg-utils
    glibc_multi
    appimagekit
    qt5.qttools
  ];

  cmakeFlags = [
    "-DUSE_SYSTEM_XZ=ON"
    "-DUSE_SYSTEM_LIBARCHIVE=ON"
    "-DUSE_SYSTEM_SQUASHFUSE=ON"
    "-DUSE_SYSTEM_XDGUTILS=ON"
    "-DUSE_SYSTEM_LIBAPPIMAGE=ON"
    "-DUSE_SYSTEM_BOOST=ON"
  ];
}
```

Can't go futher.
