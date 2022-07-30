From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dealii: init at 9.4.0
Date: Sat, 30 Jul 2022 13:51:57 +0000
Message-ID: <181948.rc933809129@nixpkgs.nixlore.dev>
In-Reply-To: <181948.patch.23b79b96674a@nixpkgs.nixlore.dev>
References: <181948@nixpkgs.nixlore.dev> <181948.patch.23b79b96674a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181948#discussion_r933809129
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/dealii/default.nix b/pkgs/development/libraries/science/math/dealii/default.nix
> @@ -0,0 +1,183 @@
> [...]
> +      "-DDEAL_II_WITH_GSL=ON" "-DGSL_DIR=${gsl}"
> +      "-DDEAL_II_WITH_SCALAPACK=ON" "-DSCALAPACK_DIR=${scalapack}"
> +      "-DDEAL_II_WITH_SYMENGINE=ON" "-DSYMENGINE_DIR=${symengine}"
> +      "-DDEAL_II_WITH_UMFPACK=ON" "-DUMFPACK_DIR=${suitesparse}"
> +    ];
> +
> +  postPatch = ''
> +    for s in /build/source/doc/doxygen/scripts/*; do

postPatch goes right after src. Also you can point patchshebangs to a directory.
