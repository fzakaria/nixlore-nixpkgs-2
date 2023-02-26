From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] cudaPackages: point nvcc at a compatible -ccbin
Date: Sun, 26 Feb 2023 10:34:27 +0000
Message-ID: <218265.rc1118059839@nixpkgs.nixlore.dev>
In-Reply-To: <218265.rc1117935558@nixpkgs.nixlore.dev>
References: <218265@nixpkgs.nixlore.dev> <218265.rc1117935558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218265#discussion_r1118059839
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

I was wrong, the error is still there: https://gist.github.com/SomeoneSerge/02419e1534499948d74f4d68db5d7bea

In fact, it has always been `libstdc++` from `gcc11.cc.lib`
