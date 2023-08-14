From: "ADKaster" <ADKaster@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ladybird: unstable-2023-01-17 -> unstable-2024-03-16
Date: Mon, 14 Aug 2023 06:10:26 +0000
Message-ID: <248456.rc1293009742@nixpkgs.nixlore.dev>
In-Reply-To: <248456.patch.4719f5d0f474@nixpkgs.nixlore.dev>
References: <248456@nixpkgs.nixlore.dev> <248456.patch.4719f5d0f474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248456#discussion_r1293009742
X-GitHub-Login: ADKaster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/ladybird/default.nix b/pkgs/applications/networking/browsers/ladybird/default.nix
> @@ -1,62 +1,118 @@
> [...]
> +    "-DENABLE_NETWORK_DOWNLOADS=OFF"
> +    "-DENABLE_COMMONMARK_SPEC_DOWNLOAD=OFF"
> +  ] ++ lib.optionals stdenv.isDarwin [
> +    # Force using newer clang for Apple Silicon platforms,
> +    # as just using the stdenv still gets us clang-11 by default.
> +    "-DCMAKE_CXX_COMPILER=${llvmPackages.clang}/bin/clang++"
> +    "-DCMAKE_C_COMPILER=${llvmPackages.clang}/bin/clang"
>    ];

I updated the callPackages as recommend in the comments, but I was still unable to build the package on my Apple Silicon MacBook without explicitly requesting the clang/clang++ binaries from the `darwin.apple_sdk_11_0.llvmPackages_16` package. The stdenv just kept making bare `clang` and `clang++` point to the `clang-wrapper-11` package instead of `clang-wrapper-16` like I was expecting.
