From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mvapich: init at 2.3.6
Date: Tue, 01 Jun 2021 18:21:26 +0000
Message-ID: <125267.rc643380523@nixpkgs.nixlore.dev>
In-Reply-To: <125267.patch.3ecfccd223b1@nixpkgs.nixlore.dev>
References: <125267@nixpkgs.nixlore.dev> <125267.patch.3ecfccd223b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125267#discussion_r643380523
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mvapich/default.nix b/pkgs/development/libraries/mvapich/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +      echo "fix rpath: $entry"
> +      patchelf --set-rpath "$out/lib" $entry
> +    done
> +
> +    # Ensure the default compilers are the ones mvapich was built with
> +    sed -i 's:CC="gcc":CC=${stdenv.cc}/bin/gcc:' $out/bin/mpicc
> +    sed -i 's:CXX="g++":CXX=${stdenv.cc}/bin/g++:' $out/bin/mpicxx
> +    sed -i 's:FC="gfortran":FC=${gfortran}/bin/gfortran:' $out/bin/mpifort

Please use substituteInPlace.
