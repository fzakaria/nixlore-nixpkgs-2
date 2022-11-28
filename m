From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.kaldi-active-grammar: fix build
Date: Mon, 28 Nov 2022 23:33:29 +0000
Message-ID: <203485.rc1034157257@nixpkgs.nixlore.dev>
In-Reply-To: <203485.rc1034006837@nixpkgs.nixlore.dev>
References: <203485@nixpkgs.nixlore.dev> <203485.rc1034006837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203485#discussion_r1034157257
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

Adding

```
    substituteInPlace src/matrix/cblas-wrappers.h \
      --replace stptri_ LAPACK_stptri \
      --replace dtptri_ LAPACK_dtptri \
      --replace sgetrf_ LAPACK_sgetrf \
      --replace dgetrf_ LAPACK_dgetrf \
      --replace sgetri_ LAPACK_sgetri \
      --replace dgetri_ LAPACK_dgetri \
      --replace sgesvd_ LAPACK_sgesvd \
      --replace dgesvd_ LAPACK_dgesvd \
      --replace ssptri_ LAPACK_ssptri \
      --replace dsptri_ LAPACK_dsptri \
      --replace ssptrf_ LAPACK_ssptrf \
      --replace dsptrf_ LAPACK_dsptrf
```

to `postPatch` allows it to build successfully with 0.3.21
