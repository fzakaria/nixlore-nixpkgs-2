From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Double Commander
Date: Tue, 21 Jun 2022 14:51:22 +0000
Message-ID: <178186.c1161852497@nixpkgs.nixlore.dev>
In-Reply-To: <178186@nixpkgs.nixlore.dev>
References: <178186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/178186#issuecomment-1161852497
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Coincidentally, someone on the Discord server was asking about this application like a week ago and I wrote them a package expression to use. I don't have any interest in maintaining it myself, it sounds like you might be interested @AndersonTorres? :wink:

```nix
{ stdenv
, lib
, fetchFromGitHub
, lazarus
, fpc
, qt5
, getopt
, libqt5pas
, glib
, dbus
, libX11
}:

stdenv.mkDerivation rec {
  pname = "doublecmd";
  version = "1.0.6";

  src = fetchFromGitHub {
    owner = "doublecmd";
    repo = "doublecmd";
    rev = "v${version}";
    sha256 = "sha256-aEWu/bRVOwjK6QTWsMntRYwAfjuwo9SNuH4qkQn0mOY=";
  };

  nativeBuildInputs = [
    lazarus
    fpc
    qt5.wrapQtAppsHook
    getopt
  ];

  buildInputs = [
    libqt5pas
    glib
    dbus
    libX11
  ];

  postPatch = ''
    patchShebangs build.sh install/linux/install.sh
    substituteInPlace build.sh \
      --replace '$(which lazbuild)' '"${lazarus}/bin/lazbuild --lazarusdir=${lazarus}/share/lazarus"'
    substituteInPlace install/linux/install.sh \
      --replace '$DC_INSTALL_PREFIX/usr' '$DC_INSTALL_PREFIX'
  '';

  buildPhase = ''
    runHook preBuild

    export HOME=$(mktemp -d)
    ./build.sh release qt5

    runHook postBuild
  '';

  NIX_LDFLAGS = "--as-needed -rpath ${lib.makeLibraryPath buildInputs}";

  installPhase = ''
    runHook preInstall

    # install -Dm755 {,$out/bin/}doublecmd
    install/linux/install.sh -I $out

    runHook postInstall
  '';
}
```

This was adapted from [pkgs/applications/editors/cudatext](https://github.com/NixOS/nixpkgs/blob/d8cae8263855c8396e6e2e3510f9cc1e59bbc5ae/pkgs/applications/editors/cudatext/default.nix) which has some added modularity for GTK/Qt, in case you want to get that working as well.
