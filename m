From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] cudaPackages: point nvcc at a compatible -ccbin
Date: Mon, 27 Feb 2023 10:05:31 +0000
Message-ID: <218265.rc1118525107@nixpkgs.nixlore.dev>
In-Reply-To: <218265.rc1117935558@nixpkgs.nixlore.dev>
References: <218265@nixpkgs.nixlore.dev> <218265.rc1117935558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218265#discussion_r1118525107
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/cudatoolkit/redist/build-cuda-redist-package.nix b/pkgs/development/compilers/cudatoolkit/redist/build-cuda-redist-package.nix
> @@ -29,7 +31,7 @@ in stdenv.mkDerivation {
>    ];
>  
>    buildInputs = [
> -    stdenv.cc.cc.lib
> +    cudatoolkit.cc.cc.lib

I consider still keeping this change:
- It's strange we weren't linking cuda against the "officially compatible" `libstdc++` in the first place.
- I think, any downstream package that uses `nvcc` ends up bringing in `gcc11` and its libraries into the closure anyway
