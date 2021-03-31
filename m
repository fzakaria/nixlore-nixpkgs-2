From: "PanAeon" <PanAeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: foliate: eBook viewer
Date: Wed, 31 Mar 2021 11:44:46 +0000
Message-ID: <108461.c810999969@nixpkgs.nixlore.dev>
In-Reply-To: <108461@nixpkgs.nixlore.dev>
References: <108461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108461#issuecomment-810999969
X-GitHub-Login: PanAeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nagy I have found a similar issue  #31168 with Gnome characters app.
I was able to successfully build and launch the app with the following build, notice that there was missing `webkitgtk`:
```
{ stdenv, fetchFromGitHub, meson, gettext, glib, gjs, ninja, python3, gtk3, webkitgtk
, gsettings-desktop-schemas, wrapGAppsHook, desktop-file-utils
, gobject-introspection }:

stdenv.mkDerivation rec {
  pname = "foliate";
  version = "2.6.2";

  src = fetchFromGitHub {
    owner = "johnfactotum";
    repo = pname;
    rev = version;
    sha256 = "00y08564lim3107bm6b1qdayldj92q7pvhks1824y2j06crxkyw5";
  };

  nativeBuildInputs =
    [ meson ninja python3 wrapGAppsHook ];

  postPatch = ''
    patchShebangs build-aux/meson/postinstall.py
  '';

  postFixup = ''
    echo "fixing wrapper"
    sed -i "1 a imports.package._findEffectiveEntryPointName = () => 'com.github.johnfactotum.Foliate';" $out/bin/.com.github.johnfactotum.Foliate-wrapped 
  '';

  buildInputs = [
    gettext
    glib
    gjs
    gtk3
    webkitgtk
    desktop-file-utils
    gobject-introspection
    gsettings-desktop-schemas
  ];

  meta = with stdenv.lib; {
    description = "A simple and modern GTK eBook reader";
    homepage = "https://johnfactotum.github.io/foliate/";
    license = licenses.gpl3;
  };
}
```
If there's a person who has just a little bit more experience with gnome than me, the PR is very welcome, as the app is quite good actually.
Here's [upstream future request](https://github.com/johnfactotum/foliate/issues/701) that I hope should simplify packaging in the future.
