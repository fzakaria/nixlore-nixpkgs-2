From: "twesterhout" <twesterhout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] arrayfire: 3.7.3 -> 3.9.0
Date: Fri, 25 Aug 2023 11:46:52 +0000
Message-ID: <250753.rc1305558858@nixpkgs.nixlore.dev>
In-Reply-To: <250753.rc1304627134@nixpkgs.nixlore.dev>
References: <250753@nixpkgs.nixlore.dev> <250753.rc1304627134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250753#discussion_r1305558858
X-GitHub-Login: twesterhout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/arrayfire/default.nix b/pkgs/development/libraries/arrayfire/default.nix
> @@ -1,91 +1,177 @@
> [...]
> -    doxygen
> -  ] ++ lib.optionals stdenv.isDarwin [
> -    darwin.apple_sdk_11_0.frameworks.Accelerate
> +    opencl-clhpp
> +    span-lite
> +  ]
> +  ++ lib.optionals withCuda [
> +    cudaPackages.cudatoolkit

I've opened an issue upstream: https://github.com/arrayfire/arrayfire/issues/3491
