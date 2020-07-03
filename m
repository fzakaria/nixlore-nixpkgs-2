From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnome-subtitles: package request
Date: Fri, 03 Jul 2020 13:05:02 +0000
Message-ID: <92176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/92176
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**
Gnome Subtitles is a subtitle editor for the GNOME desktop.
It supports the most common text-based subtitle formats, video previewing, timings synchronization and subtitle translation. 

**Metadata**

* homepage URL: gnomesubtitles.org
* source URL: https://gitlab.gnome.org/GNOME/gnome-subtitles
* license: gpl2
* platforms: linux


I would add some initial code to begin with:
```
{ stdenv, fetchFromGitLab, pkg-config, intltool, autoconf, automake, libtool, yelp-tools,
mono, gstreamer, enchant, gtkspell3, }:

let
  version = "1.6";
in stdenv.mkDerivation {
  pname = "gcolor3";
  inherit version;

  src = fetchFromGitLab {
    domain = "gitlab.gnome.org";
    owner = "GNOME";
    repo = "gnome-subtitles";
    rev = "gnome-subtitles-${version}";
    sha256 = "1crmmcx32i6ca7dlr3xhnc7vgv9jhlpwh6hxhv2fl1x1zbasf42z";
  };

  nativeBuildInputs = [ intltool pkg-config automake automake libtool yelp-tools ];

  buildInputs = [ mono gstreamer enchant gtkspell3];

  installPhase = ''
    make install
  '';

  meta = with stdenv.lib; {
    description = "Gnome Subtitles is a subtitle editor for the GNOME desktop.";
    homepage = "http://gnomesubtitles.org/";
    license = licenses.gpl2;
    maintainers = with maintainers; [ dasj19 ];
    platforms = platforms.unix;
  };
}
```
As I'll get more experienced with packaging for NixOS I'll add to the upper non-working code.... but until then this is what I have so far

---
GitHub: https://github.com/NixOS/nixpkgs/issues/92176
