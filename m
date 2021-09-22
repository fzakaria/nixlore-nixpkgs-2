From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libbfd: add libintl dependency for darwin.
Date: Wed, 22 Sep 2021 07:08:16 +0000
Message-ID: <138545.rc713650729@nixpkgs.nixlore.dev>
In-Reply-To: <138545.rc713511521@nixpkgs.nixlore.dev>
References: <138545@nixpkgs.nixlore.dev> <138545.rc713511521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138545#discussion_r713650729
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libbfd/default.nix b/pkgs/development/libraries/libbfd/default.nix
> @@ -32,7 +32,7 @@ stdenv.mkDerivation {
>  
>    strictDeps = true;
>    nativeBuildInputs = [ autoreconfHook bison ];
> -  buildInputs = [ libiberty zlib.dev ];
> +  buildInputs = [ libiberty zlib ] ++ lib.optionals stdenv.isDarwin [ gettext ];

Oh, in that case... shouldn't we amend the `libintl` definition?  (regardless of this particular case)  EDIT: ah, you probably meant that this only happens for libbfd.
