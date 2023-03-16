From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencv: misc CUDA-related updates and fixes; add enableLto
Date: Thu, 16 Mar 2023 22:54:32 +0000
Message-ID: <221370.rc1139434422@nixpkgs.nixlore.dev>
In-Reply-To: <221370.patch.cd16931110f1@nixpkgs.nixlore.dev>
References: <221370@nixpkgs.nixlore.dev> <221370.patch.cd16931110f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221370#discussion_r1139434422
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/opencv/4.x.nix b/pkgs/development/libraries/opencv/4.x.nix
> @@ -338,12 +368,30 @@ stdenv.mkDerivation {
> [...]
> +          (enableCuda && cudatoolkit.cc.isClang)
> +      )
> +    ))
>    ] ++ lib.optionals enableCuda [
>      "-DCUDA_FAST_MATH=ON"
> -    "-DCUDA_HOST_COMPILER=${cudatoolkit.cc}/bin/cc"
> +    # We need to set the C and C++ host compilers for CUDA to the same compiler.
> +    "-DCMAKE_C_COMPILER=${cudatoolkit.cc}/bin/cc"

I guess this would be `cudaPackages.backendStdenv.cc`, and we can drop `cudatoolkit` argument
