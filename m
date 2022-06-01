From: "kalekseev" <kalekseev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.awscrt: fix darwin build
Date: Wed, 01 Jun 2022 06:44:42 +0000
Message-ID: <175619.rc886370169@nixpkgs.nixlore.dev>
In-Reply-To: <175619.rc886220088@nixpkgs.nixlore.dev>
References: <175619@nixpkgs.nixlore.dev> <175619.rc886220088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175619#discussion_r886370169
X-GitHub-Login: kalekseev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/awscrt/default.nix b/pkgs/development/python-modules/awscrt/default.nix
> @@ -33,6 +33,11 @@ buildPythonPackage rec {
>      "strictoverflow"
>    ];
>  
> +  postPatch = ''
> +    substituteInPlace setup.py \
> +      --replace "extra_link_args += ['-Wl,-fatal_warnings']" ""

Werror is complier flag while the error is thrown by ld, I've tried to build without Werror and it faled
```
ld: fatal warning(s) induced error (-fatal_warnings)
clang-11: error: linker command failed with exit code 1 (use -v to see invocation)
error: command '/nix/store/630b4hj9z3gj62c4fw3q7sxy1akql5l4-clang-wrapper-11.1.0/bin/clang' failed with exit code 1
```
