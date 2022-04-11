From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libtool: fix /usr/bin/file impurity
Date: Mon, 11 Apr 2022 22:17:31 +0000
Message-ID: <166879.rc847782079@nixpkgs.nixlore.dev>
In-Reply-To: <166879.patch.2068b4c4cb2f@nixpkgs.nixlore.dev>
References: <166879@nixpkgs.nixlore.dev> <166879.patch.2068b4c4cb2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166879#discussion_r847782079
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libidn2/default.nix b/pkgs/development/libraries/libidn2/default.nix
> @@ -20,9 +22,15 @@ stdenv.mkDerivation rec {
> [...]
> +  GTKDOCIZE = if stdenv.hostPlatform != stdenv.buildPlatform then "echo" else null;
> +
>    # The above patch causes the documentation to be regenerated, so the
>    # documentation tools are required.
> -  nativeBuildInputs = optionals stdenv.isDarwin [ help2man texinfo ];
> +  nativeBuildInputs = optionals stdenv.isDarwin [ help2man texinfo ]
> +  # libidn2's Makefile "helpfully" forces an autoreconf if it notices changes to the ./configure script
> +  ++ lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [ autoreconfHook buildPackages.pkgconfig];

That is pretty standard across many projects. Also pkgconfig should be pkg-config.
