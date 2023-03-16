From: "GabrielDougherty" <GabrielDougherty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsvm: 3.25 -> 3.31
Date: Thu, 16 Mar 2023 03:17:48 +0000
Message-ID: <221325.rc1138041182@nixpkgs.nixlore.dev>
In-Reply-To: <221325.patch.ee71bbc2f7ee@nixpkgs.nixlore.dev>
References: <221325@nixpkgs.nixlore.dev> <221325.patch.ee71bbc2f7ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221325#discussion_r1138041182
X-GitHub-Login: GabrielDougherty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libsvm/default.nix b/pkgs/development/libraries/libsvm/default.nix
> @@ -1,33 +1,46 @@
> [...]
> -    mkdir $out/include/libsvm
> -    ln -s $out/include/svm.h $out/include/libsvm/svm.h
> -  '';
> -
> -  postFixup = lib.optionalString stdenv.isDarwin ''
> -    install_name_tool -id libsvm.2.dylib $out/lib/libsvm.2.dylib;
> -  '';
> +  patches = lib.optional withOpenMP [ ./openmp.patch ];

SAGA disables OpenMP for Darwin:

```
pkgs/applications/gis/saga/default.nix:77:    "-DOpenMP_SUPPORT=${if stdenv.isDarwin then "OFF" else "ON"}"
```

some other packages do, too. I figure OpenMP must not be building on Darwin currently. Let's conditionally disable it:

```suggestion
  patches = lib.optional (!stdenv.isDarwin && withOpenMP) [ ./openmp.patch ];
```
