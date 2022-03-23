From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.dask-yarn: init at 0.9
Date: Wed, 23 Mar 2022 04:09:02 +0000
Message-ID: <165226.rc832829794@nixpkgs.nixlore.dev>
In-Reply-To: <165226.rc832811789@nixpkgs.nixlore.dev>
References: <165226@nixpkgs.nixlore.dev> <165226.rc832811789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165226#discussion_r832829794
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/skein/skeinjar.nix b/pkgs/development/python-modules/skein/skeinjar.nix
> @@ -1,21 +1,19 @@
> [...]
> +  dontBuild = true;
>  
>    installPhase = ''
> -    # Making sure skein.jar exists skips the maven build in setup.py
> -    mv java/target/skein-*.jar $out
> +    ${unzip}/bin/unzip ${src}
> +    mv ./skein/java/skein.jar $out
>    '';

No, this is intentional. [skeinjar.nix](https://github.com/NixOS/nixpkgs/pull/165226/files#diff-6d9fd5cfe0ab3322d01a11c07142311d2199da43f77dac9ea78d95aa1e6f4dd5) is not a top level package, it's just a mkDerivation to fetch a whl from pypi and extract a file out of it. It's used in [default.nix:36](https://github.com/NixOS/nixpkgs/blob/8fc621efab8142d10632e01bcf55018831ecfa88/pkgs/development/python-modules/skein/default.nix#L36).
