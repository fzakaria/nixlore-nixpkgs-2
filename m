From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.numpy: fix failing tests and clang 16
Date: Wed, 19 Jul 2023 01:32:42 +0000
Message-ID: <244250.rc1267440656@nixpkgs.nixlore.dev>
In-Reply-To: <244250.rc1267434907@nixpkgs.nixlore.dev>
References: <244250@nixpkgs.nixlore.dev> <244250.rc1267434907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244250#discussion_r1267440656
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/numpy/default.nix b/pkgs/development/python-modules/numpy/default.nix
> @@ -54,6 +56,23 @@ in buildPythonPackage rec {
>      # Patching of numpy.distutils is needed to prevent it from undoing the
>      # patch to distutils.
>      ./numpy-distutils-C++.patch
> +    # f2py.f90mod_rules generates code with invalid function pointer conversions, which are
> +    # clang 16 makes an error by default.
> +    (fetchpatch {
> +      url = "https://github.com/numpy/numpy/pull/24212.patch";

I switched it to use the commit link.
