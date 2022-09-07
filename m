From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/74] Fix broken CMake-generated pkg-config files
Date: Wed, 07 Sep 2022 18:49:57 +0000
Message-ID: <181875.rc965171106@nixpkgs.nixlore.dev>
In-Reply-To: <181875.rc943952528@nixpkgs.nixlore.dev>
References: <181875@nixpkgs.nixlore.dev> <181875.rc943952528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181875#discussion_r965171106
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

changed to passing multiple filenames https://github.com/NixOS/nixpkgs/pull/179603
