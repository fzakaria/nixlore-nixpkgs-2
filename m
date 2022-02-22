From: "Leixb" <Leixb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustdesk: init at 1.1.8
Date: Tue, 22 Feb 2022 21:00:39 +0000
Message-ID: <160782.rc812353350@nixpkgs.nixlore.dev>
In-Reply-To: <160782.rc812098096@nixpkgs.nixlore.dev>
References: <160782@nixpkgs.nixlore.dev> <160782.rc812098096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160782#discussion_r812353350
X-GitHub-Login: Leixb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libyuv/default.nix b/pkgs/development/libraries/libyuv/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +, fetchgit
> +, cmake
> +, libjpeg
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "libyuv";
> +  version = "1787";

> Does this version change upon every git commit to the stable branch? If not, i think using the `unstable-<date>` format is prefered.
>
> If it does, a link to where the version can be found would be nice i think

The version is defined in: [include/libyuv/version.h](https://chromium.googlesource.com/libyuv/libyuv.git/+/refs/heads/stable/include/libyuv/version.h).

I should be different in each stable release. The `CM_linux_packages.cmake` used to create the `.deb` and `.rpm` packages uses it to determine the version. Should I add a comment with the link above?
```cmake
# determine the version number from the #define in libyuv/version.h
EXECUTE_PROCESS (
    COMMAND grep --perl-regex --only-matching "(?<=LIBYUV_VERSION )[0-9]+" include/libyuv/version.h
    WORKING_DIRECTORY ${PROJECT_SOURCE_DIR}
    OUTPUT_VARIABLE YUV_VERSION_NUMBER
    OUTPUT_STRIP_TRAILING_WHITESPACE )
SET ( YUV_VER_MAJOR 0 )
SET ( YUV_VER_MINOR 0 )
SET ( YUV_VER_PATCH ${YUV_VERSION_NUMBER} )
SET ( YUV_VERSION ${YUV_VER_MAJOR}.${YUV_VER_MINOR}.${YUV_VER_PATCH} )
MESSAGE ( "Building ver.: ${YUV_VERSION}" )
```
