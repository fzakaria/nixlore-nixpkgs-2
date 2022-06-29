From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/99] Fix broken CMake-generated pkg-config files
Date: Wed, 29 Jun 2022 17:25:01 +0000
Message-ID: <172150.rc910225891@nixpkgs.nixlore.dev>
In-Reply-To: <172150.rc877011611@nixpkgs.nixlore.dev>
References: <172150@nixpkgs.nixlore.dev> <172150.rc877011611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172150#discussion_r910225891
X-GitHub-Login: Artturin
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

> > (For this package specifically the fix is already committed and upstream promised a release soon so I’ll try and wait for that.)
> 
> More than one month after a new upstream release has been published, nobody has bothered to upgrade the [NixOS package](https://repology.org/project/drumstick/versions), neither @alexshpilkin has updated his patch. cc: @dotlambda: this is why I think that flathub/flatpak and friends are fixing a fundamental flaw of conventional Linux packaging.

if you use some package which does not have a maintainer then i recommend adding yourself as a maintainer for it and submitting a pr updating it, that is the best thing you can do.
