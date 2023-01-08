From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] displaycal: init at 3.9.10
Date: Sun, 08 Jan 2023 13:59:45 +0000
Message-ID: <187303.c1374843166@nixpkgs.nixlore.dev>
In-Reply-To: <187303@nixpkgs.nixlore.dev>
References: <187303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187303#issuecomment-1374843166
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
{ lib
, buildPythonApplication
, fetchPypi
, xorg
, certifi
, dbus-python
, build
, wxPython_4_1
, send2trash
, PyChromecast
, distro
, makeWrapper
, argyllcms
, gtk3
, gsettings-desktop-schemas
}:

buildPythonApplication rec {
  pname = "displaycal";
  version = "3.9.10";

  src = fetchPypi {
    pname = "DisplayCAL";
    inherit version;
    sha256 = "sha256-oDHDVb0zuAC49yPfmNe7xuFKaA1BRZGr75XwsLqugHs=";
  };

  propagatedBuildInputs = [
    certifi
    dbus-python
    build
    wxPython_4_1
    send2trash
    PyChromecast
    distro
  ];

  buildInputs = with xorg; [
    libX11
    libXxf86vm
    libXext
    libXinerama
    libXrandr
  ];

  pythonImportsCheck = [ "DisplayCAL" ];

  doCheck = false; # Tests try to access an X11 session.

  # no idea why it looks there - symlink .json lang (everything)
  postInstall = ''
    for x in $out/share/DisplayCAL/*; do
      ln -s $x $out/lib/python3.10/site-packages/DisplayCAL
    done

    for binary in "$out/bin/"*; do
      wrapProgram "$binary" \
        --prefix PATH : "${lib.makeBinPath [ argyllcms ]}" \
        --prefix PYTHONPATH : "$PYTHONPATH" \
        --prefix XDG_DATA_DIRS : "${gsettings-desktop-schemas}/share/gsettings-schemas/${gsettings-desktop-schemas.name}:${gtk3}/share/gsettings-schemas/${gtk3.name}"
    done
  '';

  meta = with lib; {
    description = "DisplayCAL Modernization Project (Migrated to Python 3)";
    homepage = "https://github.com/eoyilmaz/displaycal-py3";
    license = licenses.gpl3Plus;
    maintainers = with maintainers; [ kranzes toastal ];
  };
}
```

@Kranzes here's the version for 3.9.10. I included myself as a maintainer because I need to use and test this a lot more than yourself. Can we please get an update and try to get this merged??
