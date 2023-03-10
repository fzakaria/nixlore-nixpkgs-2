From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] alembic: Fix install destinations
Date: Fri, 10 Mar 2023 10:53:10 +0000
Message-ID: <215528.rc1132228445@nixpkgs.nixlore.dev>
In-Reply-To: <215528.rc1110103796@nixpkgs.nixlore.dev>
References: <215528@nixpkgs.nixlore.dev> <215528.rc1110103796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215528#discussion_r1132228445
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

>* Add missing direct dependency ilmbase:
  Previously it was only picked up indirectly, resulting in CMake
  configuration warnings

i see
