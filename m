From: "ddelabru" <ddelabru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vcv-rack: 1.1.6 -> 2.0.6
Date: Wed, 12 Jan 2022 17:23:57 +0000
Message-ID: <148479.c1011280963@nixpkgs.nixlore.dev>
In-Reply-To: <148479@nixpkgs.nixlore.dev>
References: <148479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148479#issuecomment-1011280963
X-GitHub-Login: ddelabru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jpotier, in 2.0.4 Rack switched from gtk3 to zenity for displaying dialog boxes, so I think you need to change the Nix derivation to reflect that. I can't save or open patches with the latest version, or do anything that requires dialogs. (zenity is an executable that needs to be in Rack's executable path at runtime, not a shared library, which is why the build succeeds without it.) The Nix derivation for sfizz provides an example. First, `gnome.zenity` is included in `buildInputs`, then the derivation patches some of the sfizz source files to call the executable from the correct path:

```nix
{ lib, stdenv, fetchFromGitHub, libjack2, libsndfile, xorg, freetype
, libxkbcommon, cairo, glib, gnome, flac, libogg, libvorbis, libopus, cmake
, pango, pkg-config }:

stdenv.mkDerivation rec {
  # ...
  buildInputs = [
    # ...
    gnome.zenity
    # ...
  ];
  # ...
  postPatch = ''
    substituteInPlace plugins/editor/external/vstgui4/vstgui/lib/platform/linux/x11fileselector.cpp \
      --replace 'zenitypath = "zenity"' 'zenitypath = "${gnome.zenity}/bin/zenity"'
    substituteInPlace plugins/editor/src/editor/NativeHelpers.cpp \
      --replace '/usr/bin/zenity' '${gnome.zenity}/bin/zenity'
  '';
  # ...
 }
```

Obviously this will have to be adapted to match where Rack is making calls to zenity in its source.
