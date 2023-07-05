From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.numpy: run tests correct so that actually fail the build
Date: Wed, 05 Jul 2023 22:20:01 +0000
Message-ID: <240409.rc1253710995@nixpkgs.nixlore.dev>
In-Reply-To: <240409.patch.3d1f881267ec@nixpkgs.nixlore.dev>
References: <240409@nixpkgs.nixlore.dev> <240409.patch.3d1f881267ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240409#discussion_r1253710995
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/numpy/default.nix b/pkgs/development/python-modules/numpy/default.nix
> @@ -56,6 +56,13 @@ in buildPythonPackage rec {
>      ./numpy-distutils-C++.patch
>    ];
>  
> +  postPatch = ''
> +    # fails with multiple errors:

```suggestion
    # fails with multiple errors because we are not using the pinned setuptools version
    # see https://github.com/numpy/numpy/blob/v1.25.0/pyproject.toml#L7
```
