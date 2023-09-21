From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencv3,opencv4: disable some unnecessary vendoring on Darwin
Date: Thu, 21 Sep 2023 22:58:40 +0000
Message-ID: <256444.rc1333676556@nixpkgs.nixlore.dev>
In-Reply-To: <256444.rc1333675671@nixpkgs.nixlore.dev>
References: <256444@nixpkgs.nixlore.dev> <256444.rc1333675671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256444#discussion_r1333676556
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/opencv/4.x.nix b/pkgs/development/libraries/opencv/4.x.nix
> @@ -424,6 +424,17 @@ stdenv.mkDerivation {
>    ] ++ lib.optionals stdenv.isDarwin [
>      "-DWITH_OPENCL=OFF"
>      "-DWITH_LAPACK=OFF"
> +
> +    # Disable unnecessary vendoring that's enabled by default only for Darwin.
> +    # Note that the opencvFlag feature flags listed above still take
> +    # precedence, so we can safely list everything here.
> +    "-DBUILD_ZLIB=ON"

Thanks for catching that, I did indeed flip all the logic :) oops!

To my defense, I have 0 access to a Darwin host to test this :(
