From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.rdkit: init at 2020.09.3
Date: Wed, 23 Dec 2020 17:20:44 +0000
Message-ID: <107268.rc548064154@nixpkgs.nixlore.dev>
In-Reply-To: <107268.rc548031816@nixpkgs.nixlore.dev>
References: <107268@nixpkgs.nixlore.dev> <107268.rc548031816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107268#discussion_r548064154
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rdkit/default.nix b/pkgs/development/python-modules/rdkit/default.nix
> @@ -0,0 +1,139 @@
> [...]
> +    substituteInPlace External/YAeHMOP/CMakeLists.txt --replace \
> +      'GIT_TAG master' \
> +      'DOWNLOAD_COMMAND true'
> +
> +    # Since we can't expand with bash in cmakeFlags
> +    cmakeFlags="$cmakeFlags -DPYTHON_INCLUDE_DIR=$(realpath ${python}/include/python*)"
> +    cmakeFlags="$cmakeFlags -DPYTHON_NUMPY_INCLUDE_PATH=$(${python}/bin/python -c 'import numpy; print(numpy.get_include())')"
> +    cmakeFlags="$cmakeFlags -DFREESASA_DIR=$(realpath External/FreeSASA/freesasa)"

Can't use $src since that doesn't contain the external modules, but I pushed a different solution.
