From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vtk: unvendor some of the dependencies, fix on darwin
Date: Mon, 09 Jan 2023 03:00:10 +0000
Message-ID: <187016.rc1064256067@nixpkgs.nixlore.dev>
In-Reply-To: <187016.patch.02217b08aa3f@nixpkgs.nixlore.dev>
References: <187016@nixpkgs.nixlore.dev> <187016.patch.02217b08aa3f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187016#discussion_r1064256067
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/vtk/generic.nix b/pkgs/development/libraries/vtk/generic.nix
> @@ -65,13 +71,28 @@ in stdenv.mkDerivation rec {
> [...]
> +    "-DVTK_USE_SYSTEM_LIBPROJ=OFF" # buggy include paths
> +    "-DVTK_USE_SYSTEM_PUGIXML=OFF" # fails to detect
> +    "-DVTK_USE_SYSTEM_OGG=OFF" # undefined symbols during linking
> +    "-DVTK_USE_SYSTEM_THEORA=OFF" # undefined symbols during linking
> +    "-DVTK_USE_SYSTEM_JSONCPP=OFF" # undefined symbols during linking
>    ] ++ optionals enableQt [
>      "-D${if lib.versionOlder version "9.0" then "VTK_Group_Qt:BOOL=ON" else "VTK_GROUP_ENABLE_Qt:STRING=YES"}"
>    ] ++ optionals (enableQt && lib.versionOlder version "8.0") [

Same here.
