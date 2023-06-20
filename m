From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] librealsense: Fix bad include directory in cmake
Date: Tue, 20 Jun 2023 03:01:39 +0000
Message-ID: <238621.rc1234681094@nixpkgs.nixlore.dev>
In-Reply-To: <238621.patch.85b87c5cc408@nixpkgs.nixlore.dev>
References: <238621@nixpkgs.nixlore.dev> <238621.patch.85b87c5cc408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238621#discussion_r1234681094
X-GitHub-Login: NickCao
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

Why weren't the cmake files automatically moved to the dev output?

https://github.com/NixOS/nixpkgs/blob/1e08d91dfa9facdade906a99f52b4bcf9ac84c92/pkgs/build-support/setup-hooks/multiple-outputs.sh#L172
