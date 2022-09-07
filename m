From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/74] Fix broken CMake-generated pkg-config files
Date: Wed, 07 Sep 2022 23:50:37 +0000
Message-ID: <181875.rc965387871@nixpkgs.nixlore.dev>
In-Reply-To: <181875.patch.02f6b12ab182@nixpkgs.nixlore.dev>
References: <181875@nixpkgs.nixlore.dev> <181875.patch.02f6b12ab182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181875#discussion_r965387871
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/shadowsocks-libev/default.nix b/pkgs/tools/networking/shadowsocks-libev/default.nix
> @@ -25,6 +25,26 @@ stdenv.mkDerivation rec {
> [...]
> +      --replace '$'{prefix}/@CMAKE_INSTALL_BINDIR@ @CMAKE_INSTALL_FULL_BINDIR@ \
> +      --replace '$'{exec_prefix}/@CMAKE_INSTALL_FULL_LIBDIR@ @CMAKE_INSTALL_FULL_LIBDIR@ \
> +      --replace '$'{prefix}/@CMAKE_INSTALL_INCLUDEDIR@ @CMAKE_INSTALL_FULL_INCLUDEDIR@ \
> +      --replace '$'{prefix}/@CMAKE_INSTALL_DATAROOTDIR@ @CMAKE_INSTALL_FULL_DATAROOTDIR@ \
> +      --replace '$'{prefix}/@CMAKE_INSTALL_MANDIR@ @CMAKE_INSTALL_FULL_MANDIR@
> +
> +    # https://github.com/dcreager/libcork/issues/173 but needs a different patch (yay vendoring)
> +    substituteInPlace libcork/src/libcork.pc.in \

Why would pc file of a vendored library be relevant?
