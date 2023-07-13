From: "leoluk" <leoluk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: cameractrls
Date: Thu, 13 Jul 2023 12:44:46 +0000
Message-ID: <230167.c1634180235@nixpkgs.nixlore.dev>
In-Reply-To: <230167@nixpkgs.nixlore.dev>
References: <230167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230167#issuecomment-1634180235
X-GitHub-Login: leoluk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's a prototype:

```nix
{ lib, python3Packages, SDL2, libjpeg, gobject-introspection, fetchFromGitHub, wrapGAppsHook, glib, gtk4 }:
python3Packages.buildPythonApplication rec {
  pname = "cameractrls";
  version = "v0.5.4";

  src = fetchFromGitHub {
    owner = "soyersoyer";
    repo = pname;
    rev = version;
    sha256 = "sha256-1rsppS2EXj9HlnJkvIPNGg3C/Yjz9G9bhhZy1lsxMCo=";
  };

  format = "other";

  dontBuild = true;

  buildInputs = [
    SDL2
    libjpeg
    gtk4
  ];

  nativeBuildInputs = [
    gobject-introspection
    wrapGAppsHook
  ];

  propagatedBuildInputs = with python3Packages; [
    pygobject3
  ];

  installPhase = ''
    mkdir -p $out/{bin,share}
    cp cameractrls.py $out/share
    cp cameractrlsgtk4.py $out/bin/cameractrls-gtk
  '';

  makeWrapperArgs = [
    "--prefix PYTHONPATH : ${placeholder "out"}/share"
  ];
}
```
