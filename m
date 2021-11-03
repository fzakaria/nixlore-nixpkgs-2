From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pyscf: 1.7.6.post1 -> 2.0.1
Date: Wed, 03 Nov 2021 15:40:33 +0000
Message-ID: <144253.rc742073157@nixpkgs.nixlore.dev>
In-Reply-To: <144253.patch.21ca2dec9ffc@nixpkgs.nixlore.dev>
References: <144253@nixpkgs.nixlore.dev> <144253.patch.21ca2dec9ffc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144253#discussion_r742073157
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyscf/default.nix b/pkgs/development/python-modules/pyscf/default.nix
> @@ -1,21 +1,26 @@
> [...]
>  
> -  # Backport from the 2.0.0 alpha releases of PySCF.
> -  # H5Py > 3.3 deprecates the file modes, that PySCF sets.
> -  patches = [ ./h5py.patch ];
> +  # setup.py calls Cmake and passes the arguments in CMAKE_CONFIGURE_ARGS to cmake.
> +  nativeBuildInputs = [ cmake ];
> +  dontUseCmakeConfigure = true;
> +  CMAKE_CONFIGURE_ARGS = toString [

Current best practice that I've seen is NOT to have environment variables in the Nix module, but export this var in ``preBuild``. I think it's so that this variable doesn't leak to parts of the build process where it's not needed.
