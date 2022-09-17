From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Package request] gmusicbrowser
Date: Sat, 17 Sep 2022 10:35:33 +0000
Message-ID: <188928.c1250046489@nixpkgs.nixlore.dev>
In-Reply-To: <188928@nixpkgs.nixlore.dev>
References: <188928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188928#issuecomment-1250046489
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

here is a start

`FIXME Typelib file for namespace 'Gtk', version '3.0' not found`

see #60538 etc
```nix
/*

nix-build -E 'with import <nixpkgs> { }; callPackage ./gmusicbrowser.nix { }'
./result/bin/gmusicbrowser

based on

https://ryantm.github.io/nixpkgs/languages-frameworks/perl/#ssec-perl-packaging
https://blog.stigok.com/2020/04/15/building-a-custom-perl-package-for-nixos.html

FIXME Typelib file for namespace 'Gtk', version '3.0' not found

*/

{ lib
, perlPackages
, fetchFromGitHub
, gettext
, multimarkdown
, gtk3
, wrapGAppsHook
}:

let
  inherit (perlPackages) makePerlPath;
  deps = with perlPackages; [
    Gtk3 # fix: Can't locate Gtk3.pm in @INC
    Cairo # fix: Can't locate Cairo.pm in @INC
    CairoGObject # fix: Can't locate Cairo/GObject.pm in @INC
    Glib # fix: Can't locate Glib.pm in @INC
    GlibObjectIntrospection # fix: 't locate Glib/Object/Introspection.pm in @INC
  ];
in

perlPackages.buildPerlPackage rec {
  pname = "gmusicbrowser";
  # last stable release was v1.1.99.1 on 2020-11-19
  version = "unstable-2022-03-02";
  src = fetchFromGitHub {
    owner = "squentin";
    repo = "gmusicbrowser";
    rev = "73089de1a70f537dc790056a50802617ab0a1725";
    sha256 = "sha256-i0EZOUxxx1rCa0pKEGzcUDoYNG0al/+bujtkOtWzSAM=";
  };
  # debug: build faster
  postPatch = ''
    # remove translations
    mv -v po/de.po po/de.po.keep
    rm -v po/*.po
    mv -v po/de.po.keep po/de.po
  '';
  dontConfigure = true; # fix: Can't open perl script "Makefile.PL": No such file or directory
  doCheck = false; # fix: make: *** No rule to make target 'test'.  Stop.
  makeFlags = [
    "prefix=$(out)" # fix: mkdir: cannot create directory '/usr': Permission denied
  ];
  outputs = [ "out" ]; # fix: error: builder failed to produce output path for output 'devdoc'
  # fix: Can't locate Gtk3.pm in @INC
  preFixup = ''
    gappsWrapperArgs+=(--prefix PERL5LIB : "${makePerlPath deps}")
  '';
  propagatedBuildInputs = [
    gtk3
  ];
  nativeBuildInputs = [
    gettext # fix: msgmerge: command not found
    multimarkdown # fix: markdown: command not found
    wrapGAppsHook # fix? Typelib file for namespace 'Gtk', version '3.0' not found
  ];
  meta = with lib; {
    homepage = "https://github.com/squentin/gmusicbrowser";
    description = "jukebox for large collections of music";
    #maintainers = teams.gnome.members;
    license = licenses.gpl3;
    platforms = platforms.linux;
  };
}
```
