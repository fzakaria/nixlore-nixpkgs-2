From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] simgrid: 3.28 -> 3.29 + python + clean
Date: Mon, 11 Oct 2021 15:27:19 +0000
Message-ID: <141040.rc726218613@nixpkgs.nixlore.dev>
In-Reply-To: <141040.patch.02c1160b7056@nixpkgs.nixlore.dev>
References: <141040@nixpkgs.nixlore.dev> <141040.patch.02c1160b7056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141040#discussion_r726218613
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/simgrid/default.nix b/pkgs/applications/science/misc/simgrid/default.nix
> @@ -104,6 +86,24 @@ stdenv.mkDerivation rec {
> [...]
> +    # having a specific bin output would be cleaner but it does not work currently (circular references)
> +    rm -rf $out/bin
> +  '' + lib.optionalString buildPythonBindings ''
> +    # manually install the python binding if requested.
> +    # library output file is expected to be formatted as simgrid.cpython-XY-.*.so
> +    # where X is python version major and Y python version minor.
> +    PYTHON_VERSION_MAJOR=$(ls lib/simgrid.cpython*.so | sed -E 'sWlib/simgrid\.cpython-([[:digit:]])([[:digit:]])-.*W\1W')
> +    PYTHON_VERSION_MINOR=$(ls lib/simgrid.cpython*.so | sed -E 'sWlib/simgrid\.cpython-([[:digit:]])([[:digit:]])-.*W\2W')

Why no use ``lib.versions.majorMinor python3.version``?
