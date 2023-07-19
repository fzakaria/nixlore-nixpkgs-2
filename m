From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.numpy: fix failing tests and clang 16
Date: Wed, 19 Jul 2023 13:26:27 +0000
Message-ID: <244250.rc1268074011@nixpkgs.nixlore.dev>
In-Reply-To: <244250.rc1267757254@nixpkgs.nixlore.dev>
References: <244250@nixpkgs.nixlore.dev> <244250.rc1267757254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244250#discussion_r1268074011
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/numpy/default.nix b/pkgs/development/python-modules/numpy/default.nix
> @@ -54,6 +56,23 @@ in buildPythonPackage rec {
> [...]
>      ./numpy-distutils-C++.patch
> +    # f2py.f90mod_rules generates code with invalid function pointer conversions, which are
> +    # clang 16 makes an error by default.
> +    (fetchpatch {
> +      url = "https://github.com/numpy/numpy/commit/609fee4324f3521d81a3454f5fcc33abb0d3761e.patch";
> +      hash = "sha256-6Dbmf/RWvQJPTIjvchVaywHGcKCsgap/0wAp5WswuCo=";
> +    })
> +  ] ++ lib.optionals (lib.versionOlder version "1.25") [

I can make this patch apply unconditionally. It can be dropped with the derivation is updated to numpy 1.25.
