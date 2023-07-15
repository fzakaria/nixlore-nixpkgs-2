From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3.pkgs.scipy: 1.10.1 -> 1.11.1 & more
Date: Sat, 15 Jul 2023 08:40:31 +0000
Message-ID: <239969.rc1264361535@nixpkgs.nixlore.dev>
In-Reply-To: <239969.rc1263919698@nixpkgs.nixlore.dev>
References: <239969@nixpkgs.nixlore.dev> <239969.rc1263919698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239969#discussion_r1264361535
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scipy/default.nix b/pkgs/development/python-modules/scipy/default.nix
> @@ -17,31 +23,72 @@
> [...]
> +      sha256 = hash;
> +    }
> +  ) datasetsHashes;
> +  # Additional cross compilation related properties that scipy reads in scipy/meson.build
> +  crossFileScipy = writeText "cross-file-scipy.conf" ''
> +    [properties]
> +    numpy-include-dir = '${numpy}/${python.sitePackages}/numpy/core/include'
> +    pybind11-include-dir = '${pybind11}/${python.sitePackages}/pybind11/include'

> I'll just note here that the `pybind11` include path is no longer needed/used (since scipy 1.11.0 and [scipy/scipy@a0f9811](https://github.com/scipy/scipy/commit/a0f981102d6b5eca5d3dc528b0070e2ea3d84f69)).

Thanks! Fixed.
