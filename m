From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exiv2: Patch cmake files to correctly locate libs
Date: Wed, 12 Aug 2020 02:28:06 +0000
Message-ID: <95112.rc468968748@nixpkgs.nixlore.dev>
In-Reply-To: <95112.rc468231040@nixpkgs.nixlore.dev>
References: <95112@nixpkgs.nixlore.dev> <95112.rc468231040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95112#discussion_r468968748
X-GitHub-Login: jtojnar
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

Should be fine. Could you include a link to https://github.com/NixOS/nixpkgs/issues/95232 in the comment, though?
