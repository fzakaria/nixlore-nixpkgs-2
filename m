From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.xtensor-python: 0.25.1 -> 0.26.1
Date: Fri, 25 Aug 2023 08:35:07 +0000
Message-ID: <225904.rc1305367693@nixpkgs.nixlore.dev>
In-Reply-To: <225904.patch.68c60efed21c@nixpkgs.nixlore.dev>
References: <225904@nixpkgs.nixlore.dev> <225904.patch.68c60efed21c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225904#discussion_r1305367693
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/xtensor-python/default.nix b/pkgs/development/python-modules/xtensor-python/default.nix
> @@ -10,26 +10,37 @@
> [...]
>    };
>  
>    nativeBuildInputs = [ cmake pybind11 ];
> +  checkInputs = [ gtest ]; # find_package fails if we use nativeCheckInputs
> +  nativeCheckInputs = [ gtest ];
> +
> +  cmakeFlags = [
> +    "-DBUILD_TESTS=ON"

Same here.
