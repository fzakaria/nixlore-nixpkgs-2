From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME gtd app
Date: Wed, 29 Jul 2020 18:56:44 +0000
Message-ID: <93370.c665842269@nixpkgs.nixlore.dev>
In-Reply-To: <93370@nixpkgs.nixlore.dev>
References: <93370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93370#issuecomment-665842269
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, I have used around 2 hours on packaging.
I need however a library called liblarch to get this running.

Here is the code if you can get further.

gtd/default.nix
```
{stdenv, fetchFromGitHub, python3, python3Packages, pkgconfig, itstool, gettext }:

stdenv.mkDerivation rec {
  version = "0.4";
  pname = "gtd";

  src = fetchFromGitHub {
    owner = "getting-things-gnome";
    repo  = "gtg";
    rev = "v${version}";
    sha256 = "0r28vyr88rj3kd3cg4gj7sd29wadjchi92wzmbx67d4hlg25h8kk";
  };

  nativeBuildInputs = [ pkgconfig ];
  buildInputs = with python3Packages; [ nose mock xdg dbus-python pycairo meson pygobject3 ]
  ++ [ gettext itstool ];

  patchPhase = ''
    substituteInPlace run-tests \
      --replace "!/usr/bin/env python3" !${python3}/bin/python3
  '';

  meta = with stdenv.lib; {
    description = "A personal tasks and TODO list items organizer inspired by the Getting Things Done (GTD) methodology.";
    longDescription = ''
      GTG is designed with flexibility, adaptability, and ease of use in mind so it can be used as more than just GTD software.
      GTG is intended to help you track everything you need to do and need to know, from small tasks to large projects.
    '';
    homepage = "https://github.com/getting-things-gnome/gtg";
    downloadPage = "https://github.com/getting-things-gnome/gtg/releases";
    license = licenses.gpl3Only;
    maintainers = [ maintainers.dasj19 ];
    platforms = platforms.linux;
  };
}
```

liblarch/default.nix
```
{ stdenv, fetchFromGitHub, python3 }:

stdenv.mkDerivation rec {
  version = "3.0.1";
  pname = "liblarch";

  src = fetchFromGitHub {
    owner = "getting-things-gnome";
    repo  = "liblarch";
    rev = "v${version}";
    sha256 = "0r28vyr88rj1kd7cg4gj7sd29wadjchi92wzmbx67d4hlg25h8kk";
  };

  meta = with stdenv.lib; {
    description = "A python library built to easily handle data structure such are lists, trees and acyclic graphs";
    homepage = "https://github.com/getting-things-gnome/liblarch";
    downloadPage = "https://github.com/getting-things-gnome/liblarch/releases";
    license = licenses.lgpl3Only;
    maintainers = [ maintainers.dasj19 ];
    platforms = platforms.linux;
  };
}
```
