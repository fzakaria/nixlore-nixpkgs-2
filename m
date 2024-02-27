From: "alex-fu27" <alex-fu27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: KTechlab
Date: Tue, 27 Feb 2024 20:35:55 +0000
Message-ID: <233785.c1967546916@nixpkgs.nixlore.dev>
In-Reply-To: <233785@nixpkgs.nixlore.dev>
References: <233785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/233785#issuecomment-1967546916
X-GitHub-Login: alex-fu27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just wanted to give this software a try, packaged it, then found out it doesn't suit my needs. Now, I don't want to maintain it, but if this is really important to somebody, it is easily packaged as
```nix
{ stdenv, lib, fetchurl, qt5, cmake, extra-cmake-modules, plasma5Packages }: let
  pname = "ktechlab";
  version = "0.50.0";
in stdenv.mkDerivation {
  inherit pname version;

  src = fetchurl {
    url = "mirror://sourceforge/project/${pname}/${pname}/${version}/${pname}-${version}.tar.xz";
    hash = "sha256-zw/gePivrX8yN6TgUt0srOGF05CgLxXr5gzMq8vo/f4=";
  };

  buildInputs = [ qt5.qtbase ] ++ (with plasma5Packages.kdeFrameworks; [ plasma-framework khtml kparts ktexteditor ]);
  nativeBuildInputs = [ cmake extra-cmake-modules qt5.wrapQtAppsHook ];
}
```
