From: "kknives" <kknives@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] librealsense: Fix bad include directory in cmake
Date: Tue, 20 Jun 2023 20:10:47 +0000
Message-ID: <238621.rc1235778156@nixpkgs.nixlore.dev>
In-Reply-To: <238621.rc1234681094@nixpkgs.nixlore.dev>
References: <238621@nixpkgs.nixlore.dev> <238621.rc1234681094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238621#discussion_r1235778156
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

Their tracking camera line got discontinued, but they still support librealsense for the stereo cameras. The latest release was just 2 weeks ago. 
Even if the PR doesn't get merged, I just wanted to put the fix out there for anyone using librealsense with Nix.
imo Nix makes using dependency heavy libraries like this one a breeze, so thanks for all your work! 😀
