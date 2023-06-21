From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prusa-slicer: 2.5.2 -> 2.6.0
Date: Wed, 21 Jun 2023 10:16:45 +0000
Message-ID: <238921.rc1236753893@nixpkgs.nixlore.dev>
In-Reply-To: <238921.patch.0e724ac89f3d@nixpkgs.nixlore.dev>
References: <238921@nixpkgs.nixlore.dev> <238921.patch.0e724ac89f3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238921#discussion_r1236753893
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/prusa-slicer/default.nix b/pkgs/applications/misc/prusa-slicer/default.nix
> @@ -26,28 +29,50 @@
> [...]
> +
> +    nativeBuildInputs = [
> +      cmake
> +    ];
> +  };
> +  openvdb_tbb_2021_8 = openvdb.overrideAttrs (old: rec {
> +    buildInputs = [ openexr boost tbb_2021_8 jemalloc c-blosc ilmbase ];
> +  });

I get inlining the `wxGTK-prusa` package, but if you need to package a library, why not in `pkgs/development/libraries`? This also lacks `meta`.
