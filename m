From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.kaldi-active-grammar: fix build
Date: Mon, 28 Nov 2022 22:57:48 +0000
Message-ID: <203485.rc1034135294@nixpkgs.nixlore.dev>
In-Reply-To: <203485.rc1034006837@nixpkgs.nixlore.dev>
References: <203485@nixpkgs.nixlore.dev> <203485.rc1034006837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203485#discussion_r1034135294
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/kaldi-active-grammar/fork.nix b/pkgs/development/python-modules/kaldi-active-grammar/fork.nix
> @@ -13,15 +13,33 @@
> [...]
>      };
>      buildInputs = [ zlib ];
> -  }); in
> +  });
> +
> +  # commit f07a0615ea82351bbddc0799364774cb350ff759 "openblas: 0.3.20 -> 0.3.21"
> +  # ... breaks header compatibility with the outdated kaldi-active-grammar tree.
> +  old-openblas = openblas.overrideAttrs (prev: rec {

Took a bit of digging but revealed opencv having similar issues:

```
  * Use LAPACK_xxxx to transparently (via predefined lapack macros) deal with pre and post 3.9.1 versions.
  * LAPACK 3.9.1 introduces LAPACK_FORTRAN_STRLEN_END and modifies (through preprocessing) the declarations of the following functions used in opencv
  *        sposv_, dposv_, spotrf_, dpotrf_, sgesdd_, dgesdd_, sgels_, dgels_
  * which end up with an extra parameter.
  * So we also need to preprocess the function calls in opencv coding by prefixing them with LAPACK_.
  * The good news is the preprocessing works fine whatever netlib's LAPACK version.
```

https://github.com/opencv/opencv/blob/9777fbacf6799512551b937362249aa24ca07ce2/cmake/OpenCVFindLAPACK.cmake#L59
