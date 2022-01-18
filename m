From: "foo-dogsquared" <foo-dogsquared@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Sioyek
Date: Tue, 18 Jan 2022 15:55:47 +0000
Message-ID: <155490.c1015551611@nixpkgs.nixlore.dev>
In-Reply-To: <155490@nixpkgs.nixlore.dev>
References: <155490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155490#issuecomment-1015551611
X-GitHub-Login: foo-dogsquared
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do have a [package written](https://github.com/foo-dogsquared/nixos-config/blob/7135034861bbfada1cc148fdde88c53891508d78/pkgs/sioyek.nix) but I'm not doing a good job packaging this. I  forced to use nixpkgs' version of the libraries instead of using the vendored ones since it will build them along with the app.

Primarily tested this on NixOS and Fedora.

Here's the complete text if anyone wants to take a stab:

```nix
{ stdenv, lib, fetchFromGitHub, qtbase, qt3d, qmake, wrapQtAppsHook, harfbuzz
, pkgconfig, mupdf, zlib, freetype, libGLU, gumbo, jbig2dec, openjpeg_2 }:

stdenv.mkDerivation rec {
  pname = "sioyek";
  version = "1.0.0";

  src = fetchFromGitHub {
    owner = "ahrm";
    repo = pname;
    rev = "v${version}";
    sha256 = "sha256-6eyUwrXeAkWpzwyIhWa/h6YZrSxztWwYBKCSnL2fsjE=";
    fetchSubmodules = true;
  };

  nativeBuildInputs = [ qmake wrapQtAppsHook pkgconfig ];

  buildInputs = [
    qtbase
    qt3d
    harfbuzz

    # Replacing the application's vendored dependencies with the system
    # libraries.
    mupdf
    zlib

    # Since we're using libraries from the system, we'll also have to
    # link several libraries from the application manually.
    gumbo
    jbig2dec
    openjpeg_2
  ];

  postPatch = ''
    substituteInPlace pdf_viewer_build_config.pro \
      --replace "-Lmupdf/build/release -lmupdf -lmupdf-third -lmupdf-threads" "-L${mupdf.dev}/lib -lmupdf -lmupdf-third -lharfbuzz -lfreetype -lgumbo -ljbig2dec -lopenjp2 -ljpeg" \
      --replace 'INCLUDEPATH += ./pdf_viewer\' 'INCLUDEPATH += ./pdf_viewer ${mupdf.dev}/include ${zlib.dev}/include'

    # Remove and replace it with packages from nixpkgs
    sed -i -e '4,6d' pdf_viewer_build_config.pro
  '' + lib.optionalString stdenv.isLinux ''
    substituteInPlace pdf_viewer/main.cpp \
      --replace "/usr/share/sioyek" "$out/share/sioyek" \
      --replace "/etc/sioyek" "$out/etc/sioyek"
  '';

  qmakeFlags = lib.optional stdenv.isLinux "DEFINES+=LINUX_STANDARD_PATHS";

  preBuild = ''
    # Remove and replace it with packages from nixpkgs.
    rm -r mupdf zlib
  '';

  # Taken from `build_linux.sh` script.
  postInstall = ''
    install -Dm644 tutorial.pdf -t $out/share/sioyek
    install -Dm644 pdf_viewer/shaders/* -t $out/share/sioyek/shaders
    install -Dm644 pdf_viewer/keys.config -t $out/etc/sioyek
    install -Dm644 pdf_viewer/prefs.config -t $out/etc/sioyek
    install -Dm644 pdf_viewer/keys_user.config -t $out/share/sioyek
    install -Dm644 pdf_viewer/prefs_user.config -t $out/share/sioyek
  '';

  meta = with lib; {
    description =
      "PDF viewer designed for reading research papers and technical books";
    homepage = "https://sioyek.info";
    license = licenses.gpl3;
  };
}
```

I can create a PR if I have the time but feel free to take over.
