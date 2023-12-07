From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_17: init
Date: Thu, 07 Dec 2023 23:49:15 +0000
Message-ID: <258614.rc1419776146@nixpkgs.nixlore.dev>
In-Reply-To: <258614.patch.d6d5c8a14e32@nixpkgs.nixlore.dev>
References: <258614@nixpkgs.nixlore.dev> <258614.patch.d6d5c8a14e32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258614#discussion_r1419776146
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/17/libcxxabi/default.nix b/pkgs/development/compilers/llvm/17/libcxxabi/default.nix
> @@ -0,0 +1,114 @@
> [...]
> +    description = "Provides C++ standard library support";
> +    longDescription = ''
> +      libc++abi is a new implementation of low level support for a standard C++ library.
> +    '';
> +    # "All of the code in libc++abi is dual licensed under the MIT license and
> +    # the UIUC License (a BSD-like license)":
> +    license = with lib.licenses; [ mit ncsa ];
> +    maintainers = llvm_meta.maintainers ++ [ lib.maintainers.vlstill ];

```suggestion
    maintainers = llvm_meta.maintainers ++ [ lib.maintainers.vlstill ];
    broken = stdenv.isDarwin && stdenv.isx86_64;
```

Ideally `broken = stdenv.isDarwin && lib.versionOlder stdenv.hostPlatform.darwinSdkVersion "10.13";`, but this doesn't work well with `darwin.apple_sdk_11_0.callPackage` at the moment.
