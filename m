From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exiv2: Patch cmake files to correctly locate libs
Date: Mon, 10 Aug 2020 22:58:30 +0000
Message-ID: <95112.rc468231040@nixpkgs.nixlore.dev>
In-Reply-To: <95112.patch.b05b35426848@nixpkgs.nixlore.dev>
References: <95112@nixpkgs.nixlore.dev> <95112.patch.b05b35426848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95112#discussion_r468231040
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

Huh? Should not this file be in `dev` output?
