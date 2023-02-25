From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] cudaPackages: point nvcc at a compatible -ccbin
Date: Sat, 25 Feb 2023 15:00:08 +0000
Message-ID: <218265.rc1117935558@nixpkgs.nixlore.dev>
In-Reply-To: <218265.patch.5f4bdbe6c387@nixpkgs.nixlore.dev>
References: <218265@nixpkgs.nixlore.dev> <218265.patch.5f4bdbe6c387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218265#discussion_r1117935558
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

Hypothesis: the [`GLIBCXX_3.4.30' not found`](https://hercules-ci.com/accounts/github/SomeoneSerge/derivations/%2Fnix%2Fstore%2F3iaz2y7b0pgbj4f8y4cim6ldajr5334i-tensorflow-gpu-2.11.0.drv/log?via-job=6aab21a5-3e37-4365-b4e2-9fe6a1ca5f21) errors in e.g. tensorflow had to do with us using `libstdc++` from `stdenv`. I didn't try building without this change simply because it takes compute. Anyone is welcome to try and do that
