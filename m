From: "yboettcher" <yboettcher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opensycl: init at 0.9.4
Date: Tue, 11 Jul 2023 19:52:28 +0000
Message-ID: <236274.rc1260211180@nixpkgs.nixlore.dev>
In-Reply-To: <236274.rc1259258512@nixpkgs.nixlore.dev>
References: <236274@nixpkgs.nixlore.dev> <236274.rc1259258512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236274#discussion_r1260211180
X-GitHub-Login: yboettcher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/opensycl/default.nix b/pkgs/development/compilers/opensycl/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  ];
> +
> +  # opensycl makes use of clangs internal headers. It's cmake does not successfully discover them automatically on nixos, so we supply the path manually
> +  cmakeFlags = [
> +    "-DCLANG_INCLUDE_PATH=${llvmPackages_15.libclang.dev}/include"
> +  ];
> +
> +  # one could add --hipsycl-targets='omp;hip' here, but I guess this is best left to the user

This is an option for opensycl. It tells the compiler to build for both the CPU and HIP targets. I initially thought, since the user explicitely asks for rocm support, we could set this automatically, but theoretically, one could just as well build with openmp only, or only with HIP. I guess adding this here would be like adding "-O2" to the gcc package, such that everyone always compiles with "-O2". In a similar argument, I would also not add it to the (long) description, as this knowledge is not specific to nix at all.
