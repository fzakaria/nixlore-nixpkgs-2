From: "kknives" <kknives@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] librealsense: Fix bad include directory in cmake
Date: Tue, 20 Jun 2023 05:03:56 +0000
Message-ID: <238621.rc1234739032@nixpkgs.nixlore.dev>
In-Reply-To: <238621.rc1234681094@nixpkgs.nixlore.dev>
References: <238621@nixpkgs.nixlore.dev> <238621.rc1234681094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238621#discussion_r1234739032
X-GitHub-Login: kknives
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/librealsense/default.nix b/pkgs/development/libraries/librealsense/default.nix
> @@ -78,7 +78,10 @@ stdenv.mkDerivation rec {
>    # script does not do this, and it's questionable if intel knows it should be
>    # done
>    # ( https://github.com/IntelRealSense/meta-intel-realsense/issues/20 )
> -  postInstall = lib.optionalString enablePython  ''
> +  postInstall = ''
> +    substituteInPlace $out/lib/cmake/realsense2/realsense2Targets.cmake \
> +    --replace "\''${_IMPORT_PREFIX}/include" "$dev/include"

The cmake files are moved to the dev output, however, the `_IMPORT_PREFIX` is set to $out/include:
```zsh
$ grep IMPORT_PREFIX /nix/store/im4q79iymcm0f8nki4vyqw1wb4brnzh6-librealsense-2.45.0-dev/lib/cmake/realsense2/realsense2Targets.cmake

set(_IMPORT_PREFIX "/nix/store/yv2838a3hfqd52qvpj1lrsk50h6q7svs-librealsense-2.45.0")
  INTERFACE_INCLUDE_DIRECTORIES "${_IMPORT_PREFIX}/include"
set(_IMPORT_PREFIX)
```
and $out/include does not exist
