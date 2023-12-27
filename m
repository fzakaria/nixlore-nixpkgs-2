From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Add_Touch=C3=A9?=
Date: Wed, 27 Dec 2023 08:31:57 +0000
Message-ID: <212065.c1870071376@nixpkgs.nixlore.dev>
In-Reply-To: <212065@nixpkgs.nixlore.dev>
References: <212065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/212065#issuecomment-1870071376
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I gave this a shot, but C++ has been my mortal enemy for years because they haven't been bother to come up with a proper dependency management system. You basically have to be on the same system as the developer to have a chance at having the same environment.

My attempt ends up with syntax errors in `glib-2.0` :shrug: The amazing thing is that `2.0` somehow doesn't mean `2.0`, but can be anything from `2.0` to `2.78` (the current **actual** version of glib in nixpkgs). Makes 0 sense.

```nix
{
  # With glib2-76-2 as on debian woody at the moment
  pkgs ? (import (builtins.fetchTarball 
    "https://github.com/nixos/nixpkgs/tarball/04af42f3b31dba0ef742d254456dc4c14eedac86"
  ) {})
}:

pkgs.buildNpmPackage {
  pname = "touche";
  version = "2.0.11";
  src = pkgs.fetchFromGitHub {
    owner = "JoseExposito";
    repo = "touche";
    rev = "2.0.11";
    hash = "sha256-/6qDCFNUyBY4+mATjYhiCVBI5yvZpyBc9O91+02nO0Y=";
  };

  npmDepsHash = "sha256-vqhpmj/6VkgsKWt0FoZ7AJ73ChP7O8IO4OO0yE/Xcs4=";
  nativeBuildInputs = with pkgs; [
    meson
    gjs
    gettext
    appstream-glib
    glib
    gobject-introspection
    gtk4
    pkg-config
    cmake
    ninja
    python3
    desktop-file-utils
  ];
  buildInputs = with pkgs; [
    xorg.libX11
  ];
}
```

[logs.txt](https://github.com/NixOS/nixpkgs/files/13777232/logs.txt)


I'll stop my attempts here. C++ desperately needs dependency management.
