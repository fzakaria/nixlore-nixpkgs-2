From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CrystFEL: init at 0.10.1
Date: Fri, 26 Nov 2021 13:36:45 +0000
Message-ID: <147486.rc757502152@nixpkgs.nixlore.dev>
In-Reply-To: <147486.patch.93332c27798a@nixpkgs.nixlore.dev>
References: <147486@nixpkgs.nixlore.dev> <147486.patch.93332c27798a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147486#discussion_r757502152
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/physics/crystfel/default.nix b/pkgs/applications/science/physics/crystfel/default.nix
> @@ -0,0 +1,133 @@
> +{ lib, stdenv, fetchurl, gfortran, m4, hdf5, gsl, unzip, makeWrapper, meson, git, ninja, eigen, pkg-config, wrapGAppsHook, flex, bison, doxygen, opencl-headers, ncurses, msgpack, fftw, zeromq, ocl-icd, gtk3, gdk-pixbuf }:
> +
> +let
> +  libccp4 = stdenv.mkDerivation rec {
> +    name = "libccp4";
> +    version = "6.5.1";
> +    src = fetchurl {
> +      url = "ftp://ftp.ccp4.ac.uk/opensource/${name}-${version}.tar.gz";

```suggestion
    pname = "libccp4";
    version = "6.5.1";
    src = fetchurl {
      url = "ftp://ftp.ccp4.ac.uk/opensource/${pname}-${version}.tar.gz";
```
