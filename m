From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsvm: 3.25 -> 3.31
Date: Mon, 20 Mar 2023 19:22:57 +0000
Message-ID: <221325.rc1142585107@nixpkgs.nixlore.dev>
In-Reply-To: <221325.patch.ee71bbc2f7ee@nixpkgs.nixlore.dev>
References: <221325@nixpkgs.nixlore.dev> <221325.patch.ee71bbc2f7ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221325#discussion_r1142585107
X-GitHub-Login: wegank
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
> +  patches = lib.optional (!stdenv.isDarwin && withOpenMP) [ ./openmp.patch ];

```suggestion
  patches = lib.optionals withOpenMP [ ./openmp.patch ];
```

Then, add `llvmPackages.openmp` conditionally in `buildInputs`.
