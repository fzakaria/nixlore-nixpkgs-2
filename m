From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] alembic: Fix install destinations
Date: Fri, 17 Feb 2023 17:17:13 +0000
Message-ID: <215528.rc1110103796@nixpkgs.nixlore.dev>
In-Reply-To: <215528.patch.54e1189fbc2d@nixpkgs.nixlore.dev>
References: <215528@nixpkgs.nixlore.dev> <215528.patch.54e1189fbc2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215528#discussion_r1110103796
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/alembic/default.nix b/pkgs/development/libraries/alembic/default.nix
> @@ -12,26 +12,50 @@ stdenv.mkDerivation rec
> [...]
> -    mkdir $out
> -    mkdir -p $bin/bin
> -    mkdir -p $dev/include
> -    mkdir -p $lib/lib
> -  '';
> +  # NOTE: Alembic also support imath instead of ilmbase, but some users of Alembic (e.g. Blender)
> +  # are incompatible with the imath version of Alembic
> +  buildInputs = [ openexr hdf5-threadsafe ilmbase ];

is ilmbase needed here if it's already in `propagatedBuildInputs`? from my understanding is only one needed
