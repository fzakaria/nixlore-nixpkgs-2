From: "callahad" <callahad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exiv2: Patch cmake files to correctly locate libs
Date: Tue, 11 Aug 2020 23:27:13 +0000
Message-ID: <95112.rc468919829@nixpkgs.nixlore.dev>
In-Reply-To: <95112.rc468231040@nixpkgs.nixlore.dev>
References: <95112@nixpkgs.nixlore.dev> <95112.rc468231040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95112#discussion_r468919829
X-GitHub-Login: callahad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/exiv2/default.nix b/pkgs/development/libraries/exiv2/default.nix
> @@ -106,6 +106,10 @@ stdenv.mkDerivation rec {
>        rm *
>        mv .exiv2 exiv2
>      )
> +
> +    # Tell cmake to look in the default output to find exiv2's .so and .a files
> +    substituteInPlace $out/lib/cmake/exiv2/exiv2Config-release.cmake \

Oh, right! Attempting to do that (`substituteInPlace $dev/lib/cmake/...`) gives me an error that `file '/nix/store/...-exiv2-0.27.2-dev/lib/cmake/exiv2/exiv2Config-release.cmake' does not exist`. Seems like that tree is still inside `$out` during `postInstall`? (I'm not entirely sure how multiple output packages work, and skimming the nixpkgs manual isn't clarifying it for me.)
