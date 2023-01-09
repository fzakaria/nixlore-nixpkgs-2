From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vtk: unvendor some of the dependencies, fix on darwin
Date: Mon, 09 Jan 2023 02:59:48 +0000
Message-ID: <187016.rc1064255982@nixpkgs.nixlore.dev>
In-Reply-To: <187016.patch.02217b08aa3f@nixpkgs.nixlore.dev>
References: <187016@nixpkgs.nixlore.dev> <187016.patch.02217b08aa3f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187016#discussion_r1064255982
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/vtk/generic.nix b/pkgs/development/libraries/vtk/generic.nix
> @@ -65,13 +71,28 @@ in stdenv.mkDerivation rec {
> [...]
>      "-DCMAKE_INSTALL_LIBDIR=lib"
>      "-DCMAKE_INSTALL_INCLUDEDIR=include"
>      "-DCMAKE_INSTALL_BINDIR=bin"
>      "-DVTK_VERSIONED_INSTALL=OFF"
> +    "-DVTK_MODULE_USE_EXTERNAL_VTK_exprtk=OFF"
> +    "-DVTK_MODULE_USE_EXTERNAL_VTK_cgns=OFF"
> +    "-DVTK_MODULE_USE_EXTERNAL_VTK_ioss=OFF"
> +  ] ++ optionals (lib.versionOlder version "8.0") [

VTK 7 has been dropped so this conditional isn't needed any longer.
