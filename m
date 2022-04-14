From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages.levenshtein: fix 0.18.1 build
Date: Thu, 14 Apr 2022 05:32:22 +0000
Message-ID: <168547.rc850096136@nixpkgs.nixlore.dev>
In-Reply-To: <168547.patch.7ad5fe3d4346@nixpkgs.nixlore.dev>
References: <168547@nixpkgs.nixlore.dev> <168547.patch.7ad5fe3d4346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168547#discussion_r850096136
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/levenshtein/default.nix b/pkgs/development/python-modules/levenshtein/default.nix
> @@ -2,29 +2,52 @@
> [...]
> +
> +    substituteInPlace pyproject.toml \
> +      --replace "Cython==3.0.0a10" "Cython>=0.29.0"
>    '';
> 
> +  nativeBuildInputs = [
> +    cmake
> +    ninja

can be patched out or just left out if you use `format = "setuptools"`
