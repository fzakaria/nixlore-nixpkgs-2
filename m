From: "pedrolcl" <pedrolcl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/99] Fix broken CMake-generated pkg-config files
Date: Wed, 29 Jun 2022 18:28:37 +0000
Message-ID: <172150.rc910278133@nixpkgs.nixlore.dev>
In-Reply-To: <172150.rc877011611@nixpkgs.nixlore.dev>
References: <172150@nixpkgs.nixlore.dev> <172150.rc877011611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172150#discussion_r910278133
X-GitHub-Login: pedrolcl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/drumstick/default.nix b/pkgs/development/libraries/drumstick/default.nix
> @@ -18,6 +18,20 @@ stdenv.mkDerivation rec {
> [...]
> +      --replace '$'{prefix}/@CMAKE_INSTALL_LIBDIR@ @CMAKE_INSTALL_FULL_LIBDIR@ \
> +      --replace '$'{prefix}/@CMAKE_INSTALL_INCLUDEDIR@ @CMAKE_INSTALL_FULL_INCLUDEDIR@
> +    substituteInPlace drumstick-rt.pc.in \
> +      --replace '$'{prefix}/@CMAKE_INSTALL_LIBDIR@ @CMAKE_INSTALL_FULL_LIBDIR@ \
> +      --replace '$'{prefix}/@CMAKE_INSTALL_INCLUDEDIR@ @CMAKE_INSTALL_FULL_INCLUDEDIR@
> +    substituteInPlace drumstick-widgets.pc.in \
> +      --replace '$'{prefix}/@CMAKE_INSTALL_LIBDIR@ @CMAKE_INSTALL_FULL_LIBDIR@ \
> +      --replace '$'{prefix}/@CMAKE_INSTALL_INCLUDEDIR@ @CMAKE_INSTALL_FULL_INCLUDEDIR@

> #179594

When I saw that NixOS was patching my library sources, I've [included another fix](https://github.com/pedrolcl/drumstick/commit/76da86e20f83a4216a065c3213397a820f8efba1) in the release 2.6.1

I don't know if the new version with the old patch that is still being applied works, but any way you are risking that the patch don't apply in a future release.
