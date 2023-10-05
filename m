From: "ivvil" <ivvil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: veyon
Date: Thu, 05 Oct 2023 08:33:38 +0000
Message-ID: <257501.c1748376708@nixpkgs.nixlore.dev>
In-Reply-To: <257501@nixpkgs.nixlore.dev>
References: <257501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/257501#issuecomment-1748376708
X-GitHub-Login: ivvil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now it gets to the compile stage, but it doesn't complete because it can't find some header files. None of this build errors occur building it normally (in arch)
I've been trying to debug the error, but I don't now enough of cmake to understand why it fails.

```
{ lib, fetchgit, fetchFromGitHub, fetchzip, cmake, stdenv, xorg, libfakekey, libjpeg, zlib, openssl, lzo, openldap, cyrus_sasl, wrapQtAppsHook, qttools, git, libsForQt5, pam, procps, libpkgconf}:

stdenv.mkDerivation rec {
  pname = "veyon";
  version = "4.8.2";

  src = fetchgit {
    url = "https://github.com/veyon/veyon.git";
    rev = "14545741d68c2c4711c16e557345626f99b63957";
    hash = "sha256-URfcMvHITKJczpANOA+c06DRqWPoPLx7UQU3TRX7rzI=";
  };

  buildInputs = [ xorg.libXext xorg.libXtst xorg.libXinerama xorg.libXcursor xorg.libXrandr xorg.libXdamage xorg.libXcomposite xorg.libXfixes libfakekey libjpeg zlib openssl lzo openldap cyrus_sasl pam procps libsForQt5.qt5.qtquickcontrols2 libpkgconf ];
  nativeBuildInputs = [ cmake wrapQtAppsHook qttools git libsForQt5.qca-qt5 ];



}

```
