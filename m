From: "m-bdf" <m-bdf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zrythm: 1.0.0-beta.4.9.1 -> 1.0.0-beta.4.12.5
Date: Tue, 12 Dec 2023 19:57:14 +0000
Message-ID: <253765.c1852713305@nixpkgs.nixlore.dev>
In-Reply-To: <253765@nixpkgs.nixlore.dev>
References: <253765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253765#issuecomment-1852713305
X-GitHub-Login: m-bdf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GTK 4.13 still isn't in nixpkgs, see https://github.com/NixOS/nixpkgs/issues/258634#issuecomment-1744396352.

I'm currently using this to build zrythm 1.0.0-beta.6.0.26 with GTK 4.13.4:

```nix
{ lib, pkgs, ... }:

let
  gtk4 = pkgs.gtk4.overrideAttrs (oldAttrs: rec {
    version = "4.13.4";
  
    src = pkgs.fetchurl {
      url = "mirror://gnome/sources/gtk/${lib.versions.majorMinor version}/gtk-${version}.tar.xz";
      sha256 = "sxx1EQI6LOClFEs7a3IiH+tWPiO+Fk7N3Uh8qFm5xA8=";
    };
  
    patches = [];
  
    buildInputs = oldAttrs.buildInputs ++ [ pkgs.libdrm ];
  });
in

(pkgs.zrythm.override { inherit gtk4; }).overrideAttrs (oldAttrs: rec {
  version = "1.0.0-beta.6.0.26";

  src = pkgs.fetchFromGitLab {
    domain = "gitlab.zrythm.org";
    owner = "zrythm";
    repo = "zrythm";
    rev = "v${version}";
    hash = "sha256-9bmnrBwu91yUXIwfe5q8c/H9YUpyvJnBR+5OQPSlB3s=";
  };

  buildInputs = oldAttrs.buildInputs ++ [ pkgs.soxr pkgs.yyjson ];
})
```
