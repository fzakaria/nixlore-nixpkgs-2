From: "eli-schwartz" <eli-schwartz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] WIP: python3Packages.scipy: allow overriding BLAS
Date: Sun, 07 May 2023 14:56:21 +0000
Message-ID: <230131.rc1186867634@nixpkgs.nixlore.dev>
In-Reply-To: <230131.rc1186263678@nixpkgs.nixlore.dev>
References: <230131@nixpkgs.nixlore.dev> <230131.rc1186263678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230131#discussion_r1186867634
X-GitHub-Login: eli-schwartz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scipy/default.nix b/pkgs/development/python-modules/scipy/default.nix
> @@ -82,7 +90,17 @@ buildPythonPackage rec {
>      blas = numpy.blas;
>    };
>  
> -  setupPyBuildFlags = [ "--fcompiler='gnu95'" ];
> +  pypaBuildFlags = [
> +    # Current release pins pybind11's patch version and ours is newer.
> +    # Consider restoring build-time dependency check later
> +    "--skip-dependency-check"

https://github.com/scipy/scipy/pull/17696

"abundance of caution", huh.
