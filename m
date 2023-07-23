From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnutar: pull missing `libintl` dependency on Darwin
Date: Sun, 23 Jul 2023 08:37:44 +0000
Message-ID: <244996.rc1271406746@nixpkgs.nixlore.dev>
In-Reply-To: <244996.patch.e37a0e09e21d@nixpkgs.nixlore.dev>
References: <244996@nixpkgs.nixlore.dev> <244996.patch.e37a0e09e21d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244996#discussion_r1271406746
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/gnutar/default.nix b/pkgs/tools/archivers/gnutar/default.nix
> @@ -31,7 +31,12 @@ stdenv.mkDerivation rec {
> [...]
>    nativeBuildInputs = lib.optional stdenv.isDarwin autoreconfHook;
> -  buildInputs = lib.optional stdenv.isLinux acl;
> +  # Add libintl on Darwin specifically as it fails to link (or skip)
> +  # NLS on it's own:
> +  #  "_libintl_textdomain", referenced from:
> +  #    _main in tar.o
> +  #  ld: symbol(s) not found for architecture x86_64
> +  buildInputs = lib.optional stdenv.isLinux acl ++ lib.optional stdenv.isDarwin [ libintl ];

Nit: either use `optionals` or drop the brackets.
