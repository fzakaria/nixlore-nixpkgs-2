From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.rapidfuzz: 1.9.1 -> 2.0.2
Date: Thu, 10 Feb 2022 03:55:28 +0000
Message-ID: <158881.rc803281091@nixpkgs.nixlore.dev>
In-Reply-To: <158881.patch.8e0af95fe009@nixpkgs.nixlore.dev>
References: <158881@nixpkgs.nixlore.dev> <158881.patch.8e0af95fe009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158881#discussion_r803281091
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rapidfuzz/default.nix b/pkgs/development/python-modules/rapidfuzz/default.nix
> @@ -2,34 +2,48 @@
> [...]
> +  nativeBuildInputs = [
> +    cmake
> +    cython
> +    scikit-build
> +  ];
> +
> +  cmakeFlags = [
> +    "-DCMAKE_MODULE_PATH=${scikit-build}/${python.sitePackages}/skbuild/resources/cmake"

Should scikit-build install these files to `$out/share/cmake`?
