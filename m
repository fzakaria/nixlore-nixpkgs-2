From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] soundconverter: init at 4.0.3
Date: Fri, 31 Dec 2021 11:53:28 +0000
Message-ID: <152733.r842235560@nixpkgs.nixlore.dev>
In-Reply-To: <152733@nixpkgs.nixlore.dev>
References: <152733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152733#pullrequestreview-842235560
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried for quite some time to get the tests working... some of them are passing but some are failing.
This is what I used:
```
{ pkgs, python3Packages, lib, fetchurl }:

python3Packages.buildPythonApplication rec {
  pname = "soundconverter";
  version = "4.0.3";

  src = fetchurl {
    url = "https://launchpad.net/soundconverter/trunk/${version}/+download/${pname}-${version}.tar.gz";
    sha256 = "sha256-hzIG/4LD3705erPYvXb7uoRwF9LtKKIKB3jrhpYMsZ0=";
  };

  buildInputs = with pkgs; [
    gtk3
    wrapGAppsHook
  ];

  nativeBuildInputs = with pkgs; [
    intltool
    gobject-introspection
  ];

  propagatedBuildInputs = with pkgs; [
    gobject-introspection
    (gst_all_1.gst-plugins-bad.override { faacSupport = true; })
    gst_all_1.gst-plugins-base
    gst_all_1.gst-plugins-good
    gst_all_1.gst-plugins-ugly
    python3Packages.distutils_extra
    python3Packages.pygobject3
    python3Packages.setuptools
  ];

  postPatch = ''
    substituteInPlace  bin/soundconverter --replace \
      "DATA_PATH = os.path.join(SOURCE_PATH, 'data')" \
      "DATA_PATH = '$out/share/soundconverter'"
  '';

  checkInputs = with pkgs; [
    xvfb-run
  ];
  checkPhase = ''
    export XDG_DATA_DIRS=${pkgs.gsettings-desktop-schemas}/share/gsettings-schemas/${pkgs.gsettings-desktop-schemas.name}:${pkgs.gtk3}/share/gsettings-schemas/${pkgs.gtk3.name}:$out/share/gsettings-schemas/${pname}-${version}:$XDG_DATA_DIRS
    xvfb-run python tests/test.py
  '';

  meta = with lib; {
    homepage = "https://soundconverter.org/";
    description = "Leading audio file converter for the GNOME Desktop";
    longDescription = ''
      SoundConverter reads anything the GStreamer library can read,
      and writes WAV, FLAC, MP3, AAC and Ogg Vorbis files.
      Uses Python and GTK+ GUI toolkit, and runs on X Window System.
    '';
    license = licenses.gpl3Only;
    platforms = platforms.linux;
    maintainers = with maintainers; [ jakubgs ];
  };
}
```
